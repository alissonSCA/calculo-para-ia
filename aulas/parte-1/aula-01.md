---
title: "Aula 01 — Números, plano cartesiano e ideia de função"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 1
---

# Aula 01 — Números, plano cartesiano e ideia de função
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-01.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma tabela pode registrar uma entrada e uma saída; um ponto no plano pode mostrar esse mesmo par. Nesta aula, você vai passar das contas aos pontos e dos pontos a uma primeira ideia de função. Faça os desenhos no caderno: não é preciso programar nem usar uma ferramenta gráfica.

## 1. Sinais e ordem das contas

Na reta numérica, os números negativos ficam à esquerda do zero e os positivos, à direita. O sinal de menos pode fazer parte de um número, como em $$-2$$, ou indicar uma subtração, como em $$5-2$$. Para calcular $$4-(-2)$$, subtraímos um número negativo: isso equivale a somar $$2$$. Logo, $$4-(-2)=4+2=6$$. Já em $$-2+5$$, avançamos cinco unidades à direita a partir de $$-2$$ e chegamos a $$3$$.

**Parênteses mudam a ordem das operações.** Em $$2\cdot(3+1)$$, resolvemos primeiro $$3+1=4$$ e depois multiplicamos: $$2\cdot4=8$$. Sem os parênteses, em $$2\cdot3+1$$, a multiplicação vem antes da soma: $$6+1=7$$. O ponto $$\cdot$$ significa multiplicação.

{: .exemplo }
> Calcule $$2\cdot(-3)+10$$. Primeiro, $$2\cdot(-3)=-6$$. Depois, $$-6+10=4$$. Escrever a etapa intermediária ajuda a preservar o sinal negativo.

## 2. Um par ordenado indica uma posição

Desenhe uma linha horizontal e outra vertical cruzando-se no zero. A horizontal é o **eixo $$x$$**, a vertical é o **eixo $$y$$** e o encontro é a **origem $$(0,0)$$**. Um par ordenado $$(x,y)$$ informa primeiro a posição horizontal e depois a vertical.

Para marcar $$(2,3)$$, parta da origem, ande duas unidades para a direita e três para cima. Para $$(-2,1)$$, ande duas para a esquerda e uma para cima. A ordem importa: $$(2,3)$$ e $$(3,2)$$ são pontos diferentes. Se uma coordenada for zero, o ponto estará sobre um eixo: $$(0,3)$$ fica no vertical e $$(3,0)$$ no horizontal.

{: .pratique }
> Marque $$(2,3)$$, $$(3,2)$$, $$(-2,1)$$ e $$(0,3)$$ em uma malha com um quadrinho por unidade. Antes de comparar com outra pessoa, releia em cada ponto a coordenada horizontal e depois a vertical.

Escolha uma **escala** e escreva os valores nos eixos. Se houver entradas negativas, deixe espaço à esquerda da origem; se houver saídas negativas, deixe espaço abaixo dela. Não basta desenhar pontos aproximados: identifique os eixos e a unidade usada.

## 3. Da entrada à saída

Uma **função** é uma regra que atribui a cada entrada permitida **exatamente uma saída**. O **domínio** é o conjunto dessas entradas. Considere $$f(x)=2x+1$$ com domínio $$D=\{-1,0,2\}$$. Aqui, só vamos usar as três entradas de $$D$$.

| Entrada $$x$$ | Conta $$2x+1$$ | Saída $$f(x)$$ | Ponto $$(x,f(x))$$ |
|---|---|---|---|
| $$-1$$ | $$2\cdot(-1)+1=-2+1$$ | $$-1$$ | $$(-1,-1)$$ |
| $$0$$ | $$2\cdot0+1=0+1$$ | $$1$$ | $$(0,1)$$ |
| $$2$$ | $$2\cdot2+1=4+1$$ | $$5$$ | $$(2,5)$$ |

Cada linha representa um par entrada–saída e, portanto, um ponto que pode ser marcado no plano. A expressão $$2x+1$$ também permite *efetuar a conta* para $$x=3$$, mas, **nesta função**, $$3$$ não pertence ao domínio. Não acrescentamos $$(3,7)$$ ao conjunto de pontos definido acima.

