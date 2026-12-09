import java.nio.file.*;
import java.util.*;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.dexlib2.iface.instruction.*;
import com.android.tools.smali.dexlib2.iface.reference.*;

/** Locate a DEX method that invokes a specified method reference and dump its class. */
public final class FindDexCall {
    public static void main(String[] args) throws Exception {
        if (args.length != 3) throw new IllegalArgumentException("dex-directory method-name output-directory");
        Path dexDirectory = Path.of(args[0]), output = Path.of(args[2]);
        Files.createDirectories(output);
        try (var dexes = Files.list(dexDirectory)) {
            for (Path dex : dexes.filter(p -> p.toString().endsWith(".dex")).sorted().toList()) {
                for (ClassDef definition : DexTools.read(dex).values()) {
                    boolean found = false;
                    List<Method> methods = new ArrayList<>();
                    for (Object item : definition.getDirectMethods()) methods.add((Method) item);
                    for (Object item : definition.getVirtualMethods()) methods.add((Method) item);
                    for (Method method : methods) {
                        MethodImplementation impl = method.getImplementation();
                        if (impl == null) continue;
                        for (Object item : impl.getInstructions()) {
                            Instruction instruction = (Instruction) item;
                            if (!(instruction instanceof ReferenceInstruction refInsn)) continue;
                            if (!(refInsn.getReference() instanceof MethodReference reference)) continue;
                            if (!reference.getName().equals(args[1])) continue;
                            if (!reference.getDefiningClass().equals("Ljava/util/stream/Stream;")) continue;
                            System.out.println(dex.getFileName() + "\t" + definition.getType() + "\t" + method.getName() + method.getParameterTypes() + method.getReturnType());
                            found = true;
                        }
                    }
                    if (found) {
                        Path destination = output.resolve(definition.getType().substring(1, definition.getType().length() - 1) + ".smali");
                        Files.createDirectories(destination.getParent());
                        Files.writeString(destination, DexTools.render(definition, true));
                    }
                }
            }
        }
    }
}
