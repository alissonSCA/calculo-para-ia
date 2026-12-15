---
title: "Aula 09 — Softmax: saídas que somam 1"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 9
---

# Aula 09 — Softmax: saídas que somam 1
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-09.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na Aula 08, a **sigmoid** recebeu uma entrada $$z$$ de cada vez e devolveu um número entre zero e um. E se um modelo fornecer vários **escores**, um para cada opção? Um escore é um número calculado pelo modelo: não é, por si só, uma probabilidade observada. Nesta aula, você vai transformar uma lista de escores em frações comparáveis e conferir por que elas somam 1.

## 1. Uma função de ativação para a lista inteira

A **softmax** recebe um vetor (uma lista ordenada) $$z=(z_1,…,z_n)$$, com um número **finito** $$n\geq2$$ de escores reais. O índice $$i$$ indica uma das opções, de $$1$$ até $$n$$. Para cada opção, calculamos a exponencial de seu escore; depois dividimos pelo **mesmo denominador**, a soma de todas as exponenciais:

$$
D=e^{z_1}+e^{z_2}+\cdots+e^{z_n},\qquad s_i=\frac{e^{z_i}}{D}\quad(i=1,\ldots,n).
$$

A lista de saída é $$(s_1,…,s_n)$$. Lembre-se: $$e^0=1$$, $$e^{\ln2}=2$$ e $$e^z>0$$ para todo número real $$z$$. Lemos $$\ln2$$ como “logaritmo natural de dois”: é o número cuja exponencial vale 2. A ordem da conta é importante: **exponenciar cada escore, somar as exponenciais, dividir cada uma pela soma**. Não usamos a soma dos escores crus; para $$(0,0)$$, por exemplo, ela seria zero.

{: .exemplo }
> Para $$z=(0,0)$$, as exponenciais são $$(e^0,e^0)=(1,1)$$. O denominador comum é $$D=1+1=2$$. Assim, a saída é $$(1/2,1/2)$$ e a conferência é $$1/2+1/2=1$$. Zero como escore não significa saída zero.

| Opção | Escore | Exponencial | Fração da softmax |
|---|---|---|---|
| 1 | $$0$$ | $$1$$ | $$1/2$$ |
| 2 | $$0$$ | $$1$$ | $$1/2$$ |

Se houvesse três escores zero, obteríamos $$(1,1,1)$$ antes da divisão e $$(1/3,1/3,1/3)$$ depois dela. A fração associada a um escore depende **também dos outros escores e do número de opções**.

## 2. O denominador acompanha as opções

{: .exemplo }
> Para $$z=(0,\ln2)$$, as exponenciais são $$(1,2)$$, pois $$e^{\ln2}=2$$. O total é $$D=1+2=3$$. Dividimos cada termo pelo mesmo total: softmax$$(0,\ln2)=(1/3,2/3)$$. A segunda fração é maior, e $$1/3+2/3=1$$.

Agora acrescentamos uma terceira opção, também com escore zero. Para $$(0,\ln2,0)$$, as exponenciais são $$(1,2,1)$$; portanto, $$D=1+2+1=4$$ e a saída é $$(1/4,1/2,1/4)$$. Confira: $$1/4+1/2+1/4=1$$. A segunda exponencial continua sendo 2, mas sua fração caiu de $$2/3$$ para $$1/2$$: agora há mais um termo no denominador. A softmax considera as opções **em conjunto**.

{: .atencao }
> Para escores reais, até mesmo um escore negativo produz exponencial positiva. Em $$-\ln2$$, por exemplo, $$e^{-\ln2}=1/2>0$$. Não se transforma um escore negativo em fração negativa.

## 3. Por que as saídas são positivas e somam 1?

Cada $$e^{z_i}$$ é estritamente positivo. Como a lista é finita, $$D=e^{z_1}+…+e^{z_n}$$ é uma soma finita de números positivos: **$$D>0$$**. Por isso a divisão está definida e cada $$s_i=e^{z_i}/D$$ é positiva. Com pelo menos duas opções, as outras exponenciais também contribuem para $$D$$, então cada fração fica estritamente abaixo de 1.

Todas usam o mesmo denominador. Ao somá-las, somamos os numeradores e recuperamos justamente $$D$$:

$$
s_1+\cdots+s_n=(e^{z_1}+\cdots+e^{z_n})/D=D/D=1.
$$

Essa igualdade é exata na fórmula. Se você usar uma calculadora e arredondar os decimais, a soma dos valores exibidos pode não aparecer como 1 exatamente. Com as frações dos exemplos, a conferência não exige arredondamento.

## 4. Comparação com a sigmoid da Aula 08

A sigmoid transforma **uma entrada isolada**: $$\sigma(z)=1/(1+e^{-z})$$. Assim, $$\sigma(0)=1/2$$ e $$\sigma(\ln2)=2/3$$. Se aplicarmos a sigmoid separadamente aos escores $$(0,\ln2)$$, teremos $$(1/2,2/3)$$: a soma é $$7/6$$, maior que 1. Já a softmax aplicada à **lista** dá $$(1/3,2/3)$$ e soma 1. Estar entre zero e um, como cada saída da sigmoid, não basta para que uma lista some um.

Podemos ler as saídas da softmax como uma **distribuição de estimativas** para as opções apresentadas. No exemplo $$(0,\ln2)$$, a segunda recebeu uma fração maior. Mas a soma 1 vem da conta, **não** de observar que dois terços dos casos reais foram da segunda opção. Para avaliar estimativas de probabilidade, seria necessário definir os eventos, observar dados e verificar o modelo; a fórmula sozinha não garante que suas previsões sejam confiáveis.

## Fixação — resolva no caderno

Para cada lista, mostre as exponenciais, o denominador comum e as frações; confira as somas sem arredondar. Os escores são ilustrativos, não dados observados. Calculadora comum é opcional.

1. Para $$(0,0,0)$$, calcule a saída da softmax. Compare a fração de cada opção com a obtida no primeiro exemplo, $$(0,0)$$. Por que ela mudou?
2. Calcule a softmax de $$(\ln2,0)$$ e indique qual opção recebe a fração maior. Compare com a saída de $$(0,\ln2)$$.
3. Calcule a softmax de $$(-\ln2,0)$$, usando $$e^{-\ln2}=1/2$$. Um escore negativo gera uma fração negativa? Justifique.
4. Para $$(0,\ln2,0)$$, monte uma tabela com escore, exponencial e fração de cada opção. Compare a fração da segunda opção com a do exemplo de duas opções e explique o papel do denominador.
5. Um modelo hipotético produz $$(0,\ln2)$$ para duas opções. Compare a lista obtida aplicando a sigmoid a cada escore, separadamente, com a lista obtida pela softmax. A soma 1 autoriza afirmar que se observou a segunda opção em exatamente dois terços dos casos? Explique.
