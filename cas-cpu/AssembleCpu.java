import java.nio.file.*;
import java.util.*;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.dexlib2.iface.Method;
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction;
import com.android.tools.smali.dexlib2.iface.reference.MethodReference;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;
import brut.androlib.smali.SmaliBuilder;

public final class AssembleCpu {
 private static List<Method> methods(ClassDef c) { List<Method> m=new ArrayList<>(); for(Object x:c.getDirectMethods())m.add((Method)x); for(Object x:c.getVirtualMethods())m.add((Method)x); return m; }
 public static void main(String[] args) throws Exception {
  Path dir=Path.of(args[0]),out=Path.of(args[1]);
  Files.createDirectories(out.toAbsolutePath().getParent());
  DexBuilder merged=new DexBuilder(new Opcodes(29));
  SmaliBuilder assembler=new SmaliBuilder(29);
  List<Path> sources;
  try(var files=Files.walk(dir)){sources=files.filter(p->p.toString().endsWith(".smali")).sorted().toList();}
  if(sources.size()!=6)throw new AssertionError("Expected three imported helpers, support, progress notification, and CAS haptics");
  for(Path p:sources)if(!assembler.buildFile(p.toFile(),merged))throw new AssertionError(p);
  merged.writeTo(new FileDataStore(out.toFile()));
  var classes=DexTools.read(out);
  Set<String> expected=Set.of("Lorg/haotian/leicaport/CasOrtSupport;","Lorg/haotian/leicaport/CasProgressNotification;","Lorg/haotian/leicaport/CasHaptics;","Lorg/haotian/leicaport/cpu/OrtModelAssets;","Lorg/haotian/leicaport/cpu/StyleOrtExecutor;","Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;");
  if(!classes.keySet().equals(expected))throw new AssertionError("Unexpected class inventory "+classes.keySet());
  Set<String> forbidden=Set.of("Lcom/codex/leicaapp/Dbg;","Lcom/codex/leicaapp/Trace2;","Lcom/codex/leicaapp/HardwareCaps;");
  for(ClassDef c:classes.values())for(Method m:methods(c))if(m.getImplementation()!=null){
   for(var instruction:m.getImplementation().getInstructions())if(instruction instanceof ReferenceInstruction ri && ri.getReference() instanceof MethodReference ref){
    if(forbidden.contains(ref.getDefiningClass()))throw new AssertionError("Unresolved old APK helper "+ref);
   }
  }
  System.out.println("PASS assembled "+classes.keySet()+"; no old APK helper dependencies");
 }
}


