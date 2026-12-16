int main(void);
unsigned int a = 12U;
int main(void) {
    unsigned int var0;
    unsigned int var1;
    var0 = 0U;
    var1 = 0U;
    switch (a) {
      default:
        {
            var1 = 255U;
        }
        break;
      case 1U:
        {
            var1 = 1U;
        }
        break;
      case 12U:
        {
            var1 = 21U;
        }
        break;
      case 123U:
        {
            var1 = 321U;
        }
        break;
    }
    return var1;
}
