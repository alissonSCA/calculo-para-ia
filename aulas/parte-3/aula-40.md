---
title: "Aula 40 — Guia final de estudo: gradientes e otimização"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 40
---

# Aula 40 — Guia final de estudo: gradientes e otimização
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-40.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Este guia reúne as últimas aulas para estudo com papel e calculadora comum, se quiser. Os dados são **inventados para aprendizagem**. Em cada conta, identifique entradas, parâmetros, dados fixos e saída. Não é preciso programar nem fazer demonstrações formais.

## 1. Superfície, nível e gradiente

Uma função $$f(u,v)$$ recebe um **par** e devolve uma altura. O ponto $$(u,v,f(u,v))$$ está na superfície; o **nível** de altura $$c$$ reúne os pares com $$f(u,v)=c$$ no plano das entradas. Altura é número; nível é conjunto de posições.

A parcial $$f_u$$ mede a inclinação ao variar $$u$$ com $$v$$ fixo; $$f_v$$ faz o contrário. O gradiente $$\nabla f=(f_u,f_v)$$ é um **vetor**. Se a função for diferenciável no ponto e o gradiente não for zero, essa seta indica o maior aumento **local** entre deslocamentos curtos de mesmo comprimento; a seta oposta indica descida local. Um passo grande não tem resultado garantido; gradiente zero não prova mínimo.

{: .exemplo }
> Para $$f(u,v)=u^2+v^2$$ em $$\mathbb R^2$$, temos $$f(1,2)=1^2+2^2=5$$ e o ponto da superfície $$(1,2,5)$$. O nível é $$u^2+v^2=5$$; $$(-1,2)$$ também pertence a ele, pois $$(-1)^2+2^2=5$$. Fixando uma entrada por vez, $$f_u=2u$$ e $$f_v=2v$$. Assim, $$\nabla f(1,2)=(2,4)$$ é vetor, não altura. A função é diferenciável em $$\mathbb R^2$$; $$(2,4)$$ indica subida local e $$(-2,-4)$$, descida local em $$(1,2)$$.

## 2. Do registro ao custo

Em um modelo linear $$\hat y_{w,b}(x)=wx+b$$, $$x$$ é uma entrada, $$y$$ é o valor **observado**, $$\hat y$$ é a **previsão** e $$w,b$$ são parâmetros que podemos ajustar. Os registros $$(x_i,y_i)$$ permanecem fixos enquanto os parâmetros mudam. Para cada registro, o resíduo é previsão menos observação: $$r_i=wx_i+b-y_i$$. Com $$n>0$$ registros, o custo médio quadrático é

$$
J(w,b)=\frac{1}{n}\sum_{i=1}^{n}(wx_i+b-y_i)^2.
$$

Eleve **cada resíduo** ao quadrado antes de tirar a média. O custo é não negativo; sua unidade é a de $$y$$ **ao quadrado**. Custo baixo, mesmo zero, nos registros usados não informa o erro em dados novos.

## 3. Um passo de descida, com conferência

Para $$J$$ diferenciável e taxa $$\eta>0$$, propomos $$(w,b)_{\mathrm{novo}}=(w,b)-\eta\nabla J(w,b)$$. Calcule **ambas** as parciais no par antigo. Confira o domínio e depois o custo novo: o gradiente não garante melhora com qualquer taxa.

{: .exemplo }
> Os registros fictícios $$(x_1,y_1)=(1,2)$$ e $$(x_2,y_2)=(2,4)$$ têm $$y$$ em unidades de produção. Para $$\hat y=wx+b$$ e $$(w,b)\in\mathbb R^2$$, temos $$r_1=w+b-2$$, $$r_2=2w+b-4$$ e $$J=(r_1^2+r_2^2)/2$$. Fixando $$b$$, $$J_w=r_1+2r_2$$; fixando $$w$$, $$J_b=r_1+r_2$$. Em $$(1,0)$$, $$r_1=-1$$, $$r_2=-2$$, $$J=(1+4)/2=2{,}5$$ unidades² e $$\nabla J=(-5,-3)$$. Com $$\eta=0{,}1$$, o passo simultâneo dá $$(1,0)-0{,}1(-5,-3)=(1{,}5; 0{,}3)\in\mathbb R^2$$. Agora $$r_1=-0{,}2$$, $$r_2=-0{,}7$$ e $$J=(0{,}04+0{,}49)/2=0{,}265$$ unidades². O custo caiu **nestes registros**; nada foi medido em novos dados.

