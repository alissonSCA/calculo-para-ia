---
title: "Aula 17 — Continuidade em modelos por partes"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 17
---

# Aula 17 — Continuidade em modelos por partes
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-17.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma regra pode mudar em uma entrada sem que o gráfico dê um salto. Nesta aula, vamos descobrir **qual trecho fornece a saída no ponto** e **a que altura cada trecho chega** perto dele. Os modelos são ilustrativos, com domínio $$\mathbb{R}$$ e entradas e saídas sem unidade. Faça os esboços no caderno, com os eixos identificados.

## 1. Na junção, separe ponto e aproximação

Uma função por partes escolhe sua expressão conforme a entrada. Se $$f(x)=A(x)$$ para $$x\leq c$$ e $$f(x)=B(x)$$ para $$x>c$$, o sinal de igualdade está no primeiro trecho: **$$f(c)=A(c)$$**. Já as entradas imediatamente à direita usam $$B(x)$$, mesmo que $$B$$ não defina a saída exatamente em $$c$$.

Para testar a continuidade em uma junção interior do domínio, onde há entradas arbitrariamente próximas dos dois lados, registre três informações:

1. **Valor no ponto:** qual desigualdade inclui $$c$$ e quanto vale $$f(c)$$?
2. **Alturas laterais:** a que valor chegam as saídas quando $$x$$ se aproxima de $$c$$ pela esquerda e pela direita? Se ambas existem e são iguais, existe um limite bilateral real com essa altura.
3. **Comparação:** o limite bilateral é igual a $$f(c)$$? Se for, a função é contínua em $$c$$.

Nos trechos lineares desta aula, encontramos cada altura lateral substituindo $$c$$ na **expressão daquele lado**. Fazer essa conta na expressão que exclui $$c$$ identifica apenas a altura de chegada; não muda a regra que define $$f(c)$$. Na borda de um domínio, só há o lado disponível, como vimos na Aula 15; aqui estudaremos junções com os dois lados.

## 2. Quando os dois trechos se encontram

Considere $$m(x)=x+1$$ se $$x\leq2$$ e $$m(x)=2x-1$$ se $$x>2$$. Perto da junção, $$m(1,9)=2,9$$ pela primeira regra, $$m(2)=3$$ ainda pela primeira, e $$m(2,1)=3,2$$ pela segunda. Essas contas dão pistas sobre as alturas de chegada.

{: .exemplo }
> Teste a continuidade de $$m$$ em $$2$$. Como $$2\leq2$$, usamos a primeira regra: $$m(2)=2+1=3$$. Pela esquerda, $$x+1$$ chega a $$2+1=3$$; pela direita, $$2x-1$$ chega a $$2\cdot2-1=3$$. As laterais coincidem: o limite bilateral é $$3$$, igual a $$m(2)$$. Portanto $$m$$ é contínua em $$2$$. A conta $$2\cdot2-1$$ para a lateral direita **não** significa que escolhemos a segunda regra para calcular $$m(2)$$.

No esboço, trace $$y=x+1$$ apenas até $$x=2$$, com **ponto cheio** em $$(2,3)$$; à direita, trace $$y=2x-1$$ aproximando-se da mesma altura. As regras lineares confirmam a chegada mesmo para entradas ainda mais próximas.

## 3. ReLU: fórmulas diferentes, mesma altura

Na ReLU, $$R(z)=0$$ para $$z\leq0$$ e $$R(z)=z$$ para $$z>0$$. O zero pertence à primeira regra, então $$R(0)=0$$. Pela esquerda, as saídas são sempre zero; pela direita, as saídas $$z$$ se aproximam de zero quando $$z$$ positivo se aproxima de zero. Assim, **as duas laterais valem $$0$$**, o limite bilateral vale $$0$$ e coincide com $$R(0)$$: a ReLU é contínua em zero.

Para desenhá-la, use $$z$$ no eixo horizontal e $$R(z)$$ no vertical: uma linha horizontal à esquerda encontra uma linha que sobe à direita no ponto cheio $$(0,0)$$. Trocar de fórmula não implica salto; é preciso comparar as alturas de chegada.

## 4. Um salto não desaparece ao mudar só o ponto

