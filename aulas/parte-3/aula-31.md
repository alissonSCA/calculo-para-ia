---
title: "Aula 31 — Gradiente: cálculo e direção"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 31
---

# Aula 31 — Gradiente: cálculo e direção
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-31.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma função de duas entradas dá uma altura a cada posição do plano. Na aula anterior, calculamos uma inclinação ao variar $$x$$ e outra ao variar $$y$$. Agora vamos reunir essas duas informações em uma seta, o **gradiente**, e interpretar com cuidado o que ela diz sobre mudanças perto de um ponto. Faça as contas no caderno; calculadora comum é opcional.

## 1. Das duas parciais à seta

Considere $$f(x,y)=x^2+2y^2$$, com entradas em todo o plano. Mantendo $$y$$ fixo, a parcial em relação a $$x$$ é $$f_x(x,y)=2x$$. Mantendo $$x$$ fixo, a parcial em relação a $$y$$ é $$f_y(x,y)=4y$$. O **gradiente** reúne as parciais nesta ordem:

$$
\nabla f(x,y)=(f_x(x,y),f_y(x,y))=(2x,4y).
$$

Lemos $$\nabla f$$ como “gradiente de efe”. Ele é um **vetor**: uma seta no plano das entradas, com uma componente horizontal e outra vertical. Para encontrá-lo em uma posição, calcule primeiro as parciais e então substitua as coordenadas. A **posição** é o par usado como entrada; a **altura** $$f(x,y)$$ é um número; o **gradiente** é um vetor associado à posição. Não confunda os três.

{: .exemplo }
> Compare as posições $$(1,1)$$ e $$(-1,1)$$ para $$f(x,y)=x^2+2y^2$$. As alturas são $$f(1,1)=1^2+2\cdot1^2=3$$ e $$f(-1,1)=(-1)^2+2\cdot1^2=3$$. Já as setas são $$\nabla f(1,1)=(2\cdot1,4\cdot1)=(2,4)$$ e $$\nabla f(-1,1)=(2\cdot(-1),4\cdot1)=(-2,4)$$. Portanto, **mesma altura não significa mesma seta**: no segundo ponto, a componente horizontal aponta para a esquerda. Em $$(1,1)$$, por exemplo, $$(1,1)$$ é a posição, $$3$$ é a altura e $$(2,4)$$ é o gradiente.

Se desenhar os vetores, coloque a origem de cada seta **no ponto onde o gradiente foi calculado**. A seta $$(2,4)$$ em $$(1,1)$$ aponta para a direita e para cima; a seta $$(-2,4)$$ em $$(-1,1)$$ aponta para a esquerda e para cima. Seus componentes indicam um sentido, não um deslocamento obrigatório de duas ou quatro unidades.

## 2. O que a direção informa

Em um ponto onde a função é **diferenciável** e o gradiente **não é zero**, a seta do gradiente indica a direção de **maior taxa de aumento local** da altura, comparando deslocamentos curtos de mesmo comprimento. A seta oposta indica a direção de maior taxa de diminuição local nessa comparação. Para a função desta aula, que é um polinômio e é diferenciável em todo o plano, podemos fazer essa leitura em $$(1,1)$$ e $$(-1,1)$$.

Em $$(1,1)$$, o gradiente $$(2,4)$$ indica aumento local e o oposto $$(-2,-4)$$ indica descida local. Em $$(-1,1)$$, os sentidos correspondentes são $$(-2,4)$$ e $$(2,-4)$$. **“Maior taxa” fala do que acontece perto do ponto inicial**, para passos comparáveis; não promete a maior altura final para qualquer passo finito. Saber apenas que existem duas parciais de uma função qualquer não basta para aplicar essa interpretação sem verificar a diferenciabilidade.

