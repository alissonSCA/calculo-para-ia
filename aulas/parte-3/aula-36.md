---
title: "Aula 36 — Descida do gradiente: um passo"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 36
---

# Aula 36 — Descida do gradiente: um passo
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-36.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na aula anterior, o gradiente era uma seta que descrevia como o custo muda perto de uma posição. Agora vamos usar essa informação para **propor um passo**, fazer as contas e verificar se o custo realmente diminuiu. Papel basta; calculadora comum ou desenho são opcionais.

## 1. Da inclinação à atualização

Chamamos de $$\theta$$ o parâmetro atual: pode ser um número $$a$$ ou um par $$(w,b)$$. Escrevemos $$\theta_n$$ para o parâmetro **novo**. Para um custo $$J$$, a regra da **descida do gradiente** é

$$
\theta_n=\theta-\eta\nabla J(\theta),\qquad \eta>0.
$$

Lemos $$\eta$$ (eta) como o **tamanho do passo**. Quando há um único parâmetro e o custo se chama $$E$$, o gradiente vira a derivada: $$a_n=a-\eta E'(a)$$. Para dois parâmetros, calculamos $$\nabla J(w,b)=(J_w(w,b),J_b(w,b))$$ e subtraímos suas componentes: $$w_n=w-\eta J_w(w,b)$$ e $$b_n=b-\eta J_b(w,b)$$. O índice $$n$$ indica o valor **novo**, não a posição onde calculamos a derivada.

**Ordem no caderno:** anote o ponto antigo e seu custo; calcule a derivada ou **as duas parciais no ponto antigo**; faça a atualização das duas componentes juntas, quando houver duas; confira se o ponto novo pertence ao domínio; só então calcule o custo novo e compare. O gradiente descreve descida *local* na direção oposta à sua seta, mas um passo grande pode terminar com custo maior.

{: .atencao }
> Se uma derivada é negativa, subtrair $$\eta$$ vezes esse valor **aumenta** o parâmetro. Para atualizar $$(w,b)$$, não calcule primeiro um novo $$w$$ e depois use esse novo $$w$$ na parcial de $$b$$: ambas as parciais vêm do mesmo par antigo.

## 2. Um parâmetro: custo, tamanho e domínio

Retome um dia **ilustrativo** da loja: com gasto $$x=3$$ centenas de reais, houve $$y=14$$ pedidos, enquanto o modelo $$\hat y_a(3)=3a+10$$ prevê pedidos. Variamos apenas $$a\in[0,3]$$. O custo do erro quadrático, medido em pedidos², e sua derivada são

$$
E(a)=(3a-4)^2,\qquad E'(a)=6(3a-4).
$$

{: .exemplo }
> Comece em $$a=1$$. O custo antigo é $$E(1)=(3-4)^2=1$$ pedido² e a derivada **ali** é $$E'(1)=6(3-4)=-6$$. Para $$\eta=0{,}05$$, obtemos $$a_n=1-0{,}05(-6)=1{,}3\in[0,3]$$. Agora sim, $$E(1{,}3)=(3\cdot1{,}3-4)^2=(-0{,}1)^2=0{,}01$$ pedido². O custo caiu de $$1$$ para $$0{,}01$$.

O tamanho do passo importa. Para comparar outros tamanhos, **volte sempre a $$a=1$$** e reutilize a derivada desse ponto, $$-6$$; não parta de $$1{,}3$$. Com $$\eta=0{,}2$$, a proposta é $$1-0{,}2(-6)=2{,}2$$, ainda no domínio, mas $$E(2{,}2)=(6{,}6-4)^2=6{,}76$$ pedidos²: aumentou em relação a $$1$$. Com $$\eta=1$$, a proposta é $$1-1(-6)=7$$, que **não pertence a $$[0,3]$$**. Neste problema, $$E$$ só foi definida nesse intervalo; portanto, não calculamos $$E(7)$$ como custo permitido nem o comparamos com $$E(1)$$.

| Início | Custo | Taxa | $$\eta$$ | $$a$$ novo | Resultado |
|---|---:|---:|---:|---:|---|
| $$a=1$$ | $$1$$ | $$-6$$ | $$0{,}05$$ | $$1{,}3$$ | $$E=0{,}01<1$$ |
| $$a=1$$ | $$1$$ | $$-6$$ | $$0{,}2$$ | $$2{,}2$$ | $$E=6{,}76>1$$ |
| $$a=1$$ | $$1$$ | $$-6$$ | $$1$$ | $$7$$ | Fora de $$[0,3]$$; não avaliar $$E$$ |

