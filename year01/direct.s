# YEAR 1 - Mail Room
# Direct implementation (IA-32)

.section .data
inbox:
    .long 3, 1, 7

.section .bss
.balign 4
outbox:
    .skip 12

.section .text
.global _start

_start:
    movl inbox, %eax       # INBOX
    movl %eax, outbox      # OUTBOX

    movl inbox+4, %eax     # INBOX
    movl %eax, outbox+4    # OUTBOX

    movl inbox+8, %eax     # INBOX
    movl %eax, outbox+8    # OUTBOX

done:
    # exit(0)
    movl $1, %eax
    movl $0, %ebx
    int $0x80

.section .note.GNU-stack, "", @progbits
