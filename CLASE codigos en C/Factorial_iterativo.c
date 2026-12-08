int factorial(int n) {
    int i = n;
    int f = 1;
    while (i > 1) {
        f = f * i;
        i--;
    }
    return f;
}
