---
title: "Aula 03 — Ajustando uma reta a observações"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 3
---

# Aula 03 — Ajustando uma reta a observações
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-03.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na loja ilustrativa das aulas anteriores, $$x$$ mede o gasto diário em anúncios em **centenas de reais**, e $$y$$ indica pedidos **observados**. A regra $$\hat y(x)=2x+10$$ fornecia pedidos **previstos** para $$D=\{0,1,2,3,4\}$$. Por exemplo, com $$x=3$$ (R$ 300), ela prevê 16 pedidos, embora o registro daquele dia seja $$y=14$$. Nesta aula, vamos escolher os números de uma regra $$\hat y(x)=ax+b$$ para que ela coincida com dois registros. Os dados são inventados para aprender o procedimento.

## 1. Escolhendo a inclinação e o valor inicial

Se queremos que uma regra da forma $$ax+b$$ passe por dois registros $$(x_1,y_1)$$ e $$(x_2,y_2)$$, com **entradas distintas** $$x_1\ne x_2$$, primeiro calculamos a mudança de pedidos por unidade de gasto. Depois usamos um dos registros para encontrar o termo constante:

$$
a=(y_2 - y_1)/(x_2 - x_1), \qquad b=y_1 - ax_1.
$$

Leia a primeira conta assim: **diferença das saídas dividida pela diferença das entradas**. A divisão só faz sentido quando $$x_2 - x_1\ne0$$. O número $$a$$ é a inclinação, ou variação prevista por centena de reais. O número $$b$$ é a previsão em $$x=0$$, se zero pertencer ao domínio. Não precisamos ter observado um dia com gasto zero para calcular $$b$$.

{: .exemplo }
> A loja registrou $$(1,12)$$ e $$(3,14)$$. A entrada passou de 1 para 3 centenas de reais: $$3-1=2$$. Os pedidos observados passaram de 12 para 14: $$14-12=2$$. Portanto, $$a=(14-12)/(3-1)=2/2=1$$ pedido por centena de reais. Usando o primeiro registro, $$b=y_1 - ax_1=12-1\cdot1=11$$. A regra ajustada é $$\hat y(x)=x+11$$, para $$x\in D$$. Confira: $$\hat y(1)=12$$ e $$\hat y(3)=14$$, os valores dos dois registros usados na conta.

O ajuste mudou os parâmetros de $$(a,b)=(2,10)$$ para $$(1,11)$$. Em $$x=0$$, a nova previsão é 11 pedidos; isso **não significa** que houve um dia observado com zero gasto e 11 pedidos. Tampouco significa que todo novo registro coincidirá com a regra.

{: .exemplo }
> Considere outra dupla independente, $$(2,9)$$ e $$(4,15)$$, com entradas em $$D$$. Temos $$a=(15-9)/(4-2)=6/2=3$$ e $$b=y_1 - ax_1=9-3\cdot2=3$$. Logo $$\hat y(x)=3x+3$$, para $$x\in D$$. A verificação dá $$\hat y(2)=9$$ e $$\hat y(4)=15$$. Em $$x=3$$, a regra dá 12 **previstos**; não foi informado um registro observado para essa entrada nesta dupla.

{: .atencao }
> Para os registros $$(2,9)$$ e $$(2,15)$$, a entrada é a mesma. Uma função não pode atribuir a $$x=2$$ duas saídas diferentes ao mesmo tempo. Além de tornar o denominador da fórmula igual a zero, essa dupla não admite ajuste exato por uma única regra $$ax+b$$.

## 2. Comparando previsão e observação

Para verificar uma regra em um dia registrado, compare sua **previsão** $$\hat y(x)$$ com o valor **observado** $$y$$. Chamamos a diferença de **resíduo**, sempre nesta ordem: $$r=\hat y(x)-y$$. Resíduo positivo significa previsão acima do registro; negativo, abaixo; zero, coincidência *naquele dia*.

| Gasto $$x$$ (centenas de R$) | Observado $$y$$ | Inicial $$2x+10$$ | Resíduo inicial | Ajustado $$x+11$$ | Resíduo ajustado |
|---|---|---|---|---|---|
| $$1$$ | $$12$$ | $$12$$ | $$12-12=0$$ | $$12$$ | $$12-12=0$$ |
| $$3$$ | $$14$$ | $$16$$ | $$16-14=2$$ | $$14$$ | $$14-14=0$$ |

Em $$x=3$$, a previsão inicial era 16, mas o observado continua sendo 14. Trocar a fórmula muda a **previsão**, não o registro. Os dois resíduos da regra ajustada são zero porque escolhemos $$a$$ e $$b$$ justamente a partir desses dois dias.

