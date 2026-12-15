---
title: "Aula 26 — Problemas de taxas e revisão do segundo terço"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 26
---

# Aula 26 — Problemas de taxas e revisão do segundo terço
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-26.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma mesma função pode responder perguntas diferentes: quanto vale a saída, como ela muda entre duas entradas ou como muda perto de uma entrada. Nesta revisão das Aulas 14–25, comece sempre pela **entrada que varia**, pelo **domínio** e pela **unidade**. Os modelos numéricos abaixo são ilustrativos; use papel e, se quiser, calculadora comum.

## 1. Perto de um ponto, no ponto ou longe dele?

O limite em $$c$$ pergunta a que valor as saídas se aproximam quando as entradas permitidas se aproximam de $$c$$; não pergunta diretamente por $$f(c)$$. Para existir um **limite bilateral real e finito**, as aproximações pela esquerda e pela direita devem chegar ao mesmo número real. Já a continuidade em um ponto interior exige três coisas: $$f(c)$$ definido, limite bilateral real e finito e igualdade entre esse limite e $$f(c)$$. Em uma borda incluída no domínio, verificamos continuidade pelo lado disponível.

Por exemplo, tome $$f(x)=x+1$$ para $$x\ne1$$ e $$f(1)=5$$. Perto de $$1$$, os dois lados se aproximam de $$2$$; portanto, o limite é $$2$$, mas $$f(1)=5$$. A função não é contínua em $$1$$. Trocar somente o valor nesse ponto para $$2$$ resolveria; se as duas laterais fossem diferentes, trocar o valor isolado não resolveria o salto.

Uma **assíntota vertical** $$x=c$$ ocorre quando a saída cresce ou decresce sem limite ao aproximar-se de $$c$$ por pelo menos um lado permitido. Uma **assíntota horizontal** $$y=L$$ descreve saídas que tendem ao número real $$L$$ quando a entrada vai para muito longe, em um ou nos dois sentidos. Em $$q(x)=1/x$$, com $$x\ne0$$, temos $$q(x)\to-\infty$$ quando $$x\to0^-$$ e $$q(x)\to+\infty$$ quando $$x\to0^+$$: a vertical é $$x=0$$ e não há limite bilateral real finito em zero. Quando $$x\to-\infty$$ ou $$x\to+\infty$$, $$q(x)\to0$$; a horizontal é $$y=0$$ nos dois sentidos. **Perto de zero** e **longe de zero** são perguntas diferentes.

## 2. Duas entradas ou um instante?

Entre entradas distintas $$x_1$$ e $$x_2$$ do domínio, a **taxa média** de $$f$$ é $$[f(x_2)-f(x_1)]/(x_2-x_1)$$. Mantenha a mesma ordem das entradas no numerador e no denominador. A **taxa instantânea** em um ponto interior $$c$$, quando existe, é a derivada $$f'(c)$$: o limite das taxas médias $$[f(c+h)-f(c)]/h$$ quando $$h$$ tende a zero pelos dois lados, com $$h\ne0$$ e $$c+h$$ permitido. A derivada mede inclinação, não a altura do gráfico. Poucos registros isolados permitem calcular médias entre eles, mas não determinam sozinhos a taxa em um instante intermediário.

{: .exemplo }
> No modelo $$D(t)=t^2$$ km, para $$0\leq t\leq3$$ horas, a distância em $$t=2$$ é $$D(2)=4$$ km. Entre $$1$$ e $$2$$ horas, a média é $$[D(2)-D(1)]/(2-1)=(4-1)/1=3$$ km/h. No interior do domínio, $$D'(t)=2t$$ km/h e $$D'(2)=4$$ km/h. Conferindo perto de $$2$$: $$[D(2+h)-D(2)]/h=[(2+h)^2-4]/h=4+h$$ km/h para $$h\ne0$$ permitido; a expressão se aproxima de $$4$$ pelos dois lados. A fração original não é calculada em $$h=0$$. $$4$$ km e $$4$$ km/h têm significados diferentes; nas bordas $$0$$ e $$3$$ não há derivada bilateral da função restrita.

## 3. Derivar exige regra e domínio

Onde as funções envolvidas são deriváveis, use $$(k)'=0$$, $$(x^n)'=nx^{n-1}$$ para inteiro $$n\geq1$$, $$(e^x)'=e^x$$ e $$(\ln x)'=1/x$$ **apenas para $$x>0$$**. Em somas, derive cada parcela; em múltiplos constantes, mantenha o fator. Para dois fatores variáveis, $$(uv)'=u'v+uv'$$. Para um quociente, $$(u/v)'=(u'v-uv')/v^2$$, com $$v\ne0$$. Na composição $$g(f(x))$$, a **regra da cadeia** dá $$g'(f(x))f'(x)$$ quando o percurso está no domínio e ambas são deriváveis nos pontos usados.

Assim, $$(xe^x)'=e^x+xe^x$$ pela regra do produto. Para $$Q(x)=x/(x+1)$$, exclua $$x=-1$$ antes de aplicar o quociente: $$Q'(x)=1/(x+1)^2$$ no domínio permitido. Pela cadeia, $$(e^{2x+1})'=2e^{2x+1}$$. Já $$F(x)=\ln(2x+1)$$ só existe se $$2x+1>0$$, isto é, $$x>-1/2$$; nesse domínio, $$F'(x)=2/(2x+1)$$. Não há $$F'(-1/2)$$, pois nem $$F(-1/2)$$ está definido.

