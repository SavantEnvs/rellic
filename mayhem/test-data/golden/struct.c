int main(void);
struct struct__pair {
    unsigned int field0;
    unsigned int field1;
};
struct struct__pair a = {0U, 42U};
int main(void) {
    unsigned int var0;
    var0 = 0U;
    if (*(unsigned int *)(&a) == 0U) {
        var0 = a.field1;
    } else {
        var0 = *(unsigned int *)(&a);
    }
    return var0;
}
