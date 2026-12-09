import java.nio.file.*;
import java.util.*;
import com.android.tools.smali.dexlib2.iface.ClassDef;

/** Dump exact DEX classes named on the command line for crash-stack inspection. */
public final class DumpDexClasses {
    public static void main(String[] args) throws Exception {
        if (args.length < 3) throw new IllegalArgumentException("dex-directory output-directory class-descriptor...");
        Path dexDirectory = Path.of(args[0]), output = Path.of(args[1]);
        Set<String> wanted = new TreeSet<>(Arrays.asList(args).subList(2, args.length));
        Files.createDirectories(output);
        try (var dexes = Files.list(dexDirectory)) {
            for (Path dex : dexes.filter(p -> p.toString().endsWith(".dex")).sorted().toList()) {
                for (ClassDef definition : DexTools.read(dex).values()) {
                    if (!wanted.remove(definition.getType())) continue;
                    Path path = output.resolve(definition.getType().substring(1, definition.getType().length() - 1) + ".smali");
                    Files.createDirectories(path.getParent());
                    Files.writeString(path, DexTools.render(definition, true));
                    System.out.println(dex.getFileName() + "\t" + definition.getType() + "\t" + path);
                }
            }
        }
        if (!wanted.isEmpty()) throw new IllegalStateException("Classes not found: " + wanted);
    }
}
