int main(void);
unsigned int printf(void *arg0, ...);
char _str[19] = "Variable at %d is \000";
char _str_1[7] = "even.\n\000";
char _str_2[6] = "odd.\n\000";
int main(void) {
    unsigned int var0;
    unsigned int var1;
    var0 = 0U;
    var1 = 0U;
    while (var1 != 10U)
        {
            printf("Variable at %d is ", var1);
            if (var1 % 2U != 0U) {
                printf("odd.\n");
            } else {
                printf("even.\n");
            }
            var1 = var1 + 1U;
        }
    return 0U;
}
