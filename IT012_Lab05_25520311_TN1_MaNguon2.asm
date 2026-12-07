# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  # >>> dat tham so va goi tier
  add  $a0, $v0, $zero  # truyen dien nang vao $a0
  jal  tier
  # >>> in "Bac: " roi in ket qua cua tier
  add  $t0, $v0, $zero  # cat ket qua bac gia vao $t0 de tranh li $v0, 4 ghi de

  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero  # dua bac gia vao $a0 de in
  syscall
  
  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  # >>> xac dinh bac theo Bang 2
  slti $t0, $a0, 101    # neu $a0 < 101 (tuc <= 100) thi $t0 = 1
  bne  $t0, $zero, bac1

  slti $t0, $a0, 151    # neu $a0 < 151 (tuc <= 150) thi $t0 = 1
  bne  $t0, $zero, bac2

  slti $t0, $a0, 201    # neu $a0 < 201 (tuc <= 200) thi $t0 = 1
  bne  $t0, $zero, bac3

  li   $v0, 4           # con lai ($a0 >= 201) -> bac 4
  j    tier_end

bac1:
  li   $v0, 1
  j    tier_end

bac2:
  li   $v0, 2
  j    tier_end

bac3:
  li   $v0, 3

tier_end:
  jr   $ra
