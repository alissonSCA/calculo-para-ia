---
title: "Aula 39 — Integração e revisão final"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 39
---

# Aula 39 — Integração e revisão final
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-39.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma função de duas entradas pode descrever uma superfície; uma função dos parâmetros de um modelo pode medir seu erro. Nesta revisão, você vai ligar **altura, nível, parciais e gradiente** a um passo de ajuste, sem confundir uma boa conta nos dados disponíveis com previsão confiável de dados novos. Faça as contas no caderno; não é preciso programar.

## 1. Superfície, nível e inclinação

Considere $$f(u,v)=u^2+2v^2$$, para $$(u,v)\in\mathbb R^2$$. O par $$(u,v)$$ marca uma posição no plano das entradas; $$f(u,v)$$ dá a altura da superfície acima dessa posição. Uma **curva de nível** de altura $$c$$ reúne posições com $$f(u,v)=c$$. Por exemplo, no nível $$3$$, a equação é $$u^2+2v^2=3$$. Ela é desenhada no plano das entradas, com a altura indicada pelo rótulo $$3$$.

Uma **parcial** pergunta o que ocorre quando variamos só uma entrada: $$f_u=2u$$ mantém $$v$$ fixo, e $$f_v=4v$$ mantém $$u$$ fixo. O **gradiente** junta as inclinações: $$\nabla f=(2u,4v)$$. Para esta função diferenciável, se a seta não for nula, aponta para o maior aumento **local** entre direções de mesmo comprimento; no contorno suave do nível, é perpendicular a ele. A seta oposta indica descida local, não uma promessa para saltos arbitrariamente grandes. Gradiente nulo, sozinho, não prova mínimo.

{: .exemplo }
> Compare os pontos $$(1,1)$$ e $$(-1,1)$$ para $$f$$. As alturas são $$f(1,1)=1+2=3$$ e $$f(-1,1)=1+2=3$$: ambos estão no nível $$u^2+2v^2=3$$. Mas $$\nabla f(1,1)=(2,4)$$ e $$\nabla f(-1,1)=(-2,4)$$. **Mesma altura não significa mesma direção de subida local.** O número $$3$$ é uma saída; os pares são posições ou vetores, conforme o papel indicado.

## 2. Dados fixos, parâmetros móveis

Em uma loja fictícia, $$x$$ representa gasto em anúncios (centenas de reais) e $$y$$ representa pedidos observados. Temos apenas dois registros inventados: $$(x_1,y_1)=(0,1)$$ e $$(x_2,y_2)=(1,3)$$. O modelo $$\hat y_{w,b}(x)=wx+b$$, para $$x\in\{0,1,2,3,4\}$$ e $$(w,b)\in\mathbb R^2$$, produz **previsões**. Ao ajustar $$w$$ e $$b$$, os registros continuam fixos. Previsão menos observação é o resíduo; o custo é a média de seus quadrados:

$$
J_2(w,b)=\frac{(b-1)^2+(w+b-3)^2}{2}.
$$

Aqui $$(w,b)$$ é uma posição no plano **dos parâmetros**, e $$J_2$$ é uma altura em pedidos². O nível de custo $$5$$, por exemplo, contém todos os pares com $$(b-1)^2+(w+b-3)^2=10$$. Não é a curva de nível da superfície $$f$$ da seção anterior: mudou a função e mudou o significado dos eixos.

Para encontrar as inclinações de $$J_2$$, derive em um parâmetro por vez, mantendo o outro fixo. O primeiro resíduo, $$b-1$$, não depende de $$w$$:

$$
J_{2,w}=w+b-3,\qquad J_{2,b}=w+2b-4.
$$

Assim, $$\nabla J_2(w,b)=(w+b-3,\;w+2b-4)$$. Uma seta de gradiente descreve inclinações no par atual; **menos** essa seta, multiplicada por uma taxa positiva $$\eta$$, propõe um deslocamento local. Use ambas as componentes calculadas no mesmo par antigo: $$(w,b)_{\mathrm{novo}}=(w,b)-\eta\nabla J_2(w,b)$$.

{: .exemplo }
> Na origem, os resíduos são $$-1$$ e $$-3$$, logo $$J_2(0,0)=(1+9)/2=5$$ pedidos² e $$\nabla J_2(0,0)=(-3,-4)$$. Com $$\eta=0{,}1$$, o passo simultâneo dá $$(0,0)-0{,}1(-3,-4)=(0{,}3; 0{,}4)$$. Os novos resíduos são $$-0{,}6$$ e $$-2{,}3$$; portanto $$J_2(0{,}3; 0{,}4)=(0{,}36+5{,}29)/2=2{,}825$$ pedidos². Houve melhora **nesses dois registros e nesse passo**; o gradiente negativo não é um custo negativo.

