typedef unsigned long size_t;
typedef long ssize_t;

extern ssize_t sys_write(int fd, const void *buf, size_t count);
extern void sys_exit(int code);
extern void *sys_mmap(void *addr, size_t length, int prot, int flags, int fd, long offset);

void *my_memcpy(void *dest, const void *src, size_t n)
{
    unsigned char *d = dest;
    const unsigned char *s = src;
    while (n--) *d++ = *s++;
    return dest;
}

void *my_memset(void *s, int c, size_t n)
{
    unsigned char *p = s;
    while (n--) *p++ = (unsigned char)c;
    return s;
}

size_t my_strlen(const char *s)
{
    size_t len = 0;
    while (*s++) len++;
    return len;
}

int main(void)
{
    const char msg[] = "freestanding ELF stub\n";
    sys_write(1, msg, my_strlen(msg));

    void *page = sys_mmap(0, 4096, 3, 0x22, -1, 0);
    if ((long)page > -4096) {
        my_memset(page, 0xAA, 4096);
    }

    sys_exit(0);
    return 0;
}