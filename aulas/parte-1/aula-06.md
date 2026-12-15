---
title: "Aula 06 — Logaritmos: domínio e escala"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 6
---

# Aula 06 — Logaritmos: domínio e escala
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-06.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na aula anterior, conhecíamos o expoente e encontrávamos a saída: $$2^3=8$$. Agora faremos a pergunta ao contrário: **qual expoente produz 8 na base 2?** A resposta é 3. Escrevemos $$\log_2 8=3$$ e lemos “logaritmo de oito na base dois é três”. O resultado de um logaritmo é um **expoente**, não uma multiplicação.

## 1. Ler uma potência de volta

Para uma base $$a>0$$, $$a\ne1$$, e uma entrada $$x>0$$, vale a equivalência:

$$
\log_a x=y \quad ↔ \quad a^y=x
$$

Aqui, $$a$$ é a **base**, $$x$$ é a **entrada** e $$y$$ é a resposta. A seta de duas pontas significa que podemos ler a mesma igualdade nos dois sentidos. Por exemplo, $$10^2=100$$ se lê de volta como $$\log_{10}100=2$$. Para conferir, eleve a base ao expoente encontrado.

{: .exemplo }
> Encontre $$\log_2(1/4)$$ e $$\log_{10}1000$$. Como $$2^{-2}=1/4$$, o primeiro resultado é $$-2$$. Como $$10^3=1000$$, o segundo é $$3$$. Confira cada resposta pelas potências escritas: ambas as entradas, $$1/4$$ e $$1000$$, são positivas.

## 2. Por que a entrada precisa ser positiva?

Para uma base positiva diferente de 1, a função real $$a^t$$ aceita qualquer expoente real $$t$$ e produz somente **saídas positivas**. Ao inverter a pergunta, o logaritmo só pode receber $$x>0$$. Assim, $$\log_2 0$$ não existe como número real: nenhuma potência de 2 vale zero. O mesmo vale para $$\log_2(-4)$$, pois uma potência de base positiva não fica negativa.

Essa restrição é para a **entrada**, não para o resultado: $$\log_2(1/2)=-1$$ existe, pois $$2^{-1}=1/2$$. Além disso, para toda base permitida, $$\log_a1=0$$, pois $$a^0=1$$, e $$\log_a a=1$$, pois $$a^1=a$$. A base 1 não serve: $$1^t=1$$ para qualquer $$t$$, então não seria possível recuperar um expoente único. Bases zero e negativas também não fazem parte desta família de funções exponenciais reais.

{: .atencao }
> “Logaritmo negativo” pode significar uma **resposta negativa**, como $$\log_2(1/2)=-1$$. Isso não autoriza uma **entrada negativa**: $$\log_2(-1)$$ não está definido nos reais.

## 3. Tabela, gráfico e escala

Veja a função real $$f(t)=2^t$$, com $$t$$ real. Cada potência dá um par para a função inversa $$g(x)=\log_2 x$$, com $$x>0$$:

| Expoente $$t$$ | $$-2$$ | $$-1$$ | $$0$$ | $$1$$ | $$2$$ |
|---|---|---|---|---|---|
| Saída $$x=2^t$$ | $$1/4$$ | $$1/2$$ | $$1$$ | $$2$$ | $$4$$ |
| Resposta $$\log_2 x$$ | $$-2$$ | $$-1$$ | $$0$$ | $$1$$ | $$2$$ |

No gráfico do logaritmo, marque a **entrada $$x$$ no eixo horizontal** e a **resposta $$y=\log_2 x$$ no vertical**. Os pontos são $$(1/4,-2)$$, $$(1/2,-1)$$, $$(1,0)$$, $$(2,1)$$ e $$(4,2)$$. O ponto $$(0,0)$$ não pertence ao gráfico: a entrada zero é proibida. Na função exponencial real, $$(t,2^t)$$ é um ponto; ao trocar as coordenadas, $$(2^t,t)$$ é um ponto do logaritmo. É nesse sentido que o logaritmo é a **função inversa** da exponencial real.