{: .pratique }
> Se quiser desenhar, esboce a parábola **apenas no intervalo $$[0,3]$$** e marque $$1$$, $$1{,}3$$ e $$2{,}2$$. O desenho ajuda a conferir as alturas; as substituições na função é que determinam os custos.

## 3. Dois parâmetros: um gradiente antigo, duas mudanças

Agora mantenha fixos os registros **ilustrativos** $$(x_1,y_1)=(0,1)$$ e $$(x_2,y_2)=(1,3)$$, com $$x$$ em centenas de reais e $$y$$ em pedidos. Para a previsão $$\hat y_{w,b}(x)=wx+b$$ e parâmetros $$(w,b)\in\mathbb{R}^2$$, o custo médio em pedidos² e o gradiente são

$$
J_2(w,b)=\frac{(b-1)^2+(w+b-3)^2}{2}.
$$

O gradiente nesse plano é $$\nabla J_2(w,b)=(w+b-3,w+2b-4)$$.

{: .exemplo }
> Partindo de $$(w,b)=(0,0)$$, o custo é $$J_2(0,0)=[(-1)^2+(-3)^2]/2=5$$ pedidos² e o gradiente **na origem** é $$(-3,-4)$$. Para $$\eta=0{,}1$$, atualize as duas componentes a partir desse mesmo par: $$(w,b)_n=(0,0)-0{,}1(-3,-4)=(0{,}3; 0{,}4)\in\mathbb{R}^2$$. Só depois calcule os resíduos: $$0{,}4-1=-0{,}6$$ e $$0{,}3+0{,}4-3=-2{,}3$$. Assim, $$J_2(0{,}3; 0{,}4)=[(-0{,}6)^2+(-2{,}3)^2]/2=(0{,}36+5{,}29)/2=2{,}825$$ pedidos², **menor que $$5$$**.

Um segundo teste deixa claro por que é necessário conferir. Voltando à origem, use $$\eta=1$$ com o **mesmo gradiente antigo** $$(-3,-4)$$. Chegamos a $$(3,4)$$, com resíduos $$4-1=3$$ e $$3+4-3=4$$; daí $$J_2(3,4)=(3^2+4^2)/2=12{,}5$$ pedidos², **maior que $$5$$**. Aqui todo par real é permitido, então faz sentido avaliar esse custo. A indicação local de descida não promete melhora para qualquer $$\eta$$, nem um único passo garante chegar ao mínimo. Na Aula 37 estudaremos sequências de passos.

## 4. Checklist antes de comparar

Em cada tentativa, escreva: **posição antiga → custo antigo → derivada/gradiente antigo → tamanho $$\eta$$ → posição proposta → domínio → custo novo, se permitido**. Se estiver comparando valores de $$\eta$$, reinicie da mesma posição em cada teste. Um custo só pode ser comparado depois de verificar que sua entrada pertence ao domínio definido.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Use as fórmulas de $$E$$, $$E'$$ (com $$a\in[0,3]$$), $$J_2$$ e $$\nabla J_2$$ (com $$(w,b)\in\mathbb{R}^2$$) apresentadas acima. Em cada item, mostre o ponto antigo, a derivada ou o gradiente **nesse ponto**, a proposta, o domínio e os custos antes e depois **quando definidos**. Calculadora comum e gráfico em papel são opcionais.

1. Partindo de $$a=1$$ com $$\eta=0{,}05$$, calcule $$E(1)$$ e $$E'(1)$$, faça o passo e verifique domínio e custo novo. Por que o parâmetro aumentou?
2. Volte a $$a=1$$ e teste separadamente $$\eta=0{,}2$$ e $$\eta=1$$. Para cada passo, indique a proposta, verifique o intervalo $$[0,3]$$ e compare custos apenas se o custo novo estiver definido. Explique a diferença entre fazer uma conta algébrica e atribuir um custo ao modelo restrito.
3. Partindo da origem em $$J_2$$, use $$\eta=0{,}1$$. Registre o custo e o gradiente antigos, atualize $$w$$ e $$b$$ simultaneamente e calcule os dois resíduos e o custo novo. A altura diminuiu?
4. Recomece na origem em $$J_2$$ com $$\eta=1$$. Calcule o par proposto, os resíduos e o custo; compare com o custo inicial. Um salto grande com custo maior contradiz a ideia de descida local? Explique.
5. Agora comece em $$a=2$$ com $$\eta=0{,}1$$. Calcule $$E(2)$$, $$E'(2)$$, o parâmetro proposto, seu pertencimento a $$[0,3]$$ e o custo novo. Uma pessoa quer usar $$E'(1)=-6$$ nessa atualização: diga por que isso não serve. Se quiser, confira os pontos num esboço em papel.
