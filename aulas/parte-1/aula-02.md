---
title: "Aula 02 — Função linear: tabelas, gráficos e previsões"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 2
---

# Aula 02 — Função linear: tabelas, gráficos e previsões
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-02.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na Aula 01, você usou uma regra para prever pedidos de uma loja e marcou pares no plano. Agora vamos descobrir o que os números dessa regra dizem sobre a altura e a inclinação do gráfico. Também veremos por que uma mesma conta pode desenhar pontos separados ou um segmento, dependendo das entradas permitidas.

## 1. O que significam $$a$$ e $$b$$ em $$ax+b$$

Uma regra da forma $$f(x)=ax+b$$, com $$a$$ e $$b$$ fixos, é chamada aqui de **função linear** (ou função afim). Para obter a saída, multiplicamos a entrada $$x$$ por $$a$$ e somamos $$b$$. O **domínio** informa quais entradas podemos usar no modelo; não basta conhecer a expressão.

Retome a loja: $$x$$ é o gasto diário em anúncios, medido em **centenas de reais**, e $$\hat y(x)=2x+10$$ é o número de **pedidos previstos**. O domínio é $$D=\{0,1,2,3,4\}$$. Assim, $$x=3$$ significa R$ 300, e somente esses cinco valores de $$x$$ fazem parte deste modelo ilustrativo.

O número $$b=10$$ é o **valor inicial**: como $$0$$ está no domínio, $$\hat y(0)=2\cdot0+10=10$$. O gráfico contém o ponto $$(0,10)$$, chamado **intercepto vertical**. Seu valor é uma altura em pedidos previstos, não uma taxa de mudança.

Já $$a=2$$ é a **inclinação**: se passarmos de $$x=1$$ para $$x=2$$, a previsão passa de $$12$$ para $$14$$. A entrada aumenta **uma centena de reais** e a saída aumenta **dois pedidos previstos**. O mesmo aumento ocorre de $$x=2$$ para $$x=3$$. Portanto, neste modelo, a inclinação é de **2 pedidos previstos por centena de reais adicional**. Isso não afirma que cada aumento real do gasto produzirá exatamente dois pedidos observados.

{: .exemplo }
> Compare os gastos de R$ 100 e R$ 400 no modelo da loja. Eles correspondem a $$x=1$$ e $$x=4$$, ambos em $$D$$. Temos $$\hat y(1)=2\cdot1+10=12$$ e $$\hat y(4)=2\cdot4+10=18$$. A entrada aumentou $$4-1=3$$ centenas de reais; a previsão aumentou $$18-12=6$$ pedidos. Para cada centena adicional, o aumento previsto foi $$6/3=2$$ pedidos, como indica $$a$$.

Quando a entrada cresce em passos iguais **permitidos pelo domínio**, a saída de $$ax+b$$ muda sempre pelo mesmo valor. Por exemplo, passos de uma unidade produzem mudanças de $$a$$; passos de três unidades produzem mudanças de três vezes $$a$$. O sinal de $$a$$ também importa: positivo indica subida, negativo indica descida e zero indica que a saída não muda ao caminhar para a direita.

## 2. Da tabela aos pontos

Para desenhar a função da loja, calcule cada saída autorizada e marque o par $$(x,\hat y(x))$$ correspondente:

| Gasto $$x$$ (centenas de R$) | Conta | Pedidos previstos $$\hat y(x)$$ | Ponto previsto |
|---|---|---|---|
| $$0$$ | $$2\cdot0+10$$ | $$10$$ | $$(0,10)$$ |
| $$1$$ | $$2\cdot1+10$$ | $$12$$ | $$(1,12)$$ |
| $$2$$ | $$2\cdot2+10$$ | $$14$$ | $$(2,14)$$ |
| $$3$$ | $$2\cdot3+10$$ | $$16$$ | $$(3,16)$$ |
| $$4$$ | $$2\cdot4+10$$ | $$18$$ | $$(4,18)$$ |

No caderno, identifique o eixo horizontal como **gasto (centenas de reais)** e o vertical como **pedidos previstos**. Você pode marcar 0, 1, 2, 3 e 4 no horizontal e 10, 12, 14, 16 e 18 no vertical. Os cinco pontos estão alinhados: a cada avanço de uma marca horizontal corresponde uma subida de dois pedidos.

**Neste domínio, o gráfico tem só cinco pontos separados.** A expressão $$2x+10$$ permite efetuar outras contas, mas entradas como $$1,5$$ e $$5$$ não estão em $$D$$. Ligar os pontos como se já houvesse uma previsão para todo gasto intermediário mudaria o modelo definido.

{: .atencao }
> Um ponto **previsto** não é necessariamente um ponto **observado**. Para um dia com gasto de R$ 300, a entrada é $$x=3$$ e a previsão é $$(3,16)$$. Se nesse dia foram registrados $$y=14$$ pedidos, a observação é $$(3,14)$$. Os pontos têm a mesma posição horizontal, mas alturas diferentes. O acento em $$\hat y$$ marca a previsão; $$y$$ indica o registro observado.

## 3. Mesma expressão, outro domínio

