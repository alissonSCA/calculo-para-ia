---
title: "Aula 33 — Custo de um modelo com dois parâmetros"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 33
---

# Aula 33 — Custo de um modelo com dois parâmetros
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-33.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma previsão pode ficar perto ou longe do que foi observado. Como comparar duas escolhas de modelo usando **os mesmos registros**? Nesta aula, você vai calcular a diferença em cada registro, elevar cada diferença ao quadrado e tirar a média. Papel e calculadora comum bastam; não é preciso programar.

## 1. O que fica fixo e o que podemos escolher

Imagine uma loja: $$x$$ é o gasto diário com anúncios, em **centenas de reais**, e $$y$$ é o número de pedidos observados. Os dois registros **fictícios** desta aula são $$(0,1)$$ e $$(1,3)$$: no primeiro, gasto zero e 1 pedido; no segundo, R$ 100 e 3 pedidos. São dados para praticar, não medições reais. As entradas permitidas são $$D=\{0,1,2,3,4\}$$; aqui temos observações somente para $$x=0$$ e $$x=1$$.

O modelo é $$\hat y_{w,b}(x)=wx+b$$. Lemos $$\hat y$$ como “ípsilon chapéu”: é a **previsão**, em pedidos. Os parâmetros $$w$$ e $$b$$ podem ser quaisquer números reais. $$w$$ indica quanto a previsão muda quando o gasto aumenta uma centena de reais; $$b$$ é a previsão quando $$x=0$$. Ao testar outro par $$(w,b)$$, **as previsões mudam, mas os dois pedidos observados, 1 e 3, não mudam**.

Por exemplo, com $$(w,b)=(1,1)$$, o modelo prevê $$\hat y(0)=1\cdot0+1=1$$ e $$\hat y(1)=1\cdot1+1=2$$. O número 2 é uma previsão; o segundo registro continua sendo $$(1,3)$$.

## 2. Do resíduo à média dos quadrados

Para um registro $$(x_i,y_i)$$, chamamos de **resíduo** a previsão menos a observação: $$r_i(w,b)=wx_i+b-y_i$$. O resíduo está em pedidos e pode ser positivo, negativo ou zero. Seu quadrado $$r_i(w,b)^2$$ está em **pedidos²**; um resíduo de $$-3$$ pedidos, por exemplo, produz $$(-3)^2=9$$ pedidos².

Se tivermos $$n$$ registros fixos, com $$n$$ inteiro positivo, calculamos um quadrado para cada um e tiramos a média:

$$
J(w,b)=\frac{1}{n}\sum_{i=1}^{n}(wx_i+b-y_i)^2.
$$

O índice $$i$$ identifica o registro; o sinal $$\sum$$ pede a soma dos $$n$$ quadrados. Dividir por $$n$$ dá o **custo quadrático médio** $$J$$, em pedidos². Para $$n=1$$, fica só o quadrado daquele registro; com $$n=0$$, não haveria média definida. Como cada quadrado é não negativo e $$n>0$$, $$J(w,b)$$ nunca é negativo.

Nos nossos **dois** registros, a previsão para $$x=0$$ é $$b$$ e para $$x=1$$ é $$w+b$$. Portanto, os resíduos são $$r_1=b-1$$ e $$r_2=w+b-3$$, e o custo fica:

$$
J(w,b)=\frac{(b-1)^2+(w+b-3)^2}{2}.
$$

O primeiro quadrado compara a previsão com **1 observado**; o segundo compara a previsão com **3 observados**. O denominador é 2 porque há dois registros, não porque existem dois parâmetros.

{: .exemplo }
> Para $$(w,b)=(0,0)$$, as previsões são $$0\cdot0+0=0$$ e $$0\cdot1+0=0$$. Os resíduos (previsão menos observado) são $$0-1=-1$$ e $$0-3=-3$$ pedidos. Seus quadrados são $$1$$ e $$9$$ pedidos². A média é $$J(0,0)=(1+9)/2=5$$ pedidos². Mesmo que os dois resíduos sejam negativos, seus quadrados são positivos.

## 3. Comparar pares sem alterar os dados

{: .exemplo }
> Compare $$(1,1)$$ e $$(2,1)$$ nos **mesmos** registros. Para $$(1,1)$$, as previsões são $$1$$ e $$2$$; os resíduos são $$1-1=0$$ e $$2-3=-1$$; os quadrados são $$0$$ e $$1$$. Logo, $$J(1,1)=(0+1)/2=0{,}5$$ pedido². Para $$(2,1)$$, as previsões são $$1$$ e $$3$$; os resíduos são $$0$$ e $$0$$; os quadrados são $$0$$ e $$0$$. Logo, $$J(2,1)=0$$ pedido². Comparando também com o exemplo anterior, $$0<0{,}5<5$$: entre esses pares, $$(2,1)$$ custa menos.

