---
title: "Aula 14 — Quando um limite existe"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 14
---

# Aula 14 — Quando um limite existe
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-14.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Um limite descreve a altura à qual as saídas se aproximam quando usamos entradas **permitidas** cada vez mais próximas de um alvo. Nesta aula, vamos decidir quando existe uma única altura de chegada pelos dois lados. Faça os esboços no caderno: papel e lápis bastam.

## 1. Depois da prova: um roteiro de conferência

Ao revisar sua Prova 1, confira cada questão com três perguntas: **qual é o domínio?**, **de que alturas as saídas se aproximam à esquerda e à direita?** e **a função tem valor no alvo?** Essas perguntas servem para rever o raciocínio; não pressupõem um erro específico nem substituem a devolutiva individual da avaliação.

Por exemplo, se uma regra vale apenas para as entradas $$\{0,1,2,3,4\}$$, seu gráfico contém apenas os pontos correspondentes: não podemos ligar esses pontos como se todas as entradas intermediárias fossem permitidas. Em uma questão de limite, um ponto cheio no alvo mostra o valor da função **no ponto**, mas não revela sozinho as alturas de chegada **perto do ponto**. Consulte a correção da prova pelo canal da disciplina para conferir suas respostas individuais.

## 2. Primeiro o domínio; depois as duas laterais

Escrevemos $$\lim_{x\to c^-}f(x)$$ para a altura de chegada por entradas **menores** que $$c$$ e $$\lim_{x\to c^+}f(x)$$ por entradas **maiores** que $$c$$. O sinal $$-$$ ou $$+$$ indica o lado de onde vem a **entrada $$x$$**; não informa se a saída é negativa ou positiva. Em ambos os casos, usamos entradas do domínio diferentes de $$c$$ que possam chegar arbitrariamente perto de $$c$$.

Nesta aula, dizer que o **limite bilateral existe** significa obter uma única altura **real e finita**. Se há entradas permitidas arbitrariamente próximas de $$c$$ dos dois lados, o critério é:

$$
\lim_{x\to c}f(x)=L\quad\Longleftrightarrow\quad\lim_{x\to c^-}f(x)=L\ \text{e}\ \lim_{x\to c^+}f(x)=L.
$$

Em palavras: **verifique se os dois lados estão disponíveis, encontre cada altura de chegada e compare-as**. Se uma lateral não chega a um número real finito, ou se as alturas são diferentes, não há limite bilateral real. O valor $$f(c)$$ é uma pergunta separada: ele pode ser igual ao limite, diferente dele ou nem estar definido. Uma tabela de valores próximos sugere uma resposta, mas a regra em cada lado é o que sustenta a conclusão para entradas cada vez mais próximas.

{: .atencao }
> Para $$D=\{0,1,2,3,4\}$$, não existem entradas de $$D$$ diferentes de $$1$$ arbitrariamente próximas de $$1$$: os pontos são isolados. Já em $$D=[0,4]$$, há entradas dos dois lados de $$1$$. Em $$0$$, borda desse intervalo, só se chega por entradas à direita. Não aplique em uma borda o critério bilateral de dois lados; a ausência de um lado não é um salto entre alturas diferentes.

## 3. Buraco e ponto deslocado

Considere $$p(x)=(x^2-1)/(x-1)$$, com domínio $$\mathbb{R}\setminus\{1\}$$. Como $$x^2-1=(x-1)(x+1)$$, nas entradas **permitidas**, isto é, $$x\ne1$$, temos $$p(x)=x+1$$. Ao se aproximar de $$1$$ pela esquerda ou pela direita, $$x+1$$ chega a $$2$$. O cancelamento simplifica a regra nas entradas vizinhas, mas **não** coloca $$1$$ de volta no domínio da fração. O esboço é a reta $$y=x+1$$ com um círculo vazio em $$(1,2)$$: a altura de chegada existe, embora $$p(1)$$ não exista.

Agora imagine uma nova função $$h(x)=x+1$$ para $$x\ne1$$ e $$h(1)=7$$. Seu domínio é $$\mathbb{R}$$. Perto de $$1$$, as saídas continuam as mesmas de antes; no desenho, fica um círculo vazio em $$(1,2)$$ para o traço vizinho e um ponto cheio em $$(1,7)$$ para o valor definido no alvo. Portanto o limite em $$1$$ é $$2$$ e $$h(1)=7$$. Alterar somente o ponto do alvo não muda as alturas de chegada.

