
#include <stdio.h>
#include <string.h>

static char senha_base[] = "senha123";

int valida_senha(void) {
    char senha[32];

    printf("Digite a senha: ");
    fflush(stdout);

    scanf("%s", senha);

    return strcmp(senha, senha_base) == 0;
}

int main(void) {
    if (valida_senha()) {
        printf("Logado\n");
    } else {
        printf("Falha de login\n");
    }

    return 0;
}
