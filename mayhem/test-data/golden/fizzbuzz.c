int main(void);
unsigned int printf(void *arg0, ...);
char _str[10] = "fizzbuzz\n\000";
char _str_1[6] = "fizz\n\000";
char _str_2[6] = "buzz\n\000";
char _str_3[4] = "%d\n\000";
int main(void) {
    unsigned int var0;
    unsigned int var1;
    var0 = 0U;
    var1 = 0U;
    while ((int)var1 < 30)
        {
            if ((int)var1 % 5 != 0U || (int)var1 % 3 != 0U) {
                if ((int)var1 % 3 != 0U) {
                    if ((int)var1 % 5 != 0U) {
                        printf("%d\n", var1);
                    } else {
                        printf("buzz\n");
                    }
                } else {
                    printf("fizz\n");
                }
            } else {
                printf("fizzbuzz\n");
            }
            var1 = var1 + 1U;
        }
    return var0;
}
