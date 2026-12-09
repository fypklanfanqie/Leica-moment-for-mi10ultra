import java.nio.file.*;
import java.util.*;
import com.android.tools.smali.dexlib2.iface.ClassDef;

/** Inspect host integration and original helpers without rewriting the APK. */
public final class InspectCameraDex {
    public static void main(String[] args) throws Exception {
        Path output = Path.of(args[1]);
        Files.createDirectories(output);
        List<String> inventory = new ArrayList<>();
        try (var paths = Files.list(Path.of(args[0]))) {
            for (Path dex : paths.filter(p -> p.toString().endsWith(".dex")).sorted().toList()) {
                for (ClassDef definition : DexTools.read(dex).values()) {
                    String name = definition.getType();
                    inventory.add(dex.getFileName() + "\t" + name);
                    if (name.startsWith("Lorg/haotian/") || name.startsWith("Lcom/codex/leicaapp/")) {
                        Path destination = output.resolve(name.substring(1, name.length() - 1) + ".smali");
                        Files.createDirectories(destination.getParent());
                        Files.writeString(destination, DexTools.render(definition, true));
                    }
                }
            }
        }
        Collections.sort(inventory);
        Files.write(output.resolve("inventory.tsv"), inventory);
        System.out.println("Inspected host helper classes: " + inventory.size());
    }
}