Como nenhum custo pode ser menor que zero, $$(2,1)$$ atinge o menor custo possível **para os dois registros usados**. Isso diz que as duas previsões coincidiram com as duas observações; não garante que o modelo acertará pedidos de outro dia. O valor $$J(2,1)=0$$ continua se referindo apenas a $$(0,1)$$ e $$(1,3)$$: não se acrescenta um registro à média sem redefinir o conjunto de dados.

{: .atencao }
> No gráfico de gasto versus pedidos, $$x$$ é o gasto e $$\hat y$$ é a previsão. Já ao comparar custos, o par $$(w,b)$$ é uma posição no plano dos **parâmetros**, e $$J(w,b)$$ é o valor correspondente. Não confunda as duas situações.

## 4. Prática — mantenha os registros à vista

Escreva $$(0,1)$$ e $$(1,3)$$ no alto da folha. Antes das contas, **preveja**: mudar de $$(0,0)$$ para $$(0,1)$$ zera os dois resíduos? Depois, teste os quatro pares na ordem da tabela. Calcule as duas previsões, subtraia as observações correspondentes, eleve cada resíduo ao quadrado e divida a soma por 2. Registre se sua previsão inicial foi confirmada ou corrigida.

| Par $$(w,b)$$ | Previsões em $$x=0;1$$ | Resíduos $$r_1;r_2$$ | Quadrados $$r_1^2;r_2^2$$ | Média $$J$$ (pedidos²) |
|---|---|---|---|---|
| $$(0,0)$$ | ______ | ______ | ______ | ______ |
| $$(0,1)$$ | ______ | ______ | ______ | ______ |
| $$(1,1)$$ | ______ | ______ | ______ | ______ |
| $$(2,1)$$ | ______ | ______ | ______ | ______ |

Faça a tabela no papel. Se tiver uma calculadora gráfica com controles, você também pode manter os dois pontos observados visíveis e variar $$w$$ e $$b$$ na regra $$\hat y=wx+b$$. Confira no gráfico as previsões em $$x=0$$ e $$x=1$$, mas **anote os quadrados e a média**: ver a reta não substitui a conta. Um traço desenhado para gastos fora de $$D$$ não amplia o domínio escolhido. Não é necessário usar gráfico nem código.

## Fixação — resolva no caderno

Mostre previsões, resíduos, quadrados e média quando houver cálculo de custo. Use os dados fictícios $$(0,1)$$ e $$(1,3)$$, $$D=\{0,1,2,3,4\}$$ e $$\hat y_{w,b}(x)=wx+b$$, salvo quando o enunciado disser outra coisa. Não é preciso usar derivadas.

1. Identifique o que é observado e o que é ajustável. Escreva os resíduos dos dois registros para um par real $$(w,b)$$ qualquer e monte $$J(w,b)$$. Por que dividimos por 2? Qual a unidade e quais valores de sinal $$J$$ pode ter?
2. Refaça as contas de custo para $$(0,0)$$, $$(1,1)$$ e $$(2,1)$$, incluindo os dois quadrados de cada par. Ordene os três custos e explique por que zero é o mínimo possível para **estes dois registros**.
3. **Apenas um registro, em um caso separado:** suponha o dado fictício $$(2,5)$$, com $$n=1$$. Escreva o custo desse caso e compare os pares $$(1,1)$$ e $$(2,1)$$. Se houver custo zero, isso prova que qualquer outra previsão estará correta? Explique.
4. Use sua tabela da prática: compare $$(0,0)$$ com $$(0,1)$$. Ao variar só $$b$$ com $$w=0$$, o que ocorre com cada previsão? Qual registro ainda não coincide com a previsão em $$(0,1)$$? Sua estimativa anterior à conta foi confirmada?
5. **Outro dado hipotético, fora do custo original:** suponha que se observou $$(2,4)$$. Para $$(w,b)=(2,1)$$, calcule previsão, resíduo e quadrado nesse dado. O custo original passa automaticamente a incluí-lo? Se você **definir um novo custo** com os três registros, calcule a nova média para esse par e explique por que o ajuste dos dois primeiros não garante acerto em novos registros.

Na Aula 34, as derivadas parciais ajudarão a estudar o gradiente de um custo. Por enquanto, pratique a construção e a interpretação de $$J$$ a partir de observações fixas.
