---
title: "Aula 11 — Aproximação e limites pelo gráfico"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 11
---

# Aula 11 — Aproximação e limites pelo gráfico
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-11.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

O que acontece com a saída quando a entrada chega *perto* de um número? A pergunta é diferente de calcular a saída **nesse** número. Nesta aula, você vai ler tabelas e esboços, comparar essas duas perguntas e conferir a tendência pela regra da função. Basta papel; calculadora comum é opcional.

## 1. Primeiro, confira o domínio

Na loja estudada antes, a expressão $$2x+10$$ podia representar um modelo com domínio $$D_1=\{0,1,2,3,4\}$$ ou outro com domínio $$D_2=[0,4]$$. Perto de $$1$$, o segundo permite entradas como $$0,9$$, $$0,99$$, $$1,01$$ e $$1,1$$; o primeiro não permite nenhuma delas. Fazer a conta com $$0,99$$ não inclui essa entrada no modelo de domínio $$D_1$$.

Para estudar a aproximação em $$1$$ **pelos dois lados**, precisamos de entradas permitidas diferentes de $$1$$ tão próximas dele quanto quisermos, menores e maiores que $$1$$. Isso ocorre em $$D_2$$, mas não em $$D_1$$: os pontos de $$D_1$$ estão isolados. Aqui estudaremos regras com essa possibilidade dos dois lados do alvo. Uma lista finita de pontos não fornece, por si só, o limite descrito nesta aula.

{: .exemplo }
> Seja $$g(x)=2x+10$$, com $$x\in[0,4]$$. Temos $$g(0,99)=11,98$$ e $$g(1,01)=12,02$$. Ao chegar mais perto de $$1$$ de ambos os lados, $$2x+10$$ chega mais perto de $$12$$. Escrevemos $$\lim_{x\to1}g(x)=12$$. Neste caso, também $$g(1)=12$$, mas as duas respostas vêm de perguntas distintas.

Lemos $$\lim_{x\to1}g(x)=12$$ assim: “o limite de $$g(x)$$ quando $$x$$ tende a $$1$$ é $$12$$”. A seta $$x\to1$$ fala da **entrada se aproximando**, sem precisar usar $$x=1$$; o número $$12$$ é a **altura para a qual a saída se aproxima**. No desenho de $$g$$, trace a reta e marque $$(1,12)$$: o ponto pertence à função, mas o limite é lido olhando os trechos próximos dele.

Antes de concluir a partir de um gráfico, identifique o alvo no eixo horizontal e acompanhe as alturas à medida que se aproxima por entradas permitidas de cada lado. Verifique a regra também: um desenho mostra apenas uma parte e pode ocultar mudanças muito perto do alvo.

## 2. Uma reta com um buraco

Agora considere a regra definida para todos os reais, **exceto $$1$$**:

$$
f(x)=\frac{x^{2}-1}{x-1},\qquad x\ne1.
$$

Em $$x=1$$, a fração teria denominador zero. Portanto **$$f(1)$$ não existe**. Ainda podemos usar entradas permitidas que chegam cada vez mais perto de $$1$$ dos dois lados:

| Entrada menor que $$1$$ | Saída $$f(x)$$ | Entrada maior que $$1$$ | Saída $$f(x)$$ |
|---|---|---|---|
| $$0,9$$ | $$1,9$$ | $$1,1$$ | $$2,1$$ |
| $$0,99$$ | $$1,99$$ | $$1,01$$ | $$2,01$$ |
| $$0,999$$ | $$1,999$$ | $$1,001$$ | $$2,001$$ |

{: .exemplo }
> A tabela sugere a altura $$2$$. Para conferir pela regra, note que $$x^{2}-1=(x-1)(x+1)$$. **Somente quando $$x\ne1$$** podemos cancelar $$x-1$$: então $$f(x)=x+1$$. Se as entradas permitidas se aproximam de $$1$$, as saídas $$x+1$$ se aproximam de $$2$$. Assim, $$\lim_{x\to1}f(x)=2$$, embora $$f(1)$$ não exista. O cancelamento não autoriza substituir $$1$$ na fração original.

