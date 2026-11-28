# Ma nguon 5 – phan bac dien nang
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"
 
.text
.globl main
main:
  li  $v0, 4
  la  $a0, prompt
  syscall
  li  $v0, 5            # doc kWh, ket qua o $v0
  syscall
  add $s0, $v0, $zero   # $s0 = dien nang (kWh)
  # >>> xac dinh bac (1..4) theo Bang 6, dat vao $s1
    slti $t0, $s0, 101      # neu kWh < 101 (tuc <= 100) -> $t0 = 1
    bne  $t0, $zero, bac1

    slti $t0, $s0, 151      # neu kWh < 151 (tuc <= 150) -> $t0 = 1
    bne  $t0, $zero, bac2

    slti $t0, $s0, 201      # neu kWh < 201 (tuc <= 200) -> $t0 = 1
    bne  $t0, $zero, bac3

    # Neu khong roi vao 3 bac tren (>= 201) -> bac 4
    addi $s1, $zero, 4
    j    in_ket_qua

bac1:
    addi $s1, $zero, 1
    j    in_ket_qua

bac2:
    addi $s1, $zero, 2
    j    in_ket_qua

bac3:
    addi $s1, $zero, 3
    j    in_ket_qua

in_ket_qua:
    # >>> in "Bac: ", roi $s1, roi xuong dong
    li   $v0, 4             # in chuoi "Bac: "
    la   $a0, msg
    syscall

    li   $v0, 1             # in so nguyen bac dien ($s1)
    add  $a0, $s1, $zero
    syscall

    li   $v0, 4             # in xuong dong "\n"
    la   $a0, nl
    syscall
  
  li  $v0, 10
  syscall
