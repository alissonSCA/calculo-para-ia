---
title: "Aula 29 — Superfícies e curvas de nível"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 29
---

# Aula 29 — Superfícies e curvas de nível
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-29.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na aula anterior, a entrada passou a ser um **par**. Agora vamos representar o que acontece quando cada par produz uma altura. Você vai calcular alturas, desenhar um mapa de alturas iguais e reconhecer como esse mapa muda quando o centro da regra se desloca. Papel quadriculado e lápis bastam; não é preciso programar.

## 1. Do par no plano à altura no espaço

Considere $$f(x,y)=x^2+y^2$$, com domínio $$\mathbb{R}^2$$: qualquer par de números reais $$(x,y)$$ é uma entrada permitida. Coloque esse par em um **plano horizontal** (como uma folha sobre a mesa). Depois, erga uma altura vertical $$z=f(x,y)$$ acima dele. O ponto da superfície tem três coordenadas: $$(x,y,z)=(x,y,f(x,y))$$. O $$z$$ é a **saída**, e não uma terceira entrada.

{: .exemplo }
> Para a posição $$(1,1)$$, substituímos as duas entradas: $$f(1,1)=1^2+1^2=2$$. No plano horizontal marcamos $$(1,1)$$; na superfície, o ponto é $$(1,1,2)$$, duas unidades de altura acima dessa posição. Já $$f(1,0)=1$$: mudar a posição pode mudar a altura.

| Posição horizontal $$(x,y)$$ | Conta | Altura $$z$$ |
|---|---|---|
| $$(0,0)$$ | $$0^2+0^2$$ | $$0$$ |
| $$(1,0)$$ | $$1^2+0^2$$ | $$1$$ |
| $$(0,1)$$ | $$0^2+1^2$$ | $$1$$ |
| $$(-1,0)$$ | $$(-1)^2+0^2$$ | $$1$$ |
| $$(1,1)$$ | $$1^2+1^2$$ | $$2$$ |
| $$(2,0)$$ | $$2^2+0^2$$ | $$4$$ |

As posições $$(1,0)$$ e $$(0,1)$$ são diferentes, mas ambas têm altura 1. Como quadrados nunca são negativos, a superfície começa na altura 0, sobre a origem, e sobe quando nos afastamos dela. Não precisamos de um desenho em perspectiva para verificar uma altura: basta fazer a conta.

## 2. Fixar a altura: curvas de nível

Em vez de olhar a superfície de lado, olhe o **mapa no plano horizontal**. Escolha uma altura $$k$$ e marque *todas* as posições que a produzem. Esse conjunto é o **nível $$k$$**. Para nossa função, a condição é $$x^2+y^2=k$$. O $$k$$ é uma altura fixada, não mais uma coordenada do mapa.

{: .exemplo }
> Para $$k=4$$, resolvemos $$x^2+y^2=4$$. Os pontos $$(2,0)$$, $$(-2,0)$$, $$(0,2)$$ e $$(0,-2)$$ satisfazem a igualdade. Eles ficam a distância 2 da origem; **todos** os pontos a essa distância formam uma circunferência de centro $$(0,0)$$ e raio 2. Esses quatro pontos são apenas marcas de apoio, não o contorno inteiro.

| Altura fixada | O que se vê no mapa horizontal |
|---|---|
| $$k>0$$ | Circunferência de centro $$(0,0)$$ e raio $$\sqrt{k}$$ |
| $$k=0$$ | Somente o ponto $$(0,0)$$ |
| $$k<0$$ | Nenhum ponto: nível vazio |

A distância de $$(x,y)$$ à origem é $$\sqrt{x^2+y^2}$$. Por isso, se $$x^2+y^2=k>0$$, o raio é $$\sqrt{k}$$: por exemplo, $$k=1$$ tem raio 1 e $$k=2$$ tem raio $$\sqrt{2}$$. Para $$k=0$$, os dois quadrados devem ser zero. Para $$k<0$$, nenhuma soma de quadrados reais pode dar essa altura. **Ter todos os pares reais como entradas não significa ter alturas negativas como saídas.** A circunferência fica no mapa *plano* das posições; ela representa uma altura comum da superfície, não uma linha vertical.

{: .atencao }
> Uma curva de nível reúne posições de mesma saída. Não confunda a coordenada $$y$$ da posição com a altura $$z$$, nem o “mais acima” na folha com uma altura maior na superfície.

## 3. Prática guiada — prever, calcular, observar

