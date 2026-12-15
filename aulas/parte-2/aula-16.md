---
title: "Aula 16 — Assíntotas e comportamento distante"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 16
---

# Aula 16 — Assíntotas e comportamento distante
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-16.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na aula anterior, você observou o que ocorre quando a entrada se aproxima de um número. Agora também vai acompanhar a entrada quando ela se afasta sem parar. A direção escolhida muda a pergunta — e, às vezes, muda completamente a resposta. Desenhe os esboços no caderno, com eixos e pontos de referência.

## 1. Perto de um ponto ou cada vez mais longe?

Escrever $$x\to0^+$$ significa aproximar $$x$$ do número **zero pela direita**, usando valores positivos como $$0{,}1$$, $$0{,}01$$ e $$0{,}001$$. Em $$x\to0^-$$, chegamos ao mesmo número pela esquerda, usando valores negativos próximos de zero. Já $$x\to+\infty$$ significa avançar para a direita com entradas cada vez maiores, como $$10$$, $$100$$ e $$1000$$; $$x\to-\infty$$ significa avançar para a esquerda com entradas como $$-10$$, $$-100$$ e $$-1000$$. O símbolo $$\infty$$ indica um percurso sem fim: **não é um número para substituir na função**.

Para $$f(x)=1/x$$, o domínio é $$x\ne0$$. Veja como a mesma regra responde a quatro percursos:

| Percurso de $$x$$ | Entradas de exemplo | Saídas $$1/x$$ | Tendência da saída |
|---|---|---|---|
| $$x\to+\infty$$ | $$1;\ 10;\ 100$$ | $$1;\ 0{,}1;\ 0{,}01$$ | Aproxima-se de $$0$$ por cima |
| $$x\to-\infty$$ | $$-1;\ -10;\ -100$$ | $$-1;\ -0{,}1;\ -0{,}01$$ | Aproxima-se de $$0$$ por baixo |
| $$x\to0^+$$ | $$1;\ 0{,}1;\ 0{,}01$$ | $$1;\ 10;\ 100$$ | Cresce sem limite, para $$+\infty$$ |
| $$x\to0^-$$ | $$-1;\ -0{,}1;\ -0{,}01$$ | $$-1;\ -10;\ -100$$ | Desce sem limite, para $$-\infty$$ |

Uma tabela ajuda a enxergar o padrão. Para confirmar a tendência, pense também na regra: dividir $$1$$ por um número de módulo cada vez maior aproxima o resultado de zero; dividir por um número cada vez mais próximo de zero aumenta o módulo do resultado. O sinal da entrada determina se a saída é positiva ou negativa.

## 2. As duas retas chamadas assíntotas

Uma **assíntota horizontal** tem equação $$y=L$$. Ela existe se as saídas se aproximam do número real $$L$$ quando $$x\to+\infty$$ **ou** quando $$x\to-\infty$$. Basta um sentido distante; indique qual. Uma **assíntota vertical** tem equação $$x=c$$, com $$c$$ real. Ela existe se, ao aproximar a entrada de $$c$$ por **ao menos um lado disponível no domínio**, as saídas crescem para $$+\infty$$ ou descem para $$-\infty$$. Não é preciso que os dois lados tenham a mesma tendência.

{: .atencao }
> Na horizontal, procure uma **altura finita** quando a entrada vai para longe. Na vertical, procure uma **entrada fixa** da qual nos aproximamos e uma saída que cresce em módulo sem limite. Uma saída que cresce quando $$x\to-\infty$$ não cria, só por isso, uma assíntota vertical.

{: .exemplo }
> Para $$f(x)=1/x$$, com $$x\ne0$$, quando $$x\to+\infty$$ ou $$x\to-\infty$$, a saída se aproxima de $$0$$. Portanto, $$y=0$$ é assíntota horizontal nos **dois** sentidos. Quando $$x\to0^+$$, a saída vai para $$+\infty$$; quando $$x\to0^-$$, vai para $$-\infty$$. Logo, $$x=0$$ é assíntota vertical, vista por ambas as laterais. No esboço, marque $$(1,1)$$ e $$(-1,-1)$$: o ramo direito sobe junto ao eixo vertical e se aproxima do eixo horizontal à direita; o esquerdo desce junto ao eixo vertical e se aproxima do eixo horizontal à esquerda. Não marque ponto em $$x=0$$.

A expressão “vai para $$+\infty$$” descreve crescimento sem limite, não uma altura alcançada. Em $$x=0$$, as duas laterais de $$1/x$$ têm comportamentos diferentes e não há limite bilateral real. O fato de $$f(0)$$ não existir, sozinho, não bastaria para concluir isso: um buraco no gráfico pode ter uma altura de aproximação finita.