{: .exemplo }
> Partindo de $$(1,1)$$, teste o sentido oposto ao gradiente, $$(-2,-4)$$. Com um décimo da seta, a nova posição é $$(1,1)+0{,}1(-2,-4)=(0{,}8;0{,}6)$$; a altura é $$f(0{,}8;0{,}6)=0{,}8^2+2(0{,}6)^2=0{,}64+0{,}72=1{,}36$$, menor que $$f(1,1)=3$$. Nos pares com decimais, o ponto e vírgula separa as coordenadas. Com a seta inteira, a nova posição é $$(1,1)+1(-2,-4)=(-1,-3)$$ e $$f(-1,-3)=(-1)^2+2(-3)^2=19$$, maior que $$3$$. O sentido é de descida **para passos suficientemente pequenos**, mas o salto grande passou da região mais baixa e subiu novamente. A direção, sozinha, não garante redução para todo tamanho de passo.

## 3. Quando a seta é zero

Outra regra ilustrativa é $$q(w,b)=(w-1)^2+(b-2)^2$$. As entradas $$w$$ e $$b$$ são parâmetros ajustáveis, não observações de uma loja. Suas parciais são $$q_w=2(w-1)$$ e $$q_b=2(b-2)$$; logo, $$\nabla q(w,b)=(2(w-1),2(b-2))$$. Em $$(2,1)$$, a altura é $$q(2,1)=2$$, o gradiente é $$(2,-2)$$ e o sentido oposto $$(-2,2)$$ indica descida local. Em $$(1,2)$$, o gradiente é $$(0,0)$$: a seta zero não escolhe uma direção de maior aumento ou diminuição de primeira ordem.

Neste caso particular, $$q(1,2)=0$$ é o menor valor possível, **porque a soma de dois quadrados nunca é negativa**. Não foi o gradiente zero, por si só, que demonstrou o mínimo. Veja o contraste com $$r(x,y)=x^2-y^2$$: suas parciais são $$r_x=2x$$ e $$r_y=-2y$$, portanto $$\nabla r(0,0)=(0,0)$$ e $$r(0,0)=0$$. Perto da origem, porém, $$r(0{,}1;0)=0{,}01$$ e $$r(0;0{,}1)=-0{,}01$$. Podemos escolher distâncias ainda menores e continuar encontrando alturas acima e abaixo de zero. Assim, a origem **não é mínimo local** de $$r$$. Um gradiente zero pede outra investigação: ele não prova mínimo.

## Fixação — resolva no caderno

Mostre as duas parciais antes de montar um gradiente. Indique sempre a posição ao falar de uma direção; não é preciso desenhar em perspectiva nem programar.

1. Para $$f(x,y)=x^2+2y^2$$, encontre $$f_x$$, $$f_y$$ e $$\nabla f(x,y)$$. Registre separadamente posição, altura e gradiente em $$(1,1)$$ e $$(-1,1)$$. Alturas iguais obrigam gradientes iguais?
2. Na mesma função, indique em $$(1,1)$$ e em $$(-1,1)$$ a seta de maior aumento local e sua oposta, de descida local. Explique por que a seta não obriga a dar um passo daquele tamanho.
3. A partir de $$(1,1)$$, teste $$0{,}1(-2,-4)$$ e $$1(-2,-4)$$. Encontre cada nova posição e altura; compare ambas com a altura inicial. Que limite tem a interpretação de descida local?
4. Para $$q(w,b)=(w-1)^2+(b-2)^2$$, encontre as parciais e o gradiente. Em $$(2,1)$$, indique altura, gradiente e sentido oposto. Em $$(1,2)$$, calcule altura e gradiente; explique, olhando a expressão de $$q$$, por que ali há um mínimo.
5. Para $$r(x,y)=x^2-y^2$$, encontre $$\nabla r(0,0)$$ e compare $$r(0,0)$$, $$r(0{,}1;0)$$ e $$r(0;0{,}1)$$. A origem pode ser um mínimo local? O que esse caso mostra sobre gradiente zero?
