# 🔢 Calculadora Dupla (Projeto em Dart)

Este é um projeto de console simples em Dart, criado como parte dos estudos no curso de Dart da Alura. 

O programa "Calculadora Dupla" combina duas funcionalidades em um único menu interativo, como uma forma de praticar a modularização de código, funções e tratamento de entrada do usuário (`stdin`).

## 🚀 Funcionalidades

O projeto é dividido em duas ferramentas principais, acessíveis através de um menu:

1.  **Calculadora de Média:**
    * Solicita ao usuário duas notas (de 0 a 10).
    * Valida a entrada para aceitar apenas números válidos no intervalo.
    * Calcula a média e informa se o aluno foi **Aprovado** (média >= 5) ou **Reprovado**.

2.  **Validador de Número Positivo e Tabuada:**
    * Solicita ao usuário um número.
    * Verifica se o número é positivo ou negativo.
    * Se for positivo, exibe a tabuada completa (de 1 a 10) desse número.
    * Se for negativo, apenas informa o usuário.

## 🎓 Principais Aprendizados

Este projeto foi fundamental para consolidar vários conceitos básicos e intermediários da linguagem Dart:

* **Modularização com Funções:** Toda a lógica do programa foi separada em funções (`abertura`, `menu`, `calcularMedia`, `numeroPositivo`, `capturarNota`). Isso tornou o código muito mais limpo, legível e fácil de manter, em vez de ter todo o código dentro da função `main()`.
* **Validação Robusta de Entrada:** Foi implementado um sistema de validação em *loops* `while (true)` para garantir que o programa não "quebre".
    * **Nulo e Vazio:** Verificação se a entrada de `stdin.readLineSync()` era `null` ou vazia (`isNotEmpty`).
    * **Tipo de Dado:** Uso de `double.tryParse()` e `int.tryParse()` para converter `String` em números, tratando `null` (retornado em caso de falha na conversão, ex: "abc") para solicitar a entrada novamente.
    * **Regra de Negócio:** Validação lógica (notas entre 0 e 10) e uso de `List.contains()` para verificar se a opção do menu era válida.
* **Recursividade (Função chamando ela mesma):** O menu e as funções de cálculo utilizam o conceito de *recursão*: após uma operação ser concluída (como `calcularMedia()`) ou uma entrada ser inválida, a função `menu()` é chamada novamente, reiniciando o fluxo do programa sem encerrá-lo e sem o uso de um `while` global.
* **Manipulação de Listas:** A validação do menu utiliza uma `List<String>` (`["1", "2", "3"]`) e o método `contains()` para verificar de forma limpa se a entrada do usuário era uma das opções válidas.
* **ASCII Art:** Para criar uma tela de `abertura()` mais interessante e praticar a exibição de `Strings`, foi incorporado um título estilizado usando ASCII art, demonstrando o uso simples da função `print()` para design de interface em console.

## 🎓 Origem do Projeto

Este projeto foi criado a partir da união de dois desafios propostos no curso de Dart da Alura:

> **Desafio 1:** Fazer um programa que irá receber duas notas e irá calcular a média e verificar se o aluno está aprovado ou reprovado. Para estar aprovado é necessário obter uma média igual ou superior a 5, caso contrário o aluno estará reprovado.
>
> **Desafio 2:** Fazer um programa para receber um número e validar se esse número é positivo. Após isso, exibir a tabuada de 1 a 10 desse número.

Eu decidi unir as duas atividades em um único executável para praticar a criação de um menu de seleção e a organização do código em funções.

## ⚙️ Como Executar

1.  Certifique-se de ter o [SDK do Dart](https://dart.dev/get-dart) instalado.
2.  Clone este repositório.
3.  Navegue até a pasta do projeto e execute o arquivo principal:

```bash
# Executa o projeto
dart run bin/calculadora_dupla.dart
