---
title: "Aula 23 — Produto, quociente e cadeia simples"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 23
---

# Aula 23 — Produto, quociente e cadeia simples
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-23.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Até aqui, você derivou expressões como $$x^2$$ e $$e^x$$. E quando duas partes da expressão variam juntas? Nesta aula, vamos escolher entre três regras, sempre olhando primeiro onde a função está definida. Derivar significa encontrar a inclinação da função em cada entrada permitida.

## 1. Produto: dois fatores variáveis

Se $$u$$ e $$v$$ são **deriváveis no ponto**, a derivada do produto é

$$
(uv)'=u'v+uv'.
$$

Derive o primeiro fator e conserve o segundo; depois conserve o primeiro e derive o segundo. **Some** as duas parcelas. Multiplicar apenas $$u'v'$$ esquece uma parte da variação.

{: .exemplo }
> Para $$P(x)=xe^x$$, tome $$u=x$$ e $$v=e^x$$. Em todo número real, $$u'=1$$ e $$v'=e^x$$. Assim, $$P'(x)=1\cdot e^x+x\cdot e^x=(1+x)e^x$$. Em $$x=1$$, a altura é $$P(1)=e$$, mas a inclinação é $$P'(1)=2e$$: são perguntas diferentes.

## 2. Quociente: atenção à subtração

Se $$u$$ e $$v$$ são **deriváveis no ponto** e $$v\ne0$$ nesse ponto, vale

$$
\left(\frac{u}{v}\right)'=\frac{u'v-uv'}{v^2}.
$$

No numerador, a ordem importa: **derivada de cima vezes baixo, menos cima vezes derivada de baixo**. Embaixo, fica o quadrado do denominador original. Nunca aplique a regra onde a divisão original não existe.

{: .exemplo }
> Para $$R(x)=x/(x+1)$$, o denominador é zero em $$x=-1$$; portanto, essa entrada está excluída. Com $$u=x$$, $$v=x+1$$ e $$u'=v'=1$$, obtemos $$R'(x)=[1\cdot(x+1)-x\cdot1]/(x+1)^2=1/(x+1)^2$$, para $$x\ne-1$$. Em zero, $$R(0)=0$$ e $$R'(0)=1$$. Não existe $$R'(-1)$$, pois nem $$R(-1)$$ existe.

## 3. Cadeia: uma função dentro de outra

Em $$(2x+1)^2$$, calculamos primeiro a **parte interna** $$f(x)=2x+1$$ e depois a **externa** $$g(t)=t^2$$. Se $$f$$ é derivável em $$x$$, $$f(x)$$ pertence ao domínio de $$g$$ e $$g$$ é derivável em $$f(x)$$, a regra da cadeia diz:

$$
(g\circ f)'(x)=g'(f(x))\cdot f'(x).
$$

Derive a externa na saída da interna e **multiplique pela derivada interna**. Não esqueça esse fator, mesmo quando a externa for exponencial ou logarítmica.

{: .exemplo }
> Para $$H(x)=(2x+1)^2$$, a interna $$f(x)=2x+1$$ tem $$f'(x)=2$$; a externa $$g(t)=t^2$$ tem $$g'(t)=2t$$. Logo, $$H'(x)=2(2x+1)\cdot2=4(2x+1)$$, para todo $$x$$ real. Em zero, $$H(0)=1$$ e $$H'(0)=4$$. A resposta $$2(2x+1)$$ estaria incompleta: faltaria multiplicar por $$2$$.

A mesma leitura serve para $$A(x)=e^{2x+1}$$: a externa $$e^t$$ tem derivada $$e^t$$, e a interna $$2x+1$$ tem derivada $$2$$. Portanto, $$A'(x)=2e^{2x+1}$$ em todo $$x$$ real. O $$2$$ não desaparece só porque a derivada de $$e^x$$ é $$e^x$$.

Para $$B(x)=\ln(2x+1)$$, precisamos **antes** exigir $$2x+1>0$$, isto é, $$x>-1/2$$. A externa $$\ln t$$ tem derivada $$1/t$$ somente para $$t>0$$. Pela cadeia, $$B'(x)=2/(2x+1)$$, **apenas para $$x>-1/2$$**. Em $$x=-1/2$$, o logaritmo receberia zero: nem $$B$$ nem sua derivada existem ali.

## 4. Como escolher e conferir a regra

Antes de fazer contas, pergunte: **qual é a última operação aplicada à entrada?** Em $$xe^x$$, multiplicamos duas expressões que dependem de $$x$$: produto. Em $$x/(x+1)$$, dividimos uma expressão por outra: quociente. Em $$(2x+1)^2$$, calculamos $$2x+1$$ e elevamos o resultado ao quadrado: cadeia. Uma constante que multiplica uma função, como em $$3e^x$$, não exige a regra do produto: o $$3$$ fica fixo.

Depois da escolha, revise dois pontos. Primeiro, verifique se a **função original** aceita a entrada: no quociente, o denominador não pode ser zero; no logaritmo, a entrada deve ser positiva. Segundo, confira se a derivada reflete todas as partes que variam: duas parcelas no produto, subtração e denominador ao quadrado no quociente, derivada interna multiplicando a derivada externa na cadeia. Esse pequeno roteiro ajuda a localizar um erro antes de substituir um valor numérico.

{: .atencao }
> Identifique a forma antes de começar: $$xe^x$$ é produto; $$x/(x+1)$$ é quociente; $$(2x+1)^2$$, $$e^{2x+1}$$ e $$\ln(2x+1)$$ são composições. Confira o domínio antes de substituir um valor na derivada.

## Fixação — resolva no caderno

Reserve cerca de 25 minutos. Em cada item, identifique a regra e indique onde a derivada é válida. Mostre as etapas; não basta escrever a resposta final.

1. Para $$p(x)=xe^x$$, identifique os fatores, calcule $$p'(x)$$ e compare $$p(0)$$ com $$p'(0)$$. Por que derivar cada fator e multiplicar não resolve?
2. Para $$r(x)=x/(x+1)$$, determine o domínio, calcule $$r'(x)$$ e explique se faz sentido calcular $$r'(-1)$$.
3. Para $$h(x)=(3x+1)^2$$, identifique a interna e a externa, calcule $$h'(x)$$ pela cadeia e encontre $$h'(0)$$.
4. Para $$a(x)=e^{2x+1}$$, identifique as duas etapas, calcule $$a'(x)$$ e diga qual fator surge da derivada interna.
5. Para $$b(x)=\ln(2x+1)$$, determine o domínio antes de derivar; depois calcule $$b'(x)$$ e explique por que $$b'(-1/2)$$ não existe.

{: .pratique }
> Antes de encerrar, releia suas contas procurando o sinal de menos no quociente, o quadrado do denominador e o fator da derivada interna nas composições.