{: .atencao }
> Se $$E(a)=(a-2)^2$$ só vale em $$[0,4]$$, então $$E'(a)=2(a-2)$$ no interior. De $$a=3$$, a taxa $$\eta=2$$ propõe $$a_{\mathrm{novo}}=3-2\cdot2=-1$$, fora do domínio. $$E(-1)$$ não é custo **desta função restrita**.

## 4. Repetição e sensibilidade: perguntas diferentes

Ao repetir passos, recalcule o gradiente em cada nova posição permitida. Observe posições **e** custos: a trajetória pode se aproximar de um mínimo, oscilar sem reduzir o custo ou se afastar. Uma taxa grande pode ultrapassar a região de menor custo; atravessar o mínimo não significa necessariamente afastar-se. Alguns passos observados não provam convergência futura nem fornecem uma taxa válida para todo custo. Se o gradiente é zero, ainda precisamos de outras informações para dizer se há mínimo.

Em modelos compostos, a **regra da cadeia** explica como o custo sente a mudança dos parâmetros. Com entrada $$x$$ e observação $$y$$ fixas, considere $$z=wx+b$$, $$h=\sigma(z)=1/(1+e^{-z})$$ e $$L=(h-y)^2$$. Na ida calculamos $$z$$, depois $$h$$, depois $$L$$. Na volta multiplicamos as inclinações locais:

$$
\frac{\partial L}{\partial w}=2(h-y)h(1-h)x,\qquad
\frac{\partial L}{\partial b}=2(h-y)h(1-h).
$$

A parte $$2(h-y)h(1-h)$$ é compartilhada pelos dois caminhos. Esse retorno de sensibilidades é a ideia de **retropropagação**; calcular o gradiente ainda não atualiza $$w,b$$. Para atualizar, seria necessário escolher uma taxa, conferir o domínio e aplicar a regra do passo. Estas derivadas existem para a sigmoide mostrada; para outra ativação, é preciso verificar a derivabilidade no ponto antes de usar a cadeia.

## Fixação — resolva no caderno

Reserve cerca de 35 minutos. Mostre as substituições e justifique comparações. Os cinco exercícios são novos e **não trazem respostas nesta apostila**.

1. Para $$g(u,v)=u^2+4v^2$$ em $$\mathbb R^2$$, encontre a altura e o ponto da superfície sobre $$(0,2)$$. Escreva o nível correspondente e teste se $$(4,0)$$ pertence a ele. Calcule $$g_u$$, $$g_v$$ e $$\nabla g(0,2)$$; se puder interpretar a seta, diga em que sentido ocorre subida local.
2. Dois registros fictícios de quantidade são $$(x_1,y_1)=(1,1)$$ e $$(x_2,y_2)=(3,5)$$. Com $$\hat y_{w,b}(x)=wx+b$$ e $$(w,b)\in\mathbb R^2$$, escreva previsões, resíduos e a média quadrática $$K(w,b)$$. Calcule $$K(0,0)$$ e diga o que um custo baixo nesses registros permitiria concluir sobre uma terceira observação ainda desconhecida.
3. Use o custo $$K$$ do exercício 2. Obtenha $$K_w$$ e $$K_b$$ mantendo o outro parâmetro fixo. Partindo de $$(0,0)$$ e com $$\eta=0{,}05$$, faça um passo simultâneo, confira o domínio e compare por substituição o custo antigo com o novo. A comparação usa quais registros?
4. Considere $$E(a)=(a+1)^2$$ definido **somente** em $$[-2,2]$$, com $$E'(a)=2(a+1)$$ no interior. Partindo de $$a=1$$, teste separadamente $$\eta=0{,}25$$ e $$\eta=1$$: quais propostas pertencem ao domínio e quais custos podem ser comparados? Se vários passos de outra taxa produzirem custos alternadamente iguais, isso mostraria redução do custo? Duas atualizações bastariam para provar convergência em qualquer função?
5. Para o dado fictício sem unidades $$x=2$$, $$y=0$$, use $$z=wx+b$$, $$h=1/(1+e^{-z})$$, $$L=(h-y)^2$$ e $$(w,b)=(0,0)$$. Faça a ida até $$L$$; na volta use $$dL/dh=2(h-y)$$, $$dh/dz=h(1-h)$$, $$\partial z/\partial w=x$$ e $$\partial z/\partial b=1$$ para encontrar as duas componentes do gradiente. Por que isso ainda não é um passo de atualização?
