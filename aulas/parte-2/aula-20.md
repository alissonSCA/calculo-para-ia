---
title: "Aula 20 — Secantes, tangentes e simulação"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 20
---

# Aula 20 — Secantes, tangentes e simulação
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-20.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Um ponto fica parado na curva; outro se aproxima dele. O que acontece com a inclinação da reta que passa pelos dois? Nesta aula, você vai fazer uma pequena simulação com contas, tabela e esboço no papel. Uma ferramenta gráfica é opcional. Os pontos são matemáticos, não medições.

## 1. Dois pontos da mesma curva

Considere $$f(x)=x^2$$, para qualquer entrada real. No desenho, a entrada $$x$$ fica no eixo horizontal e a altura $$f(x)$$ no vertical. Fixe $$P=(2,f(2))=(2,4)$$. Escolha um número $$h$$ diferente de zero e marque um segundo ponto:

$$
Q_h=(2+h,(2+h)^2), \qquad h\ne0.
$$

O número $$h$$ é o deslocamento horizontal a partir de $$P$$. Se $$h<0$$, $$Q_h$$ está à esquerda de $$P$$; se $$h>0$$, está à direita. A reta que liga os dois pontos distintos é uma **secante**. Sua inclinação é a mudança na altura dividida pela mudança horizontal, mantendo a mesma ordem nas duas diferenças:

$$
m_h=\frac{(2+h)^2-4}{(2+h)-2}=\frac{(2+h)^2-4}{h}, \qquad h\ne0.
$$

{: .exemplo }
> Com $$h=-0,5$$, a entrada de $$Q_h$$ é $$1,5$$ e sua altura é $$(1,5)^2=2,25$$. Logo, $$Q_h=(1,5; 2,25)$$. A diferença vertical é $$2,25-4=-1,75$$ e a horizontal é $$1,5-2=-0,5$$. A inclinação é $$(-1,75)/(-0,5)=3,5$$. O ponto está abaixo e à esquerda de $$P$$, mas a inclinação é positiva: percorrer a secante da esquerda para a direita faz a altura subir.

## 2. Acompanhe a aproximação dos dois lados

Para calcular a inclinação com qualquer $$h$$ não nulo, fazemos o quadrado antes de dividir:

$$
(2+h)^2=4+4h+h^2, \qquad m_h=\frac{4h+h^2}{h}=4+h \quad (h\ne0).
$$

Veja a entrada, a altura e a inclinação lado a lado. Leia primeiro as linhas negativas, de cima para baixo; depois as positivas, de baixo para cima. Assim, $$Q_h$$ se aproxima de $$P$$ em cada lado.

| $$h$$ | Entrada $$2+h$$ | Altura $$(2+h)^2$$ | Inclinação $$m_h$$ |
|---:|---:|---:|---:|
| $$-1$$ | $$1$$ | $$1$$ | $$3$$ |
| $$-0,5$$ | $$1,5$$ | $$2,25$$ | $$3,5$$ |
| $$-0,1$$ | $$1,9$$ | $$3,61$$ | $$3,9$$ |
| $$-0,01$$ | $$1,99$$ | $$3,9601$$ | $$3,99$$ |
| $$0,01$$ | $$2,01$$ | $$4,0401$$ | $$4,01$$ |
| $$0,1$$ | $$2,1$$ | $$4,41$$ | $$4,1$$ |
| $$0,5$$ | $$2,5$$ | $$6,25$$ | $$4,5$$ |
| $$1$$ | $$3$$ | $$9$$ | $$5$$ |

À esquerda, as inclinações chegam perto de $$4$$ por baixo; à direita, por cima. A tabela mostra casos escolhidos. A conta $$m_h=4+h$$, válida para **todo $$h\ne0$$**, confirma que, quando $$h$$ se aproxima de zero por qualquer lado, a inclinação se aproxima de $$4$$. A reta que passa por $$P$$ com essa inclinação-limite é a **tangente**: escrevemos $$f'(2)=4$$.

{: .atencao }
> Não existe secante com $$h=0$$: os dois pontos coincidiriam e a fração original teria denominador zero. Também não confunda $$f(2)=4$$, a **altura** da curva, com $$f'(2)=4$$, a **inclinação** da tangente. Os números coincidem aqui, mas respondem a perguntas diferentes. Por exemplo, a secante com $$h=0,1$$ tem inclinação $$4,1$$, ainda não $$4$$.

## 3. Faça sua simulação no papel

Antes de calcular, **preveja**: vindo da esquerda ou da direita, a secante terá inclinação menor ou maior que $$4$$? Escreva sua previsão para os dois lados.

