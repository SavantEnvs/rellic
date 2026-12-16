int main(void);
unsigned int printf(void *arg0, ...);
char _str[4] = "Bob\000";
struct struct__pair {
    unsigned int field0;
    unsigned int field1;
};
struct struct__person {
    void *field0;
    char field1;
};
struct struct__record {
    unsigned int field0;
    struct struct__pair field1;
    struct struct__person field2;
};
struct struct__record r1 = {14U, {33U, 42U}, {"Bob", 66U}};
char _str_1[9] = "Name: %s\000";
int main(void) {
    unsigned int var0;
    var0 = 0U;
    printf("Name: %s", *(void **)(&r1.field2));
    return r1.field1.field1;
}
