# Sistema Especialista de Promoções de Varejo (Prolog)

Este projeto foi desenvolvido para a disciplina de **Linguagem de Programação e Paradigmas** e demonstra o uso do paradigma de programação lógica com SWI-Prolog para criar um sistema.

O sistema simula um motor de promoções de varejo (Tema número 24 entre os propostos), capaz de calcular descontos com base em um conjunto de fatos (catálogo de produtos) e regras de negócio (promoções).

## Desenvolvedores

| Desenvolvedor | GitHub |
| :--- | :--- |
| Gabriel Steffens | [@gabste8831](https://github.com/gabste8831) |
| Lucas Weigel | [@Lucas1063](https://github.com/Lucas1063) |

## Arquitetura

O projeto segue a arquitetura sugerida de 5 módulos:

* `src/main.pl`: Molda a aplicação, exibe o menu e gerencia os ciclos de execução e limpeza.
* `src/kb.pl`: Contêm os fatos estáticos (produtos) e a declaração de fatos dinâmicos.
* `src/rules.pl`: Contêm as regras de negócio (promoções) e o predicado `meta_calculo` para deduzir o resultado final.
* `src/ui.pl`: Interface de usuário, responsável por exibir o catálogo e coletar os dados de entrada (o carrinho) via `assert`.
* `src/explain.pl`: Módulo de explicação, responsável por formatar e exibir a trilha de regras e o resultado final.

## Como Instalar e Executar

**Pré-requisitos:**
* **SWI-Prolog** (versão estável, baixada do site oficial).

**Instruções:**

1.  Clone ou baixe este repositório para o seu computador.
2.  Baixe e abra o aplicativo **SWI-Prolog** (https://www.swi-prolog.org/).
3.  Carregue o projeto no console do Prolog. É **altamente recomendado** usar o caminho absoluto (completo) do arquivo `main.pl` para evitar erros.

    *Substitua o caminho no exemplo abaixo pelo caminho correto da sua máquina:*

    ```prolog
    ?- ['C:/Users/SeuUsuario/Caminho/Para/O/Projeto/promocoes_logica/src/main.pl'].
    ```
    * O console deve responder `true.`

4.  Após o carregamento, inicie o sistema:
    ```prolog
    ?- start.
    ```
5.  O menu principal será exibido. Siga as instruções no console.
<img width="740" height="120" alt="image" src="https://github.com/user-attachments/assets/7137e0bf-ce7c-4e5a-8b7a-e05c98295626" />


## Exemplo de Entrada e Saída (Teste Completo)

Este cenário testa todas as 4 regras de promoção simultaneamente.

**1. Entradas do Usuário (Inputs):**
* Opção do Menu: `1`
* ID do Produto: `p1` (Maca) -> Qtd: `3`
* ID do Produto: `p4` (Banana) -> Qtd: `3`
* ID do Produto: `p3` (Detergente) -> Qtd: `6`
* ID do Produto: `p2` (Pao) -> Qtd: `1`
* ID do Produto: `p6` (Sonho) -> Qtd: `1`
* ID do Produto: `fim`

**2. Saída do Sistema (Output):**

```prolog
--- ITENS DO CARRINHO ---
   - 3 x Maca (Unidade) (R$ 1.50 un.) .... R$ 4.50
   - 3 x Banana (Duzia) (R$ 4.00 un.) .... R$ 12.00
   - 6 x Detergente (500ml) (R$ 5.00 un.) .... R$ 30.00
   - 1 x Pao Frances (Unidade) (R$ 0.50 un.) .... R$ 0.50
   - 1 x Sonho (Unidade) (R$ 3.50 un.) .... R$ 3.50

--- BASE PARA CALCULAR ---
   - PROMO MACA: 1 item(s) gratis (Economia: R$ 1.50)
   - PROMO LIMPEZA: 6% OFF (6 itens) (Economia: R$ 1.80)
   - PROMO PADARIA: 1 combo(s) Pao + Sonho (Economia: R$ 0.25)
   - PROMO FRUTAS: 10% OFF sobre R$ 12.00 (Economia: R$ 1.20)

--- RESULTADOS ---
   - Subtotal:..... R$ 50.50
   - Descontos:.... R$ 4.75
   - TOTAL A PAGAR:.. R$ 45.75
```

**3. Visualização do Exemplo Acima, pelo Sistema:**

<img width="2000" height="1000" alt="Design sem nome" src="https://github.com/user-attachments/assets/f07c3a0e-8bd7-4123-83db-373f4eb8c656" />


