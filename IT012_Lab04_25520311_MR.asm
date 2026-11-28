# Mo rong - Dem so thang theo bac gia (IT012_Lab04_<MSSV>_MR.asm)
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
mb:      .asciiz "Bac "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0

.text
.globl main
main:
    la   $s0, reading       # $s0 = dia chi nen reading
    la   $s1, usage         # $s1 = dia chi nen usage
    addi $s2, $zero, 0      # i = 0
    addi $s3, $zero, 12     # n = 12 thang
    addi $s4, $zero, 0      # $s4 = tong dien nang = 0
    addi $s5, $zero, 0      # $s5 = dien nang max = 0
    addi $s6, $zero, 0      # $s6 = thang co dien nang max = 0

# --- PHAN 1: TINH DIEN NANG TUNG THANG, TONG VA THANG CAO NHAT ---
Loop:
    beq  $s2, $s3, Done     # thoat neu i == 12

    sll  $t1, $s2, 2        # $t1 = 4 * i
    add  $t2, $s0, $t1      # $t2 = dia chi reading[i]
    lw   $t3, 0($t2)        # $t3 = reading[i]
    lw   $t4, 4($t2)        # $t4 = reading[i+1]

    sub  $t5, $t4, $t3      # $t5 = dien nang thang i+1
    add  $t6, $s1, $t1      # $t6 = dia chi usage[i]
    sw   $t5, 0($t6)        # usage[i] = $t5

    add  $s4, $s4, $t5      # cong don tong dien nang

    slt  $t7, $s5, $t5      # kiem tra max
    beq  $t7, $zero, SkipMax
    add  $s5, $t5, $zero
    addi $s6, $s2, 1
SkipMax:

    # In "Thang <i+1>: <dien nang>"
    li   $v0, 4
    la   $a0, m1
    syscall

    li   $v0, 1
    addi $a0, $s2, 1
    syscall

    li   $v0, 4
    la   $a0, m2
    syscall

    li   $v0, 1
    add  $a0, $t5, $zero
    syscall

    li   $v0, 4
    la   $a0, nl
    syscall

    addi $s2, $s2, 1
    j    Loop

Done:
    # In "Tong: <tong>"
    li   $v0, 4
    la   $a0, mt
    syscall

    li   $v0, 1
    add  $a0, $s4, $zero
    syscall

    li   $v0, 4
    la   $a0, nl
    syscall

    # In "Thang cao nhat: <thang> (<dien nang>)"
    li   $v0, 4
    la   $a0, mm
    syscall

    li   $v0, 1
    add  $a0, $s6, $zero
    syscall

    li   $v0, 4
    la   $a0, lp
    syscall

    li   $v0, 1
    add  $a0, $s5, $zero
    syscall

    li   $v0, 4
    la   $a0, rp
    syscall

    li   $v0, 4
    la   $a0, nl
    syscall

# Ph?n m? r?ng: 
    la   $s7, cnt           # $s7 = dia chi nen mang cnt
    addi $s2, $zero, 0      # reset i = 0
    addi $s3, $zero, 12     # n = 12 thang

CountLoop:
    beq  $s2, $s3, PrintCnt # da duyet xong 12 thang -> chuyen sang in

    sll  $t1, $s2, 2        # $t1 = 4 * i
    add  $t2, $s1, $t1      # $t2 = dia chi usage[i]
    lw   $t3, 0($t2)        # $t3 = dien nang thang i+1

    # Xac dinh chi so bac (0..3) luu vao $t4
    slti $t0, $t3, 101      # <= 100 -> Bac 1 (chi so 0)
    bne  $t0, $zero, Bac1

    slti $t0, $t3, 151      # 101..150 -> Bac 2 (chi so 1)
    bne  $t0, $zero, Bac2

    slti $t0, $t3, 201      # 151..200 -> Bac 3 (chi so 2)
    bne  $t0, $zero, Bac3

    addi $t4, $zero, 3      # >= 201 -> Bac 4 (chi so 3)
    j    UpdateCnt

Bac1:
    addi $t4, $zero, 0
    j    UpdateCnt
Bac2:
    addi $t4, $zero, 1
    j    UpdateCnt
Bac3:
    addi $t4, $zero, 2

UpdateCnt:
    sll  $t5, $t4, 2        # $t5 = 4 * chi_so_bac
    add  $t5, $s7, $t5      # $t5 = dia chi cnt[chi_so_bac]
    lw   $t6, 0($t5)        # 1. doc gia tri dem hien tai
    addi $t6, $t6, 1        # 2. tang them 1
    sw   $t6, 0($t5)        # 3. ghi nguoc vao bo nho

    addi $s2, $s2, 1        # i = i + 1
    j    CountLoop

# --- IN KET QUA 4 BAC GIA ---
PrintCnt:
    addi $s2, $zero, 0      # k = 0 (duyet 4 phan tu cua cnt)
    addi $s3, $zero, 4      # tong cong 4 bac

PrintCntLoop:
    beq  $s2, $s3, Exit

    li   $v0, 4             # in "Bac "
    la   $a0, mb
    syscall

    li   $v0, 1             # in so thu tu bac (k + 1)
    addi $a0, $s2, 1
    syscall

    li   $v0, 4             # in ": "
    la   $a0, m2
    syscall

    sll  $t1, $s2, 2        # lay gia tri cnt[k]
    add  $t2, $s7, $t1
    lw   $a0, 0($t2)
    li   $v0, 1             # in so thang cua bac do
    syscall

    li   $v0, 4             # xuong dong
    la   $a0, nl
    syscall

    addi $s2, $s2, 1
    j    PrintCntLoop

Exit:
    li   $v0, 10
    syscall