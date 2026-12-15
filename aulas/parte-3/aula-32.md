---
title: "Aula 32 — Interpretar o gradiente num gráfico"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 32
---

# Aula 32 — Interpretar o gradiente num gráfico
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-32.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na Aula 29, os níveis mostravam posições de mesma altura. Agora vamos colocar **setas sobre esse mapa** para indicar o sentido de maior aumento perto de cada posição. Você vai calcular o gradiente, desenhar as setas e conferir suas previsões com passos pequenos. Papel quadriculado e lápis bastam; calculadora e ferramenta gráfica são opcionais.

## 1. O mapa de níveis e as setas

Considere a regra ilustrativa $$f(x,y)=x^2+y^2$$, definida para todos os pares reais. O par $$(x,y)$$ é uma **posição no plano das entradas**; $$f(x,y)$$ é a **altura**. Aqui $$y$$ é outra entrada, não uma quantidade de pedidos observados. O nível 1 é a circunferência $$x^2+y^2=1$$, de raio 1; o nível 4 tem raio 2. O nível 0 contém somente $$(0,0)$$. A altura está escrita no rótulo do contorno: estar mais acima *no papel* não significa ter maior altura.

Ao variar apenas $$x$$, mantendo $$y$$ fixo, a derivada parcial é $$f_x(x,y)=2x$$. Ao variar apenas $$y$$, obtemos $$f_y(x,y)=2y$$. Reunimos as duas parciais em um vetor chamado **gradiente**:

$$
\nabla f(x,y)=(f_x(x,y),f_y(x,y))=(2x,2y).
$$

Para desenhar uma seta, marque primeiro a posição $$(x,y)$$: **a base da seta fica nesse ponto**. O vetor $$(2x,2y)$$ determina seu sentido, não a altura. Pode-se desenhar uma seta curta em vez de percorrer duas unidades completas.

| Base da seta | Altura | Gradiente | Sentido da seta |
|---|---|---|---|
| $$(1,0)$$ | $$1$$ | $$(2,0)$$ | direita |
| $$(0,1)$$ | $$1$$ | $$(0,2)$$ | cima |
| $$(-1,0)$$ | $$1$$ | $$(-2,0)$$ | esquerda |
| $$(0,0)$$ | $$0$$ | $$(0,0)$$ | sem sentido indicado |

{: .exemplo }
> Em $$(-1,0)$$, substituímos na regra: $$f(-1,0)=(-1)^2+0^2=1$$. As parciais valem $$2(-1)=-2$$ e $$2(0)=0$$; portanto, $$\nabla f(-1,0)=(-2,0)$$. A seta começa em $$(-1,0)$$ e aponta para a **esquerda**, afastando-se da origem. O número 1 é a altura; o par $$(-2,0)$$ é o gradiente.

## 2. Atravessar o contorno ou segui-lo?

No lado direito do nível 1, em $$(1,0)$$, a circunferência passa localmente na direção vertical. O gradiente $$(2,0)$$ é horizontal e aponta para fora, na direção dos níveis maiores. No alto, em $$(0,1)$$, o contorno passa localmente na horizontal e a seta $$(0,2)$$ aponta para cima, também para fora. À esquerda, em $$(-1,0)$$, a seta $$(-2,0)$$ aponta para fora à esquerda. Em cada caso, a seta cruza o contorno em **ângulo reto**; seu sentido oposto indica **descida local**, em direção à origem.

Essa é uma regra geométrica para uma função **diferenciável**, em um ponto de uma **curva de nível suave** onde o gradiente é **não nulo**: ali o gradiente é perpendicular à direção da curva. Ele aponta para o maior aumento *local* entre deslocamentos curtos de mesmo comprimento. O sentido oposto aponta para diminuição local. Isso não promete que qualquer passo longo diminua a altura.

Nos pares com números decimais abaixo, usamos **ponto e vírgula para separar as coordenadas**: $$(1{,}1;0)$$ quer dizer $$x=1{,}1$$ e $$y=0$$.

{: .exemplo }
> Partindo de $$(1,0)$$, cuja altura é 1, um passo de $$0{,}1$$ para a direita acompanha a seta: $$f(1{,}1;0)=(1{,}1)^2=1{,}21$$, que é maior que 1. Um passo de $$0{,}1$$ para a esquerda vai no sentido oposto: $$f(0{,}9;0)=(0{,}9)^2=0{,}81$$, que é menor que 1. Já um passo vertical até $$(1;0{,}1)$$ dá $$f(1;0{,}1)=1+0{,}01=1{,}01$$: a reta vertical é tangente ao círculo na partida, mas **não é o arco** do nível 1.

