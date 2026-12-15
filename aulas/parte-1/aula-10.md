---
title: "Aula 10 — Comparando modelos e gráficos"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 10
---

# Aula 10 — Comparando modelos e gráficos
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-10.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Um modelo pode prever números diferentes quando mudamos uma parte de sua regra. Nesta aula, vamos comparar previsões para **o mesmo dia**, transformar a diferença entre previsão e observação em erro quadrático e localizar o menor erro em um gráfico. Papel, lápis e calculadora comum bastam.

## 1. O dia é fixo; a regra muda

Voltamos à loja ilustrativa: $$x$$ é o gasto diário em anúncios, em **centenas de reais**, e $$y$$ é o número de pedidos **observados**. O registro que vamos estudar é $$x=3$$ (R$ 300) e $$y=14$$ pedidos. Esses números são inventados para estudo. A regra inicial, $$\hat y(x)=2x+10$$, previa $$16$$ pedidos nesse dia.

Agora conservamos o $$10$$ e deixamos variar apenas o número $$a$$:

$$
\hat y_a(x)=ax+10,\quad x\in D=\{0,1,2,3,4\},\quad a\in[0,3].
$$

O símbolo $$\hat y$$ indica **previsão**, não observação. Cada escolha de $$a$$ dá um modelo diferente; $$a=2$$ recupera a regra inicial. Para cada modelo, só são permitidos os cinco gastos de $$D$$. Já $$a$$ pode ser **qualquer número real** entre $$0$$ e $$3$$, incluindo as extremidades. Ao comparar as regras neste dia, **$$x=3$$ e $$y=14$$ não mudam**. Substituímos somente $$x$$ na previsão: $$\hat y_a(3)=3a+10$$ pedidos.

## 2. Do resíduo ao erro quadrático

O **resíduo** é a previsão menos o valor observado. Se for negativo, a previsão ficou abaixo do registro; se for positivo, ficou acima. Para este dia:

$$
r(a)=\hat y_a(3)-14=(3a+10)-14=3a-4.
$$

Para medir a diferença sem confundir os sinais, elevamos o resíduo ao quadrado. O **erro quadrático deste registro** é

$$
E(a)=[r(a)]^2=(3a-4)^2,\quad a\in[0,3].
$$

A entrada de $$E$$ é **$$a$$**, não o gasto $$x$$. A previsão e o resíduo são medidos em pedidos; $$E$$ é medido em pedidos ao quadrado. Um quadrado nunca é negativo.

{: .exemplo }
> Compare $$a=2$$ e $$a=1$$ para o dia $$(3,14)$$. Com $$a=2$$, a previsão é $$3\cdot2+10=16$$, o resíduo é $$16-14=2$$ e o erro é $$2^2=4$$. Com $$a=1$$, a previsão é $$3\cdot1+10=13$$, o resíduo é $$13-14=-1$$ e o erro é $$(-1)^2=1$$. Neste registro, $$a=1$$ erra menos que $$a=2$$; o observado continua sendo $$14$$.

Veja outros valores. Em cada linha, faça as contas na ordem **previsão → resíduo → quadrado**.

| $$a$$ | Previsão $$\hat y_a(3)$$ | Observado $$y$$ | Resíduo $$r(a)$$ | Erro $$E(a)$$ |
|---:|---:|---:|---:|---:|
| $$0$$ | $$10$$ | $$14$$ | $$-4$$ | $$16$$ |
| $$1$$ | $$13$$ | $$14$$ | $$-1$$ | $$1$$ |
| $$4/3$$ | $$14$$ | $$14$$ | $$0$$ | $$0$$ |
| $$3/2$$ | $$14,5$$ | $$14$$ | $$0,5$$ | $$0,25$$ |
| $$2$$ | $$16$$ | $$14$$ | $$2$$ | $$4$$ |
| $$3$$ | $$19$$ | $$14$$ | $$5$$ | $$25$$ |

Reduzir $$a$$ de $$2$$ para $$1$$ diminuiu $$E$$ de $$4$$ para $$1$$. Mas reduzir de $$1$$ para $$0$$ aumentou $$E$$ de $$1$$ para $$16$$: um coeficiente menor nem sempre melhora a previsão.

## 3. O gráfico e seu ponto mais baixo

