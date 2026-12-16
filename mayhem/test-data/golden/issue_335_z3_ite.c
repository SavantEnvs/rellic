unsigned int ifWhile(void);
int main(void);
unsigned int ifWhile(void) {
    unsigned int var0;
    unsigned int var1;
    var0 = 0U;
    var1 = 3U;
    if (var0 != 5U) {
        while ((int)var0 < 5)
            {
                var1 = var1 * 2U;
                var0 = var0 + 1U;
            }
    } else {
        while (var1 == 2U)
            {
                var1 = var1 + 2U;
            }
    }
    if (var0 == 5U && var1 != 2U) {
        var1 = var1 + 25U;
    }
    if (!(var0 == 5U ? var1 == 2U : (int)var0 < 5)) {
        return var1;
    }
}
int main(void) {
    unsigned int var0;
    unsigned int call1;
    var0 = 0U;
    call1 = ifWhile();
    return call1;
}