Suponha agora um **novo modelo ilustrativo** para a loja, ainda com a regra $$\hat y_{cont}(x)=2x+10$$, mas com domínio $$[0,4]$$. Isso significa que $$x$$ pode ser **qualquer número real entre 0 e 4**, incluindo as extremidades. As unidades permanecem: $$x$$ em centenas de reais e a saída em pedidos previstos.

{: .exemplo }
> Qual é a previsão do novo modelo para R$ 150? Como R$ 150 correspondem a $$x=1,5$$ centena de reais e $$1,5$$ está em $$[0,4]$$, calculamos $$\hat y_{cont}(1,5)=2\cdot1,5+10=13$$. Marcamos $$(1,5; 13)$$ no gráfico: a vírgula em $$1,5$$ é decimal, e o ponto e vírgula separa as coordenadas. O valor 13 é uma **previsão numérica**, não um registro nem uma garantia de 13 pedidos.

Nesse novo domínio, também são permitidos todos os gastos intermediários. Por isso o gráfico é o **segmento de reta** que vai de $$(0,10)$$ até $$(4,18)$$, incluindo as extremidades. Não é a reta inteira: por exemplo, $$x=5$$ fica fora de $$[0,4]$$. Compare: o primeiro modelo tinha cinco pontos isolados; o novo tem um segmento, embora os dois usem a mesma expressão.

{: .pratique }
> Em um desenho, marque os cinco pontos do primeiro modelo e, em outra cor, o segmento do segundo. Escreva $$D=\{0,1,2,3,4\}$$ ao lado dos pontos e $$[0,4]$$ ao lado do segmento. Qual deles permite marcar a previsão para R$ 150?

## 4. Inclinação negativa, inclinação zero e cuidado com o zero

Considere outro exemplo ilustrativo: $$T(t)=20-2t$$ para $$t$$ entre 0 e 4 horas, isto é, $$t\in[0,4]$$. A saída $$T(t)$$ está em graus Celsius. Podemos ler $$T(t)=(-2)t+20$$: o valor inicial é $$b=20$$ °C e a inclinação é $$a=-2$$ °C por hora. Temos $$T(0)=20$$, $$T(1)=18$$ e $$T(3)=14$$. A cada hora adicional, a temperatura prevista **cai dois graus**. O gráfico é o segmento descendente de $$(0,20)$$ a $$(4,12)$$. A inclinação negativa não significa que a temperatura seja negativa: $$T(1)=18$$ °C é positivo.

Se $$a=0$$, como em $$P(t)=0t+5$$ com $$t\in[0,4]$$, a saída permanece em 5. Seu gráfico é um segmento **horizontal** na altura 5. Observe ainda que $$b$$ só fornece um ponto do gráfico em $$x=0$$ **se zero estiver no domínio**. Por exemplo, para $$g(x)=2x+10$$ definida apenas em $$[1,4]$$, $$b=10$$ continua sendo o termo constante, mas $$(0,10)$$ não pertence ao gráfico.

Antes de marcar qualquer previsão, pergunte: **a entrada está no domínio?** Depois faça a multiplicação antes da soma (use parênteses com números negativos) e confira se o desenho respeita o sinal da inclinação. Essas verificações ajudam a distinguir uma conta correta de uma previsão autorizada pelo modelo.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Mostre as substituições; nos desenhos, identifique eixos, unidades, escala e domínio. Todos os modelos e dados são ilustrativos. Não é necessário ajustar uma reta aos registros observados nesta aula.

1. Para $$f(x)=3x+4$$ no domínio $$\{0,1,2,3\}$$, identifique $$a$$ e $$b$$, calcule $$f(1)$$, $$f(2)$$ e $$f(3)$$ e indique a variação entre as duas primeiras saídas. Qual é o par do intercepto vertical? O gráfico tem quatro pontos ou uma reta inteira?
2. A loja usa $$\hat y(x)=2x+10$$ apenas para $$x\in\{0,1,2,3,4\}$$, com gasto em centenas de reais. Refaça a tabela de entradas e saídas e marque os pontos previstos. Quanto a previsão muda por R$ 100 adicionais? Se para $$x=3$$ foram observados $$y=14$$ pedidos, indique os pontos previsto e observado. É permitida uma previsão para $$x=1,5$$ neste modelo?
3. Para o novo modelo da loja, $$\hat y_{cont}(x)=2x+10$$ com $$x\in[0,4]$$, calcule a previsão para R$ 150. Marque o ponto, descreva a forma do gráfico e explique por que prolongá-lo até $$x=5$$ não representa a função definida.
4. Para $$T(t)=20-2t$$, com $$t\in[0,4]$$ em horas e $$T$$ em °C, determine $$a$$, $$b$$, $$T(0)$$, $$T(2)$$ e $$T(4)$$. Esboce o gráfico e explique, com unidades, o que significa o sinal de $$a$$. $$T(2)$$ é negativa?
5. A regra $$g(x)=0x+6$$ vale para $$x\in[1,3]$$. Calcule $$g(1)$$ e $$g(3)$$, descreva o gráfico e explique por que $$(0,6)$$ pertence ou não a ele. Que papéis têm $$a$$ e $$b$$ nesse caso?

Na próxima aula, veremos como escolher uma reta levando em conta **valores observados**. Aqui os coeficientes já vieram prontos: você aprendeu a interpretar o que a regra prevê e onde ela pode ser usada.
