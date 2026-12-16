struct struct_big_base {
    unsigned int field0[32];
};
struct struct_big_derived {
    struct struct_big_base field0;
};
double _Z3foo11big_derived(struct struct_big_derived x);
double _Z3bar8big_base(struct struct_big_base arg0);
double _Z3foo11big_derived(struct struct_big_derived x) {
    double call0;
    void *x_ptr = &x;
    call0 = _Z3bar8big_base(((struct struct_big_derived *)x_ptr)->field0);
    return call0;
}