Em papel quadriculado, desenhe e nomeie os eixos $$x$$ e $$y$$. Use uma escala que permita marcar $$P=(2,4)$$, $$(1,1)$$ e os pontos da tabela para $$h=-0,5$$ e $$h=0,5$$. Faça um esboço suave da curva $$y=x^2$$ passando pelos pontos. Com régua, trace pelo menos duas secantes por $$P$$: uma usando um $$Q_h$$ à esquerda, outra usando um $$Q_h$$ à direita. Depois marque pontos mais próximos e observe como mudam as retas. Um desenho pequeno não distingue bem inclinações próximas, como $$3,9$$ e $$4,1$$; use as contas para compará-las.

Se tiver uma calculadora gráfica, você **pode** desenhar $$y=x^2$$, manter $$P$$ fixo e mover $$Q_h$$ para os valores da tabela, traçando a reta pelos dois pontos. Não é preciso controle deslizante: trocar os valores manualmente basta. Nunca use $$h=0$$ para a secante.

Registre em seu caderno, para cada lado: o valor de $$h$$, as coordenadas de $$Q_h$$, a inclinação calculada e o que observou no traço. Compare com sua previsão. Quando a altura de $$Q_h$$ se aproxima de $$4$$, sua **posição vertical** se aproxima da altura de $$P$$; quando $$m_h$$ se aproxima de $$4$$, é a **inclinação da reta** que se aproxima da inclinação da tangente. São comparações diferentes.

## 4. Uma esquina: a ReLU em zero

A função ReLU tem duas partes: $$R(x)=0$$ quando $$x\leq0$$ e $$R(x)=x$$ quando $$x>0$$. No ponto fixo $$(0,R(0))=(0,0)$$, escolha um segundo ponto $$(h,R(h))$$, sempre com $$h\ne0$$.

{: .exemplo }
> À esquerda, por exemplo com $$h=-0,1$$, o segundo ponto tem entrada $$-0,1$$ e altura $$0$$; a inclinação é $$(R(h)-R(0))/h=0/h=0$$. Isso vale para todo $$h<0$$. À direita, por exemplo com $$h=0,1$$, o ponto tem entrada e altura iguais a $$0,1$$; a inclinação é $$(R(h)-R(0))/h=h/h=1$$. Isso vale para todo $$h>0$$. As alturas se aproximam de $$0$$ dos dois lados e $$R(0)=0$$: a função é contínua ali. Mas as inclinações laterais são $$0$$ e $$1$$, diferentes; portanto **$$R'(0)$$ não existe**.

Desenhe a parte horizontal à esquerda e a parte crescente à direita, encontrando-se na origem. Há uma esquina: escolher só a inclinação da direita não produz uma derivada dos dois lados. Para haver derivada no ponto, as inclinações das secantes precisam se aproximar de **um mesmo número** pela esquerda e pela direita.

## Fixação — resolva no caderno

Reserve cerca de 40 minutos para registrar contas, desenho e explicações. Papel e régua bastam; calculadora comum ou gráfica é opcional. Não substitua $$h=0$$ no quociente.

1. **Registro da prática.** Para $$f(x)=x^2$$ e $$P=(2,4)$$, escreva sua previsão para o lado de $$Q_h$$ e para a inclinação em relação a $$4$$ quando $$h<0$$ e $$h>0$$. Monte sua própria tabela com $$h=-1; -0,5; -0,1; 0,1; 0,5; 1$$, entrada, altura e inclinação. Desenhe a curva e uma secante de cada lado, em papel ou em gráfico opcional. Compare o observado com a previsão e explique a inclinação da tangente usando $$m_h=4+h$$ para $$h\ne0$$.
2. Calcule $$Q_h$$ e $$m_h$$ para $$h=-0,01$$ e $$h=0,01$$. Qual das duas inclinações fica mais perto de $$4$$? Alguma dessas secantes já é a tangente? Explique a diferença.
3. No ponto $$P$$, explique separadamente o significado de $$f(2)$$ e $$f'(2)$$. Por que não se deve concluir, pela igualdade numérica entre eles, que altura e inclinação sejam a mesma grandeza?
4. Faça um esboço da ReLU em torno da origem. Marque os pontos correspondentes a $$h=-0,1$$ e $$h=0,1$$ e calcule as duas inclinações. Explique como as alturas podem chegar ao mesmo valor em zero enquanto não existe derivada nesse ponto.
5. Um colega quer calcular a secante de $$x^2$$ em $$P$$ substituindo $$h=0$$ na expressão $$4+h$$. Outro quer chamar a inclinação à direita da ReLU de derivada em zero. Explique o erro de cada um e diga o que é necessário observar dos **dois lados** para chamar uma inclinação de derivada.

{: .pratique }
> Ao reler suas respostas, sublinhe onde você falou de **altura**, onde falou de **inclinação da secante** e onde falou de **inclinação da tangente**. Confira se nenhuma divisão usou $$h=0$$.