Na ativação **ReLU**, $$R(z)=\max(0,z)$$, a saída é $$0$$ se $$z\leq0$$ e é $$z$$ se $$z>0$$. Ela é contínua em zero, pois as alturas dos dois lados chegam a $$R(0)=0$$, mas as inclinações são $$0$$ à esquerda e $$1$$ à direita: **$$R'(0)$$ não existe**. Para comparar, a sigmoid $$\sigma(z)=1/(1+e^{-z})$$ é derivável em todo real, com $$\sigma'(z)=\sigma(z)[1-\sigma(z)]$$; $$\sigma(0)=1/2$$ é uma saída, enquanto $$\sigma'(0)=1/4$$ é uma inclinação.

## 4. O parâmetro varia; o registro fica fixo

No registro ilustrativo da loja, o gasto observado é $$x=3$$ centenas de reais e a observação é $$y=14$$ pedidos. Com $$a\in[0,3]$$ medido em **pedidos previstos por centena de reais**, a previsão é $$\hat y_a(3)=3a+10$$ pedidos. O erro quadrático $$E(a)=[\hat y_a(3)-y]^2=(3a-4)^2$$ mede **pedidos²**. Aqui variamos $$a$$, não o gasto $$x$$ nem o tempo.

{: .exemplo }
> Pela cadeia, para $$0<a<3$$, $$E'(a)=2(3a-4)\cdot3=6(3a-4)$$. Em $$a=1$$, $$E(1)=1$$ pedido² e $$E'(1)=-6$$ pedidos² por (pedido previsto por centena de reais): perto de $$1$$, aumentar $$a$$ reduz o custo. Contudo, $$E(2)=4$$ pedidos² e a média de $$1$$ a $$2$$ é $$[E(2)-E(1)]/(2-1)=3$$ nessa mesma unidade. Os sinais diferem porque o intervalo atravessa o fundo da curva, em $$a=4/3$$. A derivada é negativa antes desse ponto e positiva depois. Comparando $$E(0)=16$$, $$E(4/3)=0$$ e $$E(3)=25$$ pedidos², o mínimo em $$[0,3]$$ é $$0$$ em $$4/3$$ e o máximo é $$25$$ em $$3$$. Nas bordas, compare valores sem exigir derivada bilateral. Zerar o erro neste registro não garante acerto em outros dias.

Para extremos em um intervalo fechado, examine os candidatos interiores em que a derivada zera **ou não existe**, o comportamento nos trechos e os valores das bordas. Derivada zero isolada não basta: $$x^3$$ tem derivada zero em $$0$$, mas cresce dos dois lados.

## Fixação — resolva no caderno

Identifique domínio, grandeza pedida e unidade antes das contas. Justifique as decisões; os dados são ilustrativos. Não confunda valor da função, limite, taxa média e derivada.

1. Para $$D(t)=t^2$$ km em $$0\leq t\leq3$$ h, calcule $$D(2)$$, a taxa média entre $$1$$ e $$2$$ h e $$D'(2)$$, com unidades. Dois registros isolados bastam para determinar a taxa instantânea? Por que o quociente com $$h=0$$ não pode ser calculado?
2. Seja $$f(x)=x+1$$ para $$x\ne1$$, mas $$f(1)=5$$. Encontre as laterais, o limite bilateral e o valor no ponto. Há continuidade? Qual alteração somente em $$f(1)$$ a produziria? Explique por que a mesma alteração não resolveria um salto com laterais $$2$$ e $$3$$.
3. Para $$q(x)=1/x$$, $$x\ne0$$, descreva o comportamento quando $$x\to0^-$$, $$x\to0^+$$, $$x\to-\infty$$ e $$x\to+\infty$$. Nomeie as assíntotas e diga se existe limite bilateral real e finito em zero. Para $$\ln x$$, é possível aproximar-se de zero pela esquerda dentro do domínio?
4. Encontre domínio, derivada e valor da derivada em $$x=0$$ de $$P(x)=xe^x$$, $$Q(x)=x/(x+1)$$, $$H(x)=(2x+1)^2$$ e $$F(x)=\ln(2x+1)$$. Identifique onde usa produto, quociente ou cadeia; explique por que $$F'(-1/2)$$ não existe.
5. Para $$R(z)=\max(0,z)$$, calcule $$R(0)$$ e as inclinações dos dois trechos; decida se há continuidade e derivada em zero. Para $$\sigma(z)=1/(1+e^{-z})$$, use $$\sigma'(z)=\sigma(z)[1-\sigma(z)]$$ e calcule $$\sigma(0)$$ e $$\sigma'(0)$$. Distinga saídas de inclinações.
6. Na loja, mantenha $$x=3$$ centenas de reais e $$y=14$$ pedidos fixos, com $$\hat y_a(3)=3a+10$$ pedidos e $$a\in[0,3]$$ em pedidos previstos por centena de reais. Forme $$E(a)$$ e sua unidade. Compare a taxa média de $$E$$ entre $$1$$ e $$2$$ com $$E'(1)$$, incluindo unidades e interpretação dos sinais. Determine mínimo e máximo em $$[0,3]$$ pelos candidatos interiores e bordas. O mínimo garante acerto em outros registros?
