.global _start
.hidden _start

.section .text

_start:
    mov %rsp, %rbp
    call main
    mov %rax, %rdi
    call sys_exit

.global sys_write
.hidden sys_write
.type sys_write, @function
sys_write:
    mov $1, %rax
    syscall
    ret

.global sys_exit
.hidden sys_exit
.type sys_exit, @function
sys_exit:
    mov $60, %rax
    syscall
    ret

.global sys_mmap
.hidden sys_mmap
.type sys_mmap, @function
sys_mmap:
    mov $9, %rax
    syscall
    ret

.section .note.GNU-stack,"",@progbits