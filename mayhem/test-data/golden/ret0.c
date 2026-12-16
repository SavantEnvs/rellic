unsigned int f(void);
int main(void);
unsigned int f(void) {
    return 1U;
}
int main(void) {
    unsigned int var0;
    unsigned int call1;
    var0 = 0U;
    call1 = f();
    return call1;
}
