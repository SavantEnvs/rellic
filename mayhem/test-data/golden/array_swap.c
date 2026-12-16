int main(void);
unsigned int a[2] = {0U, 42U};
int main(void) {
    unsigned int var0;
    unsigned int var1;
    var0 = 0U;
    var1 = *(unsigned int *)(&a);
    *(unsigned int *)(&a) = a[1UL];
    a[1UL] = var1;
    return *(unsigned int *)(&a);
}