Agora tome $$j(x)=x+1$$ para $$x\leq2$$ e $$j(x)=2x+1$$ para $$x>2$$. A regra que inclui a junção dá $$j(2)=3$$. À esquerda, a altura de chegada é $$2+1=3$$; à direita, é $$2\cdot2+1=5$$. Como $$3\neq5$$, **não existe limite bilateral real** em $$2$$, e $$j$$ não é contínua ali.

No gráfico, o trecho esquerdo tem ponto cheio em $$(2,3)$$; o da direita se aproxima de um círculo vazio em $$(2,5)$$. As duas alturas são finitas, mas diferentes: há um salto. Se atribuirmos outro valor apenas a $$j(2)$$, as saídas com $$x<2$$ e $$x>2$$ continuarão as mesmas. As laterais ainda serão $$3$$ e $$5$$; um único ponto não une os trechos.

{: .atencao }
> Valor no ponto e alturas laterais respondem a perguntas diferentes. Se as laterais discordam, escolher um novo ponto cheio não cria um limite bilateral.

## 5. Ajustar uma expressão para fechar a junção

Podemos, em vez disso, escolher uma constante que altere um trecho inteiro. Seja $$p_k(x)=x+1$$ para $$x<2$$ e $$p_k(x)=2x+k$$ para $$x\geq2$$, com $$k$$ real e fixo para todas as entradas. Agora o sinal de igualdade está no **segundo** trecho.

{: .exemplo }
> Encontre $$k$$ para que $$p_k$$ seja contínua em $$2$$. A primeira regra chega pela esquerda a $$2+1=3$$. A segunda chega pela direita a $$2\cdot2+k=4+k$$ e também define $$p_k(2)=4+k$$. Para unir os lados, exigimos $$3=4+k$$, logo $$k=-1$$. Com essa escolha, a lateral direita vale $$3$$ e $$p_{-1}(2)=3$$; portanto o limite bilateral é $$3$$ e a função é contínua em $$2$$. O ponto cheio está em $$(2,3)$$.

Aqui mudar $$k$$ muda as saídas **à direita** de $$2$$, não somente a marca no ponto. No caderno, compare os dois desenhos: o salto de $$j$$ tem duas alturas distintas; em $$p_{-1}$$ os dois traços se encontram.

## Fixação — resolva no caderno

Para cada junção, indique a regra que inclui o ponto, o valor no ponto, as duas alturas laterais, a existência do limite bilateral e a conclusão sobre continuidade. Justifique pelas regras, não apenas por algumas entradas da tabela. Use ponto cheio ou círculo vazio nos esboços pedidos.

1. Seja $$u(x)=x+2$$ para $$x\leq1$$ e $$u(x)=3x$$ para $$x>1$$. Complete uma tabela para $$x=0,9;0,99;1;1,01;1,1$$, anotando a regra aplicada em cada linha. Teste a junção em $$1$$ e esboce os dois trechos.
2. Seja $$v(x)=2$$ para $$x<0$$ e $$v(x)=x+3$$ para $$x\geq0$$. Calcule $$v(-0,1)$$, $$v(0)$$ e $$v(0,1)$$. Estude a junção em zero, marque as duas alturas no desenho e explique se mudar apenas $$v(0)$$ resolveria o problema.
3. Para a ReLU $$R(z)=0$$ se $$z\leq0$$ e $$R(z)=z$$ se $$z>0$$, calcule $$R(-0,1)$$, $$R(0)$$ e $$R(0,1)$$. Teste a continuidade em zero e descreva onde os dois trechos se encontram no gráfico.
4. Escolha $$b$$ para que $$h_b(x)=x+4$$ se $$x<1$$ e $$h_b(x)=2x+b$$ se $$x\geq1$$ seja contínua em $$1$$. Escreva a igualdade entre as alturas, calcule $$h_b(1)$$ após a escolha e marque o ponto cheio.
5. Seja $$t(x)=2x$$ para $$x\leq-1$$ e $$t(x)=x-1$$ para $$x>-1$$. Estude a junção em $$-1$$ e esboce os trechos. Compare suas alturas laterais com as do item 2: em qual caso há salto?
