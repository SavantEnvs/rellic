int main(void);
unsigned int a = 255U;
unsigned int b = 7U;
int main(void) {
    unsigned int var0;
    unsigned int var1;
    var0 = 0U;
    var1 = 0U;
    if (((int)a >> b & 1U) != 0U) {
        var1 = var1 + 1U;
    }
    if ((a >> b ^ 1U) != 0U) {
        var1 = var1 + 2U;
    }
    var1 = var1 + 3U;
    return var1;
}