As entradas da tabela **dobram** de uma coluna à seguinte, enquanto as respostas aumentam **uma unidade**. Numa reta numérica usual, as distâncias de $$1/2$$ a $$1$$, de $$1$$ a $$2$$ e de $$2$$ a $$4$$ não são iguais. Numa **escala logarítmica**, podemos espaçar igualmente marcas cujos valores se multiplicam pelo mesmo fator, como $$1/2$$, $$1$$, $$2$$ e $$4$$. Não confunda as marcas dessa escala com distâncias iguais na escala usual. Como $$2^t$$ cresce, $$\log_2 x$$ também cresce quando $$x>0$$ aumenta.

{: .exemplo }
> Compare $$p(x)=\log_{1/2}x$$ e $$q(x)=\log_2 x$$ para $$x=1/2$$, $$1$$ e $$2$$. Na base $$1/2$$, as potências $$(1/2)^1=1/2$$, $$(1/2)^0=1$$ e $$(1/2)^{-1}=2$$ dão $$p(x)=1,0,-1$$: a curva **desce** da esquerda para a direita. Na base 2, $$2^{-1}=1/2$$, $$2^0=1$$ e $$2^1=2$$ dão $$q(x)=-1,0,1$$: a curva **sobe**. Ambas passam por $$(1,0)$$ e só aceitam $$x>0$$.

## 4. Função real, rodadas e o nome $$\ln$$

O modelo ilustrativo de cópias $$C(n)=2^n$$ da aula anterior permite somente $$n$$ em $$\{0,1,2,3\}$$. Suas saídas são $$1,2,4,8$$. Há uma rodada que dá 8 cópias: $$n=3$$. **Não há rodada permitida que dê 3 cópias.** Em contraste, a função matemática $$f(t)=2^t$$, com $$t$$ real, tem um expoente entre 1 e 2 que produz 3; chamamos esse número de $$\log_2 3$$. O logaritmo existe na função real, mas não cria uma rodada fracionária no modelo discreto.

Uma base especial é $$e$$, aproximadamente 2,718 e maior que 1. O **logaritmo natural** é $$\ln x=\log_e x$$; sua entrada também deve satisfazer $$x>0$$. Como $$e^0=1$$ e $$e^1=e$$, temos $$\ln1=0$$ e $$\ln e=1$$. Não confunda $$\ln x$$ com $$\log_{10}x$$: as bases são diferentes.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Para cada resultado numérico, escreva uma potência que o confira. Calculadora comum é opcional; identifique os eixos ao desenhar.

1. Complete $$\log_2 16$$, $$\log_2(1/8)$$, $$\log_{10}1000$$ e $$\log_{10}(1/10)$$. Quais respostas são negativas? Por quê?
2. Para $$g(x)=\log_2 x$$, classifique $$0$$, $$-4$$, $$1/4$$, $$1$$ e $$4$$ como entradas permitidas ou não. Calcule $$g(x)$$ nas permitidas. Uma resposta negativa impede o cálculo?
3. Para $$f(t)=2^t$$ com $$t$$ real, faça uma tabela com $$t=-1,0,1,2,3$$, $$x=f(t)$$ e $$\log_2 x$$. Marque os pares $$(x,\log_2 x)$$ em eixos de escala **usual**. O que acontece à resposta quando $$x$$ dobra? As distâncias horizontais entre os pontos são iguais?
4. Para $$x=1/2$$, $$1$$ e $$2$$, compare $$\log_{1/2}x$$ e $$\log_2 x$$ por meio das potências correspondentes. Qual curva cresce e qual decresce da esquerda para a direita?
5. No modelo de rodadas $$C(n)=2^n$$, somente com $$n$$ em $$\{0,1,2,3\}$$, é possível ter $$C(n)=4$$, $$C(n)=3$$ ou $$C(n)=0$$? Compare a resposta para 3 com a pergunta sobre $$2^t=3$$ para $$t$$ real. Complete $$\ln1$$ e $$\ln e$$ e indique a base e o domínio de $$\ln$$.

{: .pratique }
> Antes de concluir, verifique em cada item se a entrada do logaritmo é positiva e se o expoente encontrado devolve a saída pedida.