Imagine o gráfico: desenhe os eixos $$x$$ e $$f(x)$$, trace a reta de altura $$x+1$$ à esquerda e à direita de $$1$$ e faça um **círculo vazio em $$(1,2)$$**. O círculo vazio indica que esse par não pertence ao gráfico. O traço chegando perto da altura $$2$$ indica o limite. Tabela e desenho ajudam a *sugerir* a tendência; a igualdade $$f(x)=x+1$$ em **todas as entradas permitidas** perto de $$1$$ é o que a confirma aqui. Poucas amostras ou uma imagem pouco nítida não garantem, sozinhas, o que ocorre ainda mais perto.

{: .atencao }
> Pode haver limite mesmo quando falta a saída no alvo. Se outra função $$h$$ tiver $$h(x)=f(x)$$ para $$x\ne1$$ e $$h(1)=7$$, seu desenho terá o mesmo círculo vazio em $$(1,2)$$ e um ponto cheio em $$(1,7)$$. A aproximação continua dando $$\lim_{x\to1}h(x)=2$$, mas $$h(1)=7$$: mudar só a saída em $$1$$ não altera as saídas próximas a $$1$$.

## 3. ReLU: dois trechos se encontram

A função ReLU aceita qualquer número real e usa duas regras: $$ReLU(z)=0$$ para $$z\leq0$$ e $$ReLU(z)=z$$ para $$z>0$$. Perto do zero, as entradas $$-0,1$$ e $$-0,01$$ dão saída $$0$$; as entradas $$0,1$$ e $$0,01$$ dão saídas $$0,1$$ e $$0,01$$. Dos dois lados, as alturas chegam perto de $$0$$.

Desenhe o eixo horizontal $$z$$ e o vertical $$ReLU(z)$$: há um trecho horizontal de altura $$0$$ para entradas negativas e um trecho diagonal para entradas positivas. Eles se encontram em $$(0,0)$$. Pela própria regra, ambos se aproximam da altura $$0$$; logo $$\lim_{z\to0}ReLU(z)=0$$. Também $$ReLU(0)=0$$. Uma troca de fórmula no alvo não impede o limite.

{: .pratique }
> Em qualquer esboço, pergunte separadamente: “Há entradas permitidas cada vez mais próximas dos dois lados?”, “A que altura chegam os traços?” e “Existe um ponto cheio exatamente no alvo?”. A resposta à última pergunta não substitui a resposta sobre o limite.

## Fixação — resolva no caderno

Use entradas permitidas diferentes do alvo ao investigar uma aproximação. Nomeie os eixos dos esboços. Uma tabela ajuda a estimar; quando houver uma regra, use-a para justificar a tendência.

1. Compare $$D_1=\{0,1,2,3,4\}$$ e $$D_2=[0,4]$$ para $$g(x)=2x+10$$. Em qual domínio há entradas arbitrariamente próximas de $$1$$ dos dois lados? Calcule $$g(0,99)$$ e $$g(1,01)$$ no modelo adequado e indique a altura de aproximação. Por que o mesmo procedimento não se aplica a $$D_1$$?
2. Para $$f(x)=(x^{2}-1)/(x-1)$$, $$x\ne1$$, calcule as saídas em $$0,9$$, $$0,99$$, $$1,01$$ e $$1,1$$. Compare $$\lim_{x\to1}f(x)$$ e $$f(1)$$. Fatore o numerador e esboce o gráfico, indicando se há ponto em $$(1,2)$$.
3. Para $$h(x)=f(x)$$ quando $$x\ne1$$ e $$h(1)=7$$, compare $$\lim_{x\to1}h(x)$$ e $$h(1)$$. Em um esboço, distinga com círculo vazio e ponto cheio as alturas envolvidas.
4. Complete uma tabela da ReLU para $$z=-0,1$$, $$-0,01$$, $$0$$, $$0,01$$ e $$0,1$$. Desenhe os dois trechos; compare a altura de aproximação em $$z=0$$ com $$ReLU(0)$$.
5. Seja $$E(a)=(a-2)^{2}$$, com $$a\in[0,3]$$. Calcule $$E(1,9)$$, $$E(1,99)$$, $$E(2,01)$$ e $$E(2,1)$$. Esboce a curva perto de $$2$$, compare a altura de aproximação com $$E(2)$$ e explique por que quatro valores, sem conhecer a regra, não garantiriam essa tendência.