Em uma folha quadriculada, trace eixos $$x$$ e $$y$$ de $$-2$$ a $$2$$, com um quadrinho por unidade. **Antes de calcular**, preveja, entre os níveis 0, 1, 2 e 4, a altura de cada par: $$(0,0)$$, $$(1,0)$$, $$(0,1)$$, $$(-1,0)$$, $$(1,1)$$, $$(-1,-1)$$, $$(2,0)$$ e $$(0,-2)$$. Copie os pares em uma tabela com quatro colunas: **posição**, **nível previsto**, **valor calculado** e **observação no mapa**. Não apague previsões que não coincidirem com a conta: anote a correção.

Agora substitua cada par em $$x^2+y^2$$ e marque as posições no mapa. Acrescente $$(0,-1)$$, $$(1,-1)$$, $$(-1,1)$$, $$(-2,0)$$ e $$(0,2)$$, conferindo suas alturas. Circule a origem para o nível 0; contorne suavemente os pontos de altura 1 e, separadamente, os de altura 2. No nível 4, as quatro marcas sobre os eixos indicam a circunferência de raio 2; seu contorno também passa por posições de coordenadas não inteiras. Não ligue pontos de alturas diferentes como se fossem uma única curva.

**Registre uma observação verificável:** escolha dois pontos de mesma altura, mostre as contas e compare suas distâncias à origem. Se todas as previsões baterem com as contas, escreva “nenhuma correção”. Uma ferramenta gráfica que mostre $$z=x^2+y^2$$ ou os contornos $$x^2+y^2=k$$ pode ser usada **depois** dessa etapa para comparar o resultado; é opcional, e não precisa de comandos nem de código. A tabela e o mapa em papel completam a atividade.

## 4. Um centro deslocado

Considere agora $$q(w,b)=(w-1)^2+(b-2)^2$$, também definida para todos os pares reais $$(w,b)$$. Aqui $$w$$ e $$b$$ são as duas coordenadas da posição horizontal e $$q(w,b)$$ é a altura. Em $$(1,2)$$, os dois quadrados valem zero: é a posição de menor altura. Fixar a altura $$k$$ dá $$(w-1)^2+(b-2)^2=k$$, o mesmo tipo de mapa, mas com **centro $$(1,2)$$**. Para $$k>0$$, há circunferências de raio $$\sqrt{k}$$ em torno desse centro; para $$k=0$$, só o centro; para $$k<0$$, nenhum ponto.

Por exemplo, $$q(2,2)=(2-1)^2+(2-2)^2=1$$ e $$q(1,3)=(1-1)^2+(3-2)^2=1$$: as duas posições pertencem ao nível 1, embora não coincidam. O $$b$$ é uma entrada da regra, não uma contagem de pedidos observados. Se o domínio fosse restrito a um retângulo, o mapa incluiria apenas as posições permitidas nele, mesmo que a expressão pudesse ser calculada fora.

## Fixação — resolva no caderno

Mostre as substituições e justifique as respostas. Use seu mapa da prática quando for útil; não é necessário aplicativo.

1. Para $$f(x,y)=x^2+y^2$$, calcule as alturas em $$(0,0)$$, $$(-1,0)$$, $$(1,1)$$ e $$(0,-2)$$. No caso de $$(1,1)$$, escreva separadamente as duas entradas, a saída e o ponto correspondente da superfície.
2. Descreva os níveis $$k=0$$, $$k=1$$ e $$k=-1$$ no plano $$(x,y)$$. Marque quatro pontos do nível 1, identifique centro e raio e explique por que o nível negativo é vazio.
3. Teste por substituição se $$(1,1)$$, $$(2,0)$$ e $$(-1,-1)$$ estão no nível $$k=2$$. Dois pontos do mesmo nível precisam ocupar a mesma posição? Justifique com seus cálculos.
4. Antes da conta, preveja o nível de $$(0,2)$$ e de $$(0,-1)$$ entre 0, 1, 2 e 4. Registre previsão, conta e uma observação ao localizá-los no mapa. Corrija as previsões que divergirem; se não houver divergência, escreva “nenhuma correção”.
5. Para $$q(w,b)=(w-1)^2+(b-2)^2$$, calcule $$q(1,2)$$, $$q(2,2)$$ e $$q(1,3)$$. Qual é o centro e qual é o raio do nível 1? O $$b$$ representa pedidos observados nesta regra? Explique.

{: .pratique }
> Antes de encerrar, diga em voz alta: “o par indica onde estou no plano; o valor da função indica a altura”. Na próxima aula, estudaremos o que acontece ao variar uma entrada por vez.