Agora acrescente um **terceiro registro ilustrativo**: $$(2,15)$$. A regra ajustada prevê $$\hat y(2)=2+11=13$$ pedidos. O resíduo é $$r=13-15=-2$$ pedidos: a previsão ficou dois pedidos abaixo do observado. Acertar exatamente os dois registros escolhidos para o ajuste não garante acerto em outro dia.

O gráfico da regra ajustada da loja tem apenas os cinco pontos previstos $$(0,11)$$, $$(1,12)$$, $$(2,13)$$, $$(3,14)$$ e $$(4,15)$$, pois $$D=\{0,1,2,3,4\}$$. Os registros observados $$(1,12)$$, $$(3,14)$$ e $$(2,15)$$ devem ser marcados separadamente. O registro $$(2,15)$$ não coincide com o ponto previsto $$(2,13)$$. Um aplicativo pode traçar uma linha contínua, mas **neste modelo** os valores entre as entradas de $$D$$ não estão autorizados. Calcular $$x+11$$ para $$x=5$$ também não amplia o domínio.

## 3. Experimento: mude a regra, mantenha os registros

No papel ou, se estiver acessível, em uma calculadora gráfica com controles para $$a$$ e $$b$$, mantenha fixos os registros $$(1,12)$$ e $$(3,14)$$. Teste primeiro $$(a,b)=(2,10)$$ e depois $$(a,b)=(1,11)$$ na expressão $$\hat y(x)=ax+b$$. Complete a tabela por substituição. As entradas 0 e 4 pertencem a $$D$$; as duas últimas colunas são resíduos nos dias observados.

| Par $$(a,b)$$ | $$\hat y(0)$$ | $$\hat y(4)$$ | $$\hat y(1)-12$$ | $$\hat y(3)-14$$ |
|---|---|---|---|---|
| $$(2,10)$$ | complete | complete | complete | complete |
| $$(1,11)$$ | complete | complete | complete | complete |

Desenhe o eixo horizontal como gasto em centenas de reais e o vertical como pedidos. Marque os registros com um símbolo e as previsões com outro. Se uma ferramenta mostrar um traço contínuo, use somente os pontos das cinco entradas de $$D$$ para interpretar as previsões da loja. Confira as contas mesmo que o desenho pareça convincente: mudar $$a$$ e $$b$$ não altera os registros observados.

## Fixação — resolva no caderno

Reserve cerca de 35 minutos; mostre as contas e inclua unidades quando couber. Nos itens sobre a loja, use $$D=\{0,1,2,3,4\}$$, com $$x$$ em centenas de reais, $$y$$ observado em pedidos e resíduo igual a **previsão menos observação**. Papel e calculadora comum bastam. Os dados são ilustrativos.

1. Ajuste $$\hat y(x)=ax+b$$ aos registros da loja $$(1,12)$$ e $$(3,14)$$. Mostre $$y_2 - y_1$$, $$x_2 - x_1$$, $$a$$ e $$b$$; confira as duas previsões e interprete $$a$$ em pedidos por centena de reais.
2. Nos dois registros do item 1, compare $$\hat y_0(x)=2x+10$$ com a regra ajustada: calcule a previsão e o resíduo de cada regra em $$x=1$$ e em $$x=3$$. Qual delas coincide com ambos os registros? Explique a diferença entre $$y$$ e $$\hat y(3)$$.
3. Para outra dupla de registros ilustrativos, $$(2,9)$$ e $$(4,15)$$, ajuste uma regra $$\hat y(x)=ax+b$$ e confira-a nos dois registros. Calcule $$\hat y(3)$$: esse número é uma observação ou uma previsão? Justifique.
4. **Registro da prática:** complete a tabela da seção 3 para os dois pares $$(a,b)$$; diga qual par coincide com os dois registros. Esboce os eixos com escala e distinga registros de previsões em $$x=0$$ e $$x=4$$. Uma linha contínua exibida na tela pertence ao gráfico desta regra com domínio $$D$$?
5. Um terceiro dia da loja registrou $$(2,15)$$. Use a regra ajustada no item 1 para encontrar a previsão e o resíduo. O que esse resultado diz sobre ajustar exatamente dois registros? Uma única regra $$ax+b$$ poderia coincidir ao mesmo tempo com $$(2,9)$$ e $$(2,15)$$? Explique.

{: .pratique }
> Antes de comparar respostas, pergunte em cada conta: a entrada está em $$D$$? O número veio de um registro ou da fórmula? Na subtração do resíduo, qual deles deve vir primeiro?
