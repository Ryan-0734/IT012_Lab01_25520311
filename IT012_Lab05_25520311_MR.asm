# Mo rong -- tinh tong mang bang de quy (sum_rec)

.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
msg:       .asciiz "Tong: "
nl:        .asciiz "\n"

.text
.globl main
main:
  la   $a0, usage_arr          # dia chi phan tu dau
  li   $a1, 12                 # so phan tu n = 12
  jal  sum_rec

  add  $t0, $v0, $zero         # luu ket qua tong vao $t0

  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero         # in tong (ket qua mong doi: 1995)
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall

# sum_rec: tinh tong mang bang de quy (khong dung vong lap)
# Tham so:           $a0 = dia chi phan tu dau, $a1 = so phan tu (n)
# Gia tri tra ve:    $v0 = tong n phan tu
# Thanh ghi su dung: $ra, $t0 (cat $ra va phan tu dau len ngan xep)
sum_rec:
  beq  $a1, $zero, base_case   # truong hop co so: n == 0 -> tra ve 0

  addi $sp, $sp, -8            # cap phat khung 8 byte (2 tu)
  sw   $ra, 4($sp)             # cat dia chi tro ve
  lw   $t0, 0($a0)             # doc phan tu dau tien
  sw   $t0, 0($sp)             # cat gia tri phan tu dau len ngan xep

  addi $a0, $a0, 4             # tro sang phan tu ke tiep
  addi $a1, $a1, -1            # giam so phan tu con lai di 1
  jal  sum_rec                 # de quy: $v0 = tong (n - 1) phan tu con lai

  lw   $t0, 0($sp)             # lay lai gia tri phan tu dau
  lw   $ra, 4($sp)             # khoi phuc dia chi tro ve
  addi $sp, $sp, 8             # giai phong khung

  add  $v0, $t0, $v0           # $v0 = phan tu dau + tong phan con lai
  jr   $ra

base_case:
  add  $v0, $zero, $zero       # n == 0 -> tong = 0
  jr   $ra