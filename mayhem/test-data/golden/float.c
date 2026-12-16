int main(void);
float f = 3.1400001F;
int main(void) {
    unsigned int var0;
    double var1;
    double var2;
    var0 = 0U;
    var1 = 3.1428571428571428;
    var2 = var1 - (double)f;
    if (var2 >= 0.01) {
        var0 = 1U;
    } else {
        var0 = 0U;
    }
    return var0;
}
