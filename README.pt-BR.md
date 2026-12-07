**Português** | [ English ](README.md)

# Calculadora em Assembly (x86 / NASM)

Uma calculadora interativa de linha de comando desenvolvida em Assembly x86 (sintaxe NASM, chamadas Linux `int 0x80`), baseada em um programa inicial de calculadora e alterada para retornar e realizar novas operações, armazenar o resultado e reutilizá-lo na operação seguinte.

![Assembly](https://img.shields.io/badge/Assembly-NASM-blue?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Linux%20x86-lightgrey?style=flat-square)

## Funcionalidades

- **Retorno para Novas Operações:** Permite que o programa retorne para realizar outros cálculos sem precisar ser reiniciado.
- **Armazenamento do Resultado:** Salva o resultado calculado e o seu sinal (`ultimo_resultado`, `ultimo_sinal`, `tem_resultado`) para uso posterior.
- **Reutilização do Resultado Anterior:** Possibilita usar o resultado da operação anterior como primeiro valor (ou base) em um novo cálculo.
- **Operações Aritméticas e Potenciação:** Suporta soma (`1`), subtração (`2`), multiplicação (`3`), divisão (`4`) e potenciação (`5`).
- **Tratamento de Sinais e Exibição:** Resolve sinais `+` e `-` (incluindo paridade do expoente para base negativa) e imprime o resultado sem zeros à esquerda.

## Conceitos Aplicados

- Chamadas de sistema Linux (`sys_read` / `eax = 3`, `sys_write` / `eax = 4`, `sys_exit` / `eax = 1`) via `int 0x80`.
- Conversão ASCII para inteiro e inteiro para ASCII por divisões sucessivas por `10`.
- Instruções aritméticas (`add`, `sub`, `imul`, `div`) e verificação de bit (`test eax, 1`) para paridade do expoente.
- Controle de estado e organização de memória nas seções `.data` e `.bss`.
- Desvios condicionais (`cmp`, `je`, `jne`, `jg`, `jl`, `jnz`) para laços, decisões e tratamento de erro.

## Como Executar

### Online (Sem Instalação)
1. Acesse o [Compilador NASM Online no JDoodle](https://www.jdoodle.com/compile-assembler-nasm-online).
2. Cole o código-fonte em Assembly no editor e execute direto no navegador.

### Localmente no Linux
Requer **NASM** e o ligador `ld` (suporte a binários 32-bit `elf_i386`):