{: .atencao }
> Entradas diferentes podem produzir a mesma saída em outra função. O que não pode acontecer é uma única entrada receber duas saídas diferentes na mesma regra.

## 4. Um modelo prevê; um registro observa

Imagine uma loja que relaciona gasto diário em anúncios com número de pedidos. Vamos medir o gasto $$x$$ em **centenas de reais**: $$x=3$$ significa R$ 300. Para as entradas $$D=\{0,1,2,3,4\}$$, suponha que a loja use o modelo ilustrativo $$\hat y(x)=2x+10$$ para prever pedidos. Lemos $$\hat y(x)$$ como “ípsilon chapéu de xis”; o chapéu lembra que estamos falando de **previsão**, e não de um fato observado.

| Gasto $$x$$ (centenas de R$) | Previsão $$\hat y(x)$$ (pedidos) | Ponto previsto |
|---|---|---|
| $$0$$ | $$2\cdot0+10=10$$ | $$(0,10)$$ |
| $$1$$ | $$2\cdot1+10=12$$ | $$(1,12)$$ |
| $$2$$ | $$2\cdot2+10=14$$ | $$(2,14)$$ |
| $$3$$ | $$2\cdot3+10=16$$ | $$(3,16)$$ |
| $$4$$ | $$2\cdot4+10=18$$ | $$(4,18)$$ |

{: .exemplo }
> Em um dia com gasto de R$ 300, a entrada é $$x=3$$. O modelo prevê $$\hat y(3)=2\cdot3+10=16$$ pedidos. Se a loja observou $$y=14$$ pedidos, temos dois pontos: **previsão** $$(3,16)$$ e **observação** $$(3,14)$$. O gasto é o mesmo; a altura no eixo dos pedidos é diferente.

Ao desenhar, identifique o eixo horizontal como **gasto (centenas de reais)** e o vertical como **pedidos**. Use uma unidade de gasto por quadrinho no horizontal e, se necessário, dois pedidos por quadrinho no vertical. Rotule os pontos observados e previstos separadamente. Estes números são inventados para estudo: o modelo não descreve necessariamente uma loja real. Além disso, $$x=5$$ está fora de $$D$$; fazer a conta $$2\cdot5+10$$ não torna válida uma previsão para esse gasto **no modelo definido aqui**.

## Fixação — resolva no caderno

Reserve cerca de 35 minutos. Mostre ao menos uma etapa nas contas e justifique suas decisões. Use papel quadriculado se tiver; calculadora comum é opcional.

1. Calcule $$-3+7$$, $$5-(-2)$$, $$2\cdot(3+1)$$ e $$2\cdot3+1$$. Explique por que as duas últimas contas dão resultados diferentes.
2. Trace e nomeie os eixos $$x$$ e $$y$$, a origem e a escala de uma unidade por quadrinho. Marque $$A=(-2,1)$$, $$B=(1,-2)$$, $$C=(0,3)$$ e $$D=(3,0)$$. Qual ponto está no eixo vertical? Qual está no horizontal? $$A$$ e $$B$$ coincidem?
3. A função $$f(x)=2x+3$$ tem domínio $$\{-1,0,2\}$$. Monte a tabela com entradas, saídas e pares $$(x,f(x))$$; marque os pontos. Os pontos $$(2,7)$$ e $$(1,5)$$ pertencem à função? Justifique com a conta **e** com o domínio.
4. Uma regra $$g$$ com domínio $$\{0,1,2\}$$ tem $$g(0)=4$$, $$g(1)=4$$ e $$g(2)=6$$. Escreva seus três pares. Por que ela é função mesmo com duas saídas iguais? E se acrescentássemos, junto aos registros, $$g(1)=7$$?
5. **Dados ilustrativos.** A loja usa $$\hat y(x)=2x+10$$ com $$x\in\{0,1,2,3,4\}$$ em centenas de reais. Calcule $$\hat y(0)$$, $$\hat y(2)$$ e $$\hat y(3)$$. Com gasto de R$ 300 e $$y=14$$ pedidos observados, indique a entrada, o ponto previsto e o observado; explique os eixos. É permitido usar $$x=5$$ neste modelo?

{: .pratique }
> Confira cada resposta por dois caminhos: substituição na regra e leitura do par no desenho. Em qualquer resposta sobre pertencimento à função, verifique também se a entrada está no domínio.
