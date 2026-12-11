import com.android.tools.smali.baksmali.Baksmali;
import com.android.tools.smali.baksmali.BaksmaliOptions;
import com.android.tools.smali.dexlib2.DexFileFactory;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.iface.DexFile;
import com.android.tools.smali.dexlib2.iface.MultiDexContainer;
import brut.androlib.src.SmaliBuilder;
import brut.directory.ExtFile;
import java.io.File;

public class DexTool {
    public static void main(String[] args) throws Exception {
        String mode = args[0];
        if ("decode".equals(mode)) {
            File dexIn = new File(args[1]);
            File outDir = new File(args[2]);
            MultiDexContainer<?> container = DexFileFactory.loadDexContainer(dexIn, Opcodes.forApi(args.length > 3 ? 35 : 28));
            String entryName = container.getDexEntryNames().get(0);
            DexFile dex = container.getEntry(entryName).getDexFile();
            BaksmaliOptions opts = new BaksmaliOptions();
            opts.apiLevel = args.length > 3 ? 35 : 28;
            boolean ok = args.length > 3
                ? Baksmali.disassembleDexFile(dex, outDir, 4, opts, java.util.Arrays.asList(args[3].split(",")))
                : Baksmali.disassembleDexFile(dex, outDir, 4, opts);
            if (!ok) {
                throw new RuntimeException("Baksmali failed");
            }
            System.out.println("Decoded to " + outDir.getAbsolutePath());
        } else if ("build".equals(mode)) {
            File smaliDir = new File(args[1]);
            File dexOut = new File(args[2]);
            SmaliBuilder.build(new ExtFile(smaliDir), dexOut, 28);
            System.out.println("Built " + dexOut.getAbsolutePath() + " (" + dexOut.length() + " bytes)");
        } else {
            throw new IllegalArgumentException("Unknown mode: " + mode);
        }
    }
}
