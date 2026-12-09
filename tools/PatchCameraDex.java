import java.nio.file.*;
import java.util.*;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;
import brut.androlib.smali.SmaliBuilder;

/** Replace explicitly supplied classes and verify all other class bodies. */
public final class PatchCameraDex {
    /** Widen instruction opcodes only; quoted strings and annotations are untouched. */
    private static String jumboStrings(String source) {
        return source.replaceAll("(?m)^([\\t ]*)const-string(?=[\\t ]+[vp][0-9]+[\\t ]*,)", "$1const-string/jumbo");
    }

    /** String index width is an encoding detail, while every operand stays checked. */
    private static String normalized(ClassDef definition) throws Exception {
        return jumboStrings(DexTools.render(definition, false));
    }

    /** Reassemble with the same wide-string encoding to account for payload
     * alignment and branch-width changes, without ignoring any instructions. */
    private static String canonicalized(ClassDef definition, Path scratch) throws Exception {
        Path source = Files.createTempFile(scratch, "canonical-", ".smali");
        Path dex = Files.createTempFile(scratch, "canonical-", ".tmp");
        try {
            Files.writeString(source, jumboStrings(DexTools.render(definition, true)));
            DexBuilder builder = new DexBuilder(new Opcodes(29));
            if (!new SmaliBuilder(29).buildFile(source.toFile(), builder)) throw new AssertionError(definition.getType());
            builder.writeTo(new FileDataStore(dex.toFile()));
            return normalized(DexTools.read(dex).get(definition.getType()));
        } finally { Files.deleteIfExists(source); Files.deleteIfExists(dex); }
    }

    public static void main(String[] args) throws Exception {
        if (args.length < 3 || args.length > 5) throw new IllegalArgumentException("base.dex patch-directory output.dex [spill-output.dex [comma-separated-class-descriptors]]");
        Path original = Path.of(args[0]), directory = Path.of(args[1]), output = Path.of(args[2]);
        Path spillOutput = args.length == 4 ? Path.of(args[3]) : null;
        if (args.length == 5) spillOutput = Path.of(args[3]);
        Set<String> moved = args.length < 4 ? Set.of() :
                args.length == 4 ? Set.of("Lu6/f;", "Lj9/e;") :
                new TreeSet<>(Arrays.asList(args[4].split(",")));
        if (moved.contains("")) throw new IllegalArgumentException("Empty spill class descriptor");
        if (spillOutput != null && spillOutput.toAbsolutePath().normalize().equals(output.toAbsolutePath().normalize()))
            throw new IllegalArgumentException("Main and spill outputs must differ");
        Files.createDirectories(output.toAbsolutePath().getParent());
        if (spillOutput != null) Files.createDirectories(spillOutput.toAbsolutePath().getParent());
        DexBuilder merged = new DexBuilder(new Opcodes(29));
        DexBuilder spill = new DexBuilder(new Opcodes(29));
        SmaliBuilder assembler = new SmaliBuilder(29);
        List<Path> sources;
        try (var files = Files.walk(directory)) {
            sources = files.filter(p -> p.toString().endsWith(".smali")).sorted().toList();
        }
        if (sources.isEmpty()) throw new AssertionError("No patches supplied");
        Map<String, Path> replacements = new TreeMap<>();
        for (Path source : sources) {
            String declaration = Files.readString(source).lines().filter(s -> s.startsWith(".class ")).findFirst().orElseThrow();
            String name = declaration.substring(declaration.lastIndexOf(' ') + 1);
            if (replacements.put(name, source) != null) throw new AssertionError("Duplicate patch " + name);
        }
        Map<String, ClassDef> base = DexTools.read(original);
        if (!base.keySet().containsAll(moved)) throw new AssertionError("Requested spill classes missing from base");
        Set<String> additions = new TreeSet<>(replacements.keySet());
        additions.removeAll(base.keySet());
        if (!Set.of("Lorg/haotian/leicaport/CasCompat;").containsAll(additions)) throw new AssertionError("Unapproved new classes " + additions);
        if (!replacements.keySet().containsAll(moved)) throw new AssertionError("Spilled classes must have reviewed replacements " + moved);
        Path temporary = Files.createTempFile(output.toAbsolutePath().getParent(), "assemble-", ".smali");
        try {
            for (var entry : base.entrySet()) {
                Path source = replacements.get(entry.getKey());
                String body = source == null ? DexTools.render(entry.getValue(), true) : Files.readString(source);
                Files.writeString(temporary, jumboStrings(body));
                DexBuilder destination = moved.contains(entry.getKey()) ? spill : merged;
                if (!assembler.buildFile(temporary.toFile(), destination)) throw new AssertionError(entry.getKey());
            }
            for (String name : additions) {
                Files.writeString(temporary, jumboStrings(Files.readString(replacements.get(name))));
                if (!assembler.buildFile(temporary.toFile(), merged)) throw new AssertionError(name);
            }
        } finally { Files.delete(temporary); }
        merged.writeTo(new FileDataStore(output.toFile()));
        if (spillOutput != null) spill.writeTo(new FileDataStore(spillOutput.toFile()));
        Map<String, ClassDef> result = DexTools.read(output);
        Map<String, ClassDef> spilled = spillOutput == null ? Map.of() : DexTools.read(spillOutput);
        Set<String> duplicates = new TreeSet<>(result.keySet()); duplicates.retainAll(spilled.keySet());
        if (!duplicates.isEmpty()) throw new AssertionError("Duplicate DEX class definitions " + duplicates);
        if (!spilled.keySet().equals(moved)) throw new AssertionError("Unexpected spill inventory " + spilled.keySet());
        Map<String, ClassDef> combined = new TreeMap<>(result); combined.putAll(spilled);
        Set<String> expected = new TreeSet<>(base.keySet()); expected.addAll(additions);
        if (!expected.equals(combined.keySet())) throw new AssertionError("Combined DEX class inventory changed unexpectedly");
        Set<String> expectedMain = new TreeSet<>(expected); expectedMain.removeAll(moved);
        if (!expectedMain.equals(result.keySet())) throw new AssertionError("Main DEX class inventory changed unexpectedly");
        Set<String> changes = new TreeSet<>();
        int encodingOnly = 0;
        for (var entry : base.entrySet()) {
            String actual = normalized(combined.get(entry.getKey()));
            if (!normalized(entry.getValue()).equals(actual)) {
                if (canonicalized(entry.getValue(), output.toAbsolutePath().getParent()).equals(actual)) encodingOnly++;
                else changes.add(entry.getKey());
            }
        }
        Set<String> expectedChanges = new TreeSet<>(replacements.keySet()); expectedChanges.removeAll(additions);
        if (!changes.equals(expectedChanges)) throw new AssertionError("Changed classes do not match patches: " + changes);
        Files.write(output.resolveSibling(output.getFileName() + ".changed-classes.txt"), changes);
        Files.write(output.resolveSibling(output.getFileName() + ".moved-classes.txt"), new TreeSet<>(moved));
        int mainMethods = java.nio.ByteBuffer.wrap(Files.readAllBytes(output)).order(java.nio.ByteOrder.LITTLE_ENDIAN).getInt(88);
        int spillMethods = spillOutput == null ? 0 : java.nio.ByteBuffer.wrap(Files.readAllBytes(spillOutput)).order(java.nio.ByteOrder.LITTLE_ENDIAN).getInt(88);
        System.out.println("PASS: replaced " + changes + "; added " + additions + "; moved " + moved + "; verified all " + base.size() + " original class bodies; encodingOnly=" + encodingOnly + "; mainMethodIds=" + mainMethods + "; spillMethodIds=" + spillMethods);
    }
}
