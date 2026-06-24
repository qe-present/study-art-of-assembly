# build.nu
def main [] {
    # 清理旧的编译产物（可选）
    rm -f *.obj *.exe *.pdb
    
    # 1. 编译汇编文件
    print ">>> 编译 asmFunc.asm ..."
    ^ml64 /c asmFunc.asm
    if ($env.LAST_EXIT_CODE != 0) {
        print "汇编编译失败"
        return
    }
    
    # 2. 编译 C++ 并链接汇编目标文件
    print ">>> 编译并链接 main.cpp ..."
    ^cl main.cpp asmFunc.obj /Fe:program.exe
    if ($env.LAST_EXIT_CODE != 0) {
        print "C++ 编译或链接失败"
        return
    }
    
    # 3. 运行
    print ">>> 运行 program.exe ..."
    ./program.exe
    
    # 4. 打印退出码
    print $"退出码: ($env.LAST_EXIT_CODE)"
}