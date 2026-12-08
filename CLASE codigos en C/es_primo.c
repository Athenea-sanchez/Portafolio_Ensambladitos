bool es_primo(int n) {
    if (n <= 1) return false;
    int i = 2;
    while (i <= n / 2) {
        if (n % i == 0) return false;
        i++;
    }
    return true;
}