Mesmo $$J_2(2,1)=0$$, pois os dois resíduos se anulam, só atesta ajuste aos registros usados. Sem outros dias observados, não sabemos se o modelo generaliza. A conferência do custo após o passo usa **os mesmos dados**: não é um teste com dados novos.

## 3. Repetir passos e retornar pelas derivadas

Em uma variável, trocamos o gradiente pela derivada: $$a_{n+1}=a_n-\eta C'(a_n)$$. Ao repetir o processo, **recalculamos** a derivada no novo ponto. No custo ilustrativo $$C(a)=(a-1)^2$$, $$a\in\mathbb R$$, começando em $$a_0=0$$, uma taxa $$\eta=0{,}25$$ leva a $$0\to0{,}5\to0{,}75$$ e os custos $$1\to0{,}25\to0{,}0625$$ diminuem. Com $$\eta=1$$, a sequência $$0\to2\to0$$ repete o custo $$1$$; com $$\eta=1{,}5$$, $$0\to3\to-3$$ faz os custos $$1\to4\to16$$ crescerem. São comportamentos **deste custo**, não uma escolha universal de taxa. Antes de avaliar um custo em outro problema, confira se o parâmetro proposto pertence ao domínio.

Para um modelo composto, a pergunta anterior ao passo é: **como calcular suas sensibilidades?** Com um dado fixo $$(x,y)$$ e parâmetros $$w,b$$, percorremos $$z=wx+b\to h=\sigma(z)\to J=(h-y)^2$$, onde $$\sigma(z)=1/(1+e^{-z})$$. Na volta, a regra da cadeia combina a inclinação do custo com a da ativação e a de $$z$$:

$$
\delta=2(h-y)h(1-h),\qquad J_w=\delta x,\qquad J_b=\delta.
$$

Isto é **retropropagação em ideia**: ida para calcular $$z,h,J$$; volta para obter $$\nabla J=(J_w,J_b)$$. Só depois se escolhe uma taxa e se propõe uma atualização. O número $$J$$ é custo; suas derivadas são inclinações, que podem ser negativas ou nulas.

{: .atencao }
> Uma queda de custo em um passo não garante queda para qualquer taxa, convergência após muitos passos ou bom desempenho fora dos registros usados. Identifique sempre o ponto onde a derivada foi avaliada e os dados com que o custo foi conferido.

## Fixação — resolva no caderno

Reserve cerca de 35 minutos. Mostre etapas, identifique quando uma saída é altura, custo ou vetor de inclinações e justifique as comparações. Os itens são de revisão formativa, sem gabarito nesta apostila; use calculadora comum se desejar.

1. Para $$g(p,q)=p^2+3q^2$$, com $$(p,q)\in\mathbb R^2$$, verifique se $$(0,1)$$ e $$(0,-1)$$ estão no mesmo nível. Escreva a equação do nível e as parciais e compare os gradientes nesses pontos. O que muda entre altura e seta?
2. No plano de parâmetros da loja, verifique se $$(0,0)$$ e $$(4,0)$$ pertencem ao mesmo nível de $$J_2$$. Escreva a equação desse nível e explique por que o eixo horizontal agora é $$w$$, e não o gasto $$x$$ de um registro.
3. Para $$J_2$$ definido acima, parta de $$(w,b)=(2,0)$$ e faça **um** passo simultâneo com $$\eta=0{,}1$$. Mostre o gradiente no ponto antigo, o par proposto e os custos antes e depois. Indique o que essa comparação permite afirmar sobre os dados disponíveis.
4. Um ajuste perfeito do modelo $$\hat y_{w,b}(x)=wx+b$$ nos dois registros inventados garantiria acerto para gasto $$x=2$$? Escreva a previsão possível e diga qual informação observada faltaria para avaliar esse novo caso. Separe previsão de observação.
5. Para $$D(t)=(t+1)^2$$, $$t\in\mathbb R$$, use $$D'(t)=2(t+1)$$ e comece em $$t_0=1$$. Faça dois passos, recalculando a derivada, com $$\eta=0{,}25$$; depois recomece em $$t_0=1$$ e faça dois com $$\eta=1$$. Compare posições e custos sem concluir que uma taxa serve para todo custo.
6. No percurso $$z=wx+b$$, $$h=\sigma(z)$$, $$J=(h-y)^2$$, suponha $$x=2$$, $$y=0$$ e $$(w,b)=(0,0)$$. Determine $$z$$, $$h$$ e $$J$$ na ida; na volta use $$dJ/dh=2(h-y)$$, $$dh/dz=h(1-h)$$, $$\partial z/\partial w=x$$ e $$\partial z/\partial b=1$$ para obter as duas sensibilidades. Qual etapa ainda faltaria para alterar os parâmetros?
