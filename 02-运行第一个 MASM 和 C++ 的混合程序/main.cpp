#include<stdio.h>
extern "C"{
    void asmFunc(void);
}
int main(void){
    printf("call asmFunc\n");
    asmFunc();
    printf("finished");
}