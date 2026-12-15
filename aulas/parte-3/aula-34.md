---
title: "Aula 34 — Oficina: gradiente e custo"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 34
---

# Aula 34 — Oficina: gradiente e custo
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-34.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Quanto muda o erro de uma previsão quando ajustamos um número do modelo? Nesta oficina você vai calcular **custos** e **gradientes** à mão, para um registro e depois para dois. Papel, lápis e uma calculadora comum opcional bastam; não é preciso programar. Os dados são **ilustrativos**.

## 1. O que muda e o que fica fixo

Retomemos o modelo $$\hat y_{w,b}(x)=wx+b$$. O gasto $$x$$ é medido em centenas de reais, e $$y$$ é o número de pedidos **observado**; $$\hat y$$ é o número de pedidos **previsto**. Consideramos gastos em $$D=\{0,1,2,3,4\}$$ e parâmetros $$(w,b)$$ reais. O número $$w$$ multiplica o gasto e $$b$$ é somado à previsão. Ao testar outros parâmetros para um mesmo registro $$(x,y)$$, mantemos **o gasto e a observação fixos**: apenas a previsão muda.

O **resíduo** é previsão menos observação, $$r=\hat y-y$$. O custo quadrático de um registro é $$r^2$$; para dois registros usaremos a média dos dois quadrados. Custos são números em pedidos², não vetores. O **gradiente** $$\nabla J=(J_w,J_b)$$ reúne as duas derivadas parciais, sempre na ordem $$(w,b)$$: em $$J_w$$, variamos $$w$$ com $$b$$ fixo; em $$J_b$$, variamos $$b$$ com $$w$$ fixo.

## 2. Um registro: derivar um quadrado

O registro é $$(x_1,y_1)=(1,3)$$: houve gasto de uma centena de reais e **três pedidos observados**. A previsão é $$\hat y(1)=w+b$$, o resíduo é $$r=w+b-3$$ e, como só há um registro,

$$
J_1(w,b)=(w+b-3)^2.
$$

Para derivar, separe a operação **de dentro**, $$r=w+b-3$$, da operação **de fora**, $$r^2$$. Pela regra da cadeia, a derivada de fora fornece $$2r$$, que deve ser multiplicado pela derivada de dentro. Com $$b$$ fixo, $$r_w=1$$; com $$w$$ fixo, $$r_b=1$$. O número observado $$3$$ não é uma variável de derivação.

$$
J_{1,w}=2(w+b-3)\cdot1,\qquad J_{1,b}=2(w+b-3)\cdot1.
$$

Portanto, $$\nabla J_1(w,b)=(2(w+b-3),2(w+b-3))$$. O fator $$2$$ vem do quadrado, mesmo quando o gasto do registro é $$1$$.

{: .exemplo }
> Comece em $$(w,b)=(0,0)$$. A previsão do registro $$(1,3)$$ é $$0$$, mas a observação continua $$3$$. Assim, $$r=0-3=-3$$ pedidos e $$J_1(0,0)=(-3)^2=9$$ pedidos². Substituindo no gradiente, $$\nabla J_1(0,0)=(2\cdot(-3),2\cdot(-3))=(-6,-6)$$. Cada componente negativa indica uma inclinação local: aumentar um pouco o respectivo parâmetro, mantendo o outro fixo, reduz o custo perto deste par. O custo **não** é negativo.

Faça um teste concreto: em $$(w,b)=(0{,}1; 0{,}1)$$ a previsão é $$0{,}2$$, o resíduo é $$-2{,}8$$ e $$J_1=7{,}84<9$$. Essa comparação verifica **esse** deslocamento; o sinal das parciais não garante que qualquer salto grande reduza o custo. O gradiente aponta para aumento local mais rápido e seu oposto indica descida local; a escolha de atualizações repetidas ficará para a Aula 36.

### Experimento no papel

Em dupla ou grupo, uma pessoa calcula previsão e resíduo, outra confere custo e gradiente; troquem as funções na próxima linha. Se estiver sozinho, faça as duas conferências. Antes das contas, preveja se a troca de $$(0,0)$$ por $$(0,1)$$ reduz o custo. Copie e complete a tabela, sempre para o **mesmo registro $$(1,3)$$**; compare as contas e registre se sua previsão se confirmou.

| $$(w,b)$$ | $$\hat y(1)$$ | $$r=\hat y(1)-3$$ | $$J_1=r^2$$ | $$\nabla J_1$$ |
|---|---|---|---|---|
| $$(0,0)$$ |  |  |  |  |
| $$(0,1)$$ |  |  |  |  |
| $$(1,1)$$ |  |  |  |  |
| $$(2,1)$$ |  |  |  |  |

