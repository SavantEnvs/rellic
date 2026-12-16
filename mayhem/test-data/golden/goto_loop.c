int main(void);
unsigned int printf(void *arg0, ...);
char _str[4] = "%d\n\000";
int main(void) {
    unsigned int var0;
    unsigned int var1;
    var0 = 0U;
    var1 = 0U;
    while (1U)
        {
            var1 = var1 + 1U;
            if (var1 == 1U) {
                printf("%d\n", var1);
            } else if (var1 != 2U) {
                break;
            } else {
                printf("%d\n", var1);
            }
        }
    if (var1 != 1U && var1 != 2U) {
        if (var1 == 3U) {
            printf("%d\n", var1);
        }
        return var0;
    }
}