Uma assíntota horizontal **pode ser cruzada**. Considere $$r(x)=x/(x^{2}+1)$$, definida para todo número real. Como $$r(0)=0$$, o gráfico passa por $$(0,0)$$ e cruza a reta $$y=0$$: à esquerda as saídas são negativas, à direita são positivas. Quando $$x$$ se afasta muito em qualquer direção, $$x^{2}$$ cresce mais depressa que $$x$$ em módulo, e $$r(x)$$ se aproxima de $$0$$. Assim, $$y=0$$ é assíntota horizontal nos dois sentidos, apesar do cruzamento na origem. O nome descreve uma tendência distante, não uma barreira.

## 3. Exponencial e logaritmo: respeite o domínio

{: .exemplo }
> Seja $$g(x)=e^{-x}$$, com domínio real. Temos $$g(-2)=e^2$$, $$g(0)=1$$ e $$g(2)=1/e^2$$. Indo para a direita, o expoente $$-x$$ fica cada vez mais negativo e a saída positiva se aproxima de $$0$$: $$y=0$$ é assíntota horizontal **à direita**. Indo para a esquerda, $$-x$$ cresce sem limite e $$g(x)$$ também cresce sem limite: não há assíntota horizontal à esquerda. Não há assíntota vertical em $$x=0$$; perto dessa entrada, as saídas ficam próximas de $$1$$. Esboce uma curva decrescente passando por $$(0,1)$$, alta à esquerda e próxima do eixo horizontal à direita.

Para $$h(x)=\ln x$$, somente **$$x>0$$** é permitido. Sabemos que $$\ln1=0$$ e $$\ln e=1$$. Mais perto de zero pela direita, por exemplo em $$x=e^{-1}$$ e $$x=e^{-2}$$, as saídas são $$-1$$ e $$-2$$; elas descem sem limite quando $$x\to0^+$$. Por isso, $$x=0$$ é assíntota vertical **pelo lado direito**. Não há lateral esquerda de zero dentro do domínio, nem valor $$\ln0$$. Quando $$x\to+\infty$$, $$\ln x$$ cresce sem limite, ainda que lentamente; não existe assíntota horizontal à direita. Não faz sentido estudar $$x\to-\infty$$ nessa função, pois seu domínio não contém entradas negativas. Para o esboço, marque $$(1,0)$$ e $$(e,1)$$: a curva fica à direita do eixo vertical, cai junto a ele e sobe cada vez mais à direita.

{: .pratique }
> Antes de nomear uma assíntota, anote o domínio, desenhe uma seta para o percurso da entrada e diga o que acontece com a saída. Pergunte: “Ela se aproxima de uma altura real longe daqui ou cresce sem limite perto de uma entrada fixa?”

## Fixação — resolva no caderno

Reserve cerca de 35 minutos. Em cada item, registre o domínio e os lados disponíveis; dê a equação de cada assíntota e indique em qual direção ela aparece. Nos esboços, rotule os eixos e marque pelo menos um ponto conhecido. Calculadora comum é opcional.

1. Para $$f(x)=1/x$$, $$x\ne0$$, calcule $$f(-100)$$, $$f(-0{,}01)$$, $$f(0{,}01)$$ e $$f(100)$$. Descreva separadamente $$x\to-\infty$$, $$x\to0^-$$, $$x\to0^+$$ e $$x\to+\infty$$; indique as assíntotas e esboce os ramos.
2. Para $$q(x)=1+1/x$$, $$x\ne0$$, calcule $$q(-10)$$, $$q(-0{,}1)$$, $$q(0{,}1)$$ e $$q(10)$$. Qual é a tendência em cada sentido distante e em cada lateral de zero? Identifique as assíntotas e marque $$(1,q(1))$$ no esboço.
3. Para $$g(x)=e^{-x}$$, $$x\in\mathbb R$$, calcule $$g(-2)$$, $$g(0)$$ e $$g(2)$$. Em qual sentido há assíntota horizontal? O que ocorre no sentido oposto? Há assíntota vertical em zero? Justifique e esboce.
4. Para $$h(x)=\ln x$$, $$x>0$$, calcule $$h(e^{-2})$$, $$h(1)$$ e $$h(e^2)$$. Analise $$x\to0^+$$ e $$x\to+\infty$$; diga quais outros sentidos não estão disponíveis no domínio. Identifique as assíntotas que existirem e esboce.
5. Para $$r(x)=x/(x^{2}+1)$$, $$x\in\mathbb R$$, encontre $$r(-10)$$, $$r(0)$$ e $$r(10)$$. O que acontece nos dois sentidos distantes? O gráfico cruza sua assíntota horizontal? Explique por que sua resposta não contradiz a ideia de assíntota e faça um esboço.