{: .atencao }
> Em $$(2,1)$$, $$w+b-3=0$$ e portanto $$J_1=0$$. Como qualquer quadrado é não negativo, zero é o **mínimo para este registro**. Todos os pares com $$w+b=3$$ também o atingem; isso não demonstra acerto para outro gasto. Um gradiente nulo, sozinho, não provaria mínimo para uma função qualquer.

## 3. Dois registros: a média de dois quadrados

Agora use os registros fixos $$(0,1)$$ e $$(1,3)$$. No primeiro, a previsão é $$b$$ e o resíduo $$b-1$$; no segundo, a previsão é $$w+b$$ e o resíduo $$w+b-3$$. Como são dois dados, o custo **diferente** é

$$
J_2(w,b)=\frac{(b-1)^2+(w+b-3)^2}{2}.
$$

Derive cada quadrado pela regra da cadeia, sem perder o fator $$1/2$$. No primeiro resíduo, a derivada em $$w$$ é $$0$$, pois $$w\cdot0+b=b$$; em $$b$$, é $$1$$. No segundo resíduo, ambas as derivadas internas são $$1$$. Logo,

$$
J_{2,w}=\frac{2(b-1)\cdot0+2(w+b-3)\cdot1}{2}=w+b-3.
$$

$$
J_{2,b}=\frac{2(b-1)\cdot1+2(w+b-3)\cdot1}{2}=w+2b-4.
$$

Assim, $$\nabla J_2(w,b)=(w+b-3,w+2b-4)$$. Mudar $$b$$ afeta as **duas** previsões; mudar $$w$$ afeta somente a do gasto $$1$$.

{: .exemplo }
> Em $$(0,0)$$, os resíduos dos registros $$(0,1)$$ e $$(1,3)$$ são $$-1$$ e $$-3$$. Então $$J_2(0,0)=[(-1)^2+(-3)^2]/2=(1+9)/2=5$$ pedidos². Pela fórmula das parciais, $$\nabla J_2(0,0)=(-3,-4)$$. Compare com o exemplo anterior: $$J_1(0,0)=9$$ e $$\nabla J_1(0,0)=(-6,-6)$$. O registro adicional e a média mudaram o custo e as inclinações; $$5$$ é custo, enquanto $$(-3,-4)$$ é vetor de taxas locais.

Em $$(2,1)$$, os dois resíduos são zero: $$b-1=0$$ e $$w+b-3=0$$. Portanto $$J_2(2,1)=0$$ e $$\nabla J_2(2,1)=(0,0)$$. A média de quadrados nunca é negativa, então esse custo zero é mínimo **para estes dois registros**. Nada aqui permite afirmar que um terceiro registro não observado terá resíduo zero.

## Fixação — resolva e discuta

Reserve cerca de 30 minutos no encontro para a tentativa individual e a comparação em dupla, grupo ou com o quadro. Mostre os fatores da cadeia, diferencie custo de gradiente e mantenha os dados observados fixos. Não é preciso usar código nem gráfico.

1. Para o único registro $$(1,3)$$, escreva a previsão, o resíduo e $$J_1$$. Derive $$J_{1,w}$$ e $$J_{1,b}$$, nomeando a variável fixa e o fator interno em cada caso. Calcule separadamente $$J_1(0,0)$$ e $$\nabla J_1(0,0)$$. Algum desses números representa um custo negativo?
2. Preveja se mudar de $$(0,0)$$ para $$(0,1)$$ reduz $$J_1$$ e confira sua hipótese usando a tabela da oficina (complete as quatro linhas, sem mudar $$y=3$$). Justifique o mínimo em $$(2,1)$$ com a propriedade dos quadrados, não apenas com o gradiente.
3. Ainda com $$J_1$$, substitua $$(0{,}1; 0{,}1)$$: informe previsão, resíduo e custo e compare com $$(0,0)$$. O que as duas parciais negativas sugerem **localmente**? Por que o teste não assegura redução para um salto arbitrariamente grande?
4. Para $$(0,1)$$ e $$(1,3)$$, monte $$J_2$$ como média e calcule suas duas parciais, mostrando as contribuições de cada quadrado e do fator $$1/2$$. Encontre $$J_2(0,0)$$ e $$\nabla J_2(0,0)$$. Explique por que o dado em $$x=0$$ não contribui para $$J_{2,w}$$.
5. Para esses mesmos dois registros, calcule os resíduos, $$J_2(2,1)$$ e $$\nabla J_2(2,1)$$. Por que há mínimo do custo para **esses dados**? É possível concluir que a previsão acertará um terceiro registro ainda não fornecido? Justifique.

{: .pratique }
> Antes de encerrar, explique a um colega — ou escreva duas frases, se estiver sozinho — por que $$J_1(0,0)=9$$ e $$J_2(0,0)=5$$ não se contradizem. Distinga o que é dado observado do que é parâmetro ajustável.