{: .exemplo }
> Seja $$g(x)=x+3$$ para $$x\ne2$$, com $$g(2)=-4$$ e domínio real. Dos dois lados de $$2$$ há entradas permitidas; para todas as entradas vizinhas, vale $$x+3$$. À esquerda e à direita, essa saída se aproxima de $$5$$. Logo $$\lim_{x\to2^-}g(x)=5$$, $$\lim_{x\to2^+}g(x)=5$$ e $$\lim_{x\to2}g(x)=5$$, enquanto $$g(2)=-4$$. Desenhe o traço de $$y=x+3$$ com círculo vazio em $$(2,5)$$ e ponto cheio em $$(2,-4)$$.

## 4. Salto ou encontro? Compare as alturas

Na regra $$s(x)=0$$ se $$x<0$$ e $$s(x)=1$$ se $$x\geq0$$, o domínio é real. Há entradas dos dois lados de $$0$$, mas as saídas chegam a alturas diferentes: $$0$$ pela esquerda e $$1$$ pela direita. Por isso **não existe limite bilateral real em zero**. O valor $$s(0)=1$$ não altera essa decisão. Para esboçar, faça um trecho horizontal de altura $$0$$ à esquerda, com círculo vazio em $$(0,0)$$, e outro de altura $$1$$ à direita, com ponto cheio em $$(0,1)$$.

A **ReLU**, uma regra usada em modelos de IA, recebe qualquer número real $$z$$: $$R(z)=0$$ quando $$z\leq0$$ e $$R(z)=z$$ quando $$z>0$$. À esquerda de zero, a saída é sempre $$0$$; à direita, a saída $$z$$ se aproxima de $$0$$ quando as entradas positivas diminuem. As duas laterais valem $$0$$, logo $$\lim_{z\to0}R(z)=0$$. Também $$R(0)=0$$, mas esse valor não foi necessário para decidir o limite. No desenho, a horizontal à esquerda e a diagonal $$y=z$$ à direita encontram-se em $$(0,0)$$, ponto cheio. **Mudar de fórmula não significa necessariamente dar um salto.**

{: .exemplo }
> Seja $$t(x)=4+x$$ se $$x<0$$ e $$t(x)=4-2x$$ se $$x\geq0$$, com domínio real. Há entradas arbitrariamente próximas dos dois lados de $$0$$. Pela esquerda, $$4+x$$ se aproxima de $$4$$; pela direita, $$4-2x$$ também se aproxima de $$4$$. Assim, $$\lim_{x\to0^-}t(x)=\lim_{x\to0^+}t(x)=4$$ e $$\lim_{x\to0}t(x)=4$$. A segunda regra inclui zero, então $$t(0)=4$$. As fórmulas são diferentes, mas as alturas de chegada coincidem.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Em cada item, identifique primeiro o domínio e os lados disponíveis; depois encontre as laterais, decida sobre o limite bilateral **real e finito** e, quando fizer sentido, compare com o valor no alvo. Nos esboços, nomeie os eixos e use círculo vazio para ponto excluído e ponto cheio para ponto incluído. Não é necessário usar código.

1. A regra $$a(x)=3x-2$$ é usada em dois domínios: $$D_1=\{-1,0,1\}$$ e $$D_2=[-1,1]$$. Para cada domínio, há entradas permitidas arbitrariamente próximas de $$0$$ dos dois lados? Onde o critério bilateral pode ser usado? Nesse caso, ache as duas laterais e compare com $$a(0)$$. Esboce cada gráfico perto de zero.
2. Seja $$b(x)=(x^2-9)/(x-3)$$, com domínio $$\mathbb{R}\setminus\{3\}$$. Simplifique apenas para entradas permitidas, ache as duas laterais e o limite em $$3$$ e diga se $$b(3)$$ existe. Marque no esboço o par excluído.
3. Considere $$d(x)=5$$ se $$x<1$$ e $$d(x)=-2$$ se $$x\geq1$$, para $$x\in\mathbb{R}$$. Ache as duas alturas de chegada em $$1$$, decida se existe limite bilateral real e indique $$d(1)$$. Desenhe os dois trechos com as marcas corretas.
4. Defina $$e(x)=1+x$$ para $$x\ne0$$ e $$e(0)=6$$, com domínio real. Determine as laterais e o limite em zero, compare com $$e(0)$$ e descreva onde colocar círculo vazio e ponto cheio no esboço.
5. Esboce a ReLU $$R(z)=0$$ se $$z\leq0$$ e $$R(z)=z$$ se $$z>0$$. Compare as laterais em zero com $$R(0)$$. Depois tome $$m(x)=x+4$$ no domínio $$[0,2]$$: que lado de $$0$$ admite entradas permitidas distintas de $$0$$ arbitrariamente próximas? Explique por que a borda não é um salto.