No gráfico do erro, o eixo **horizontal** representa $$a$$ de $$0$$ a $$3$$; o **vertical** representa $$E(a)$$ de $$0$$ a pelo menos $$25$$. Marque os pontos $$(0,16)$$, $$(1,1)$$, $$(4/3,0)$$, $$(3/2,1/4)$$, $$(2,4)$$ e $$(3,25)$$. No quarto ponto, $$a=3/2$$ e $$E=1/4=0,25$$. Una os pontos por uma curva suave em forma de U, **somente no intervalo $$[0,3]$$**.

O ponto mais baixo, chamado **vértice**, é $$(4/3,0)$$ no plano $$(a,E)$$. Podemos confirmar sem derivadas: $$E(a)=(3a-4)^2\geq0$$ para qualquer $$a$$ permitido. O quadrado vale zero quando $$3a-4=0$$, ou seja, quando $$a=4/3$$. Como $$4/3$$ pertence a $$[0,3]$$, o mínimo é **$$E(4/3)=0$$**. Nesse dia, $$\hat y_{4/3}(3)=3\cdot(4/3)+10=14$$: previsão e observação coincidem. Aproximadamente, $$4/3$$ vale $$1,33$$.

{: .atencao }
> O gráfico $$(a,E(a))$$ é uma curva contínua porque $$a$$ aceita todos os reais em $$[0,3]$$. O gráfico $$(x,\hat y_a(x))$$ de **um modelo da loja** tem só cinco pontos, pois $$x$$ está no conjunto discreto $$D$$. Uma reta desenhada fora de $$D$$ não amplia os gastos permitidos.

## 4. Acertar um dia não é acertar todos

Considere um **segundo registro ilustrativo**, $$(x,y)=(2,15)$$. Ele não foi usado para construir $$E(a)=(3a-4)^2$$: essa expressão mede o erro **somente do primeiro registro** $$(3,14)$$.

{: .exemplo }
> No segundo registro, compare $$a=4/3$$ com $$a=2$$, sempre com termo constante $$10$$. Para $$a=4/3$$, a previsão é $$2\cdot(4/3)+10=38/3$$; o resíduo é $$38/3-15=-7/3$$ e o erro quadrático é $$49/9$$. Para $$a=2$$, a previsão é $$2\cdot2+10=14$$; o resíduo é $$14-15=-1$$ e o erro é $$1$$. Portanto, entre essas duas regras, $$a=2$$ erra menos no segundo registro, embora $$a=4/3$$ tenha erro zero no primeiro.

O mínimo de $$E$$ descreve apenas o dia com $$x=3$$ e $$y=14$$. Para comparar vários dias juntos, seria preciso definir outra forma de combinar seus erros; acertar um registro não garante acerto em novos dias.

## Fixação — resolva no caderno

Mostre as contas e identifique quando um número é previsão, observação, resíduo ou erro. Use $$D=\{0,1,2,3,4\}$$, $$a\in[0,3]$$ e $$\hat y_a(x)=ax+10$$, salvo quando o enunciado indicar outro registro.

1. Para o dia $$(3,14)$$, indique o gasto em reais, o número observado, o parâmetro que pode variar e o termo que permanece constante. Escreva $$\hat y_a(3)$$, $$r(a)$$ e $$E(a)$$ com seus respectivos domínios. Por que $$E(a)$$ não pode ser negativo?
2. Para $$a=0$$, $$a=1$$ e $$a=2$$, calcule previsão, resíduo e erro quadrático do dia $$(3,14)$$. Em qual caso a previsão fica acima do observado? Reduzir $$a$$ de $$2$$ até $$0$$ sempre diminui o erro?
3. Para $$a=4/3$$ e $$a=3/2$$, calcule previsão, resíduo e erro do dia $$(3,14)$$. Qual deles dá o menor erro? Justifique por que esse erro é mínimo em todo $$[0,3]$$ e escreva o vértice como par $$(a,E)$$.
4. **Atividade gráfica opcional, no papel:** usando a tabela, desenhe e rotule os eixos $$a$$ e $$E$$; use $$0$$ a $$3$$ no horizontal e $$0$$ a $$25$$ no vertical. Marque os seis pontos e esboce a curva apenas em $$[0,3]$$. Confira $$E(1)$$ e $$E(2)$$ por substituição. Por que o gráfico do erro tem uma curva, enquanto o gráfico de cada modelo em função de $$x$$ tem só cinco pontos?
5. Para o segundo registro $$(2,15)$$, calcule previsão, resíduo e erro quadrático com $$a=4/3$$ e com $$a=2$$. Qual regra tem menor erro nesse registro? Explique por que o mínimo do gráfico do primeiro dia não decide automaticamente qual regra é melhor para os dois registros.