{: .atencao }
> Na origem, $$\nabla f(0,0)=(0,0)$$: a seta zero não indica um sentido único de subida. O nível 0 é um **ponto isolado**, não uma curva suave à qual traçar uma perpendicular. Mesmo assim, sabemos que a origem é o mínimo global *desta função*: $$x^2\geq0$$ e $$y^2\geq0$$ para todos os pares, logo $$f(x,y)=x^2+y^2\geq0=f(0,0)$$. Gradiente zero sozinho não prova mínimo para toda função.

## 3. Experimento no papel — prever, desenhar, conferir

Em papel quadriculado, trace eixos $$x$$ e $$y$$ de $$-2$$ a $$2$$. Marque o nível 0 na origem e desenhe os níveis 1 e 4 como circunferências de raios 1 e 2. Marque $$(1,0)$$, $$(0,1)$$ e $$(-1,0)$$. **Antes de calcular**, preveja para cada ponto o sentido da seta de subida e o sentido oposto. Depois use $$\nabla f=(2x,2y)$$ e desenhe setas curtas **com base nos pontos**. Verifique se as três setas cruzam o nível 1 em ângulo reto. Na origem, escreva o gradiente, mas não invente uma seta não nula.

Para testar cada previsão, compare a altura inicial 1 com o valor em dois pontos vizinhos, separados da base por passos de comprimento $$0{,}1$$ no eixo correspondente:

| Base | Teste em um sentido | Teste no sentido oposto |
|---|---|---|
| $$(1,0)$$ | $$(1{,}1;0)$$ | $$(0{,}9;0)$$ |
| $$(0,1)$$ | $$(0;1{,}1)$$ | $$(0;0{,}9)$$ |
| $$(-1,0)$$ | $$(-1{,}1;0)$$ | $$(-0{,}9;0)$$ |

**Faça uma tabela no caderno** com as colunas: base, sentido previsto (sobe ou desce), par testado, valor calculado, observação (subiu ou desceu?) e correção da previsão. Preencha uma linha para cada um dos seis testes. Escreva a previsão **antes** de substituir na fórmula; se ela coincidir com o cálculo, anote “nenhuma correção”. Acrescente um teste de $$(0,0)$$ até $$(0{,}1;0)$$: calcule a nova altura e explique por que a seta zero não escolhe esse sentido.

Se quiser, **depois** das previsões e contas use uma ferramenta gráfica de contornos para comparar seu mapa com $$x^2+y^2=1$$ e $$x^2+y^2=4$$. Nenhum aplicativo ou código é necessário: a tabela e o desenho em papel completam o experimento.

## Fixação — resolva no caderno

Use $$f(x,y)=x^2+y^2$$ em todos os itens. Mostre as contas e justifique as respostas; consulte seu mapa se precisar.

1. Desenhe os níveis 0, 1 e 4 no plano $$(x,y)$$. Indique centro e raios dos contornos circulares. Qual é a posição e qual é a altura em $$(0,1)$$?
2. Calcule $$f_x$$, $$f_y$$ e $$\nabla f$$. Encontre os gradientes em $$(1,0)$$, $$(0,1)$$, $$(-1,0)$$ e $$(0,0)$$; coloque as bases das setas no mapa e descreva seus sentidos.
3. Nos três pontos do nível 1 do item anterior, indique a direção local do contorno, a seta de subida e seu sentido oposto. Quando se pode dizer que o gradiente é perpendicular ao nível? Por que essa leitura não se aplica à origem?
4. Antes das contas, preveja “sobe” ou “desce” para $$(1,0)\to(1{,}1;0)$$, $$(0,1)\to(0;0{,}9)$$ e $$(-1,0)\to(-1{,}1;0)$$. Calcule as alturas finais, compare com as iniciais e anote uma correção ou “nenhuma correção”. O passo $$(1,0)\to(1;0{,}1)$$ permanece exatamente no nível 1? Confira.
5. Calcule $$f(0,0)$$, $$\nabla f(0,0)$$ e $$f(0{,}1;0)$$. Explique separadamente por que não há seta não nula perpendicular ao nível 0 na origem e por que ela é mínimo global **desta** função. Um gradiente zero bastaria para concluir mínimo em qualquer função?
