---
title: "Aula 37 — Taxa de aprendizado e convergência"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 37
---

# Aula 37 — Taxa de aprendizado e convergência
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-37.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma atualização muda o valor do parâmetro. Se fizermos outra, a derivada deverá ser calculada **no novo ponto**. Nesta aula, vamos acompanhar essas mudanças com contas, tabelas e um desenho no papel. O exemplo é ilustrativo: não precisamos de dados de treinamento nem de programação.

## 1. O custo e o ponto de partida

Vamos usar a função $$C(a)=(a-1)^2$$, com domínio $$a\in\mathbb R$$ (todos os números reais). O número $$a$$ é o parâmetro que podemos ajustar; $$C(a)$$ é o custo que queremos diminuir. Sua derivada é $$C'(a)=2(a-1)$$: ela informa a inclinação do gráfico na posição atual. Por ser um quadrado, o custo nunca é negativo. Em $$a=1$$, vale $$C(1)=0$$: esse é o ponto mais baixo da parábola, $$(1,0)$$.

Partimos de $$a_0=0$$, onde $$C(0)=1$$ e $$C'(0)=-2$$. Escolhemos uma **taxa de aprendizado** $$\eta>0$$, que determina o tamanho do passo. A regra para ir da posição $$a_n$$ à posição seguinte é

$$
a_{n+1}=a_n-\eta C'(a_n)=a_n-2\eta(a_n-1).
$$

O índice $$n$$ conta atualizações: $$a_0$$ é a partida, $$a_1$$ vem depois de um passo. Primeiro calculamos a derivada **na posição atual**; depois encontramos a próxima posição e seu custo. Antes do passo seguinte, recalculamos a derivada na posição recém-encontrada. Repetimos a regra, não o número da primeira derivada.

## 2. Exemplo resolvido: passos que se aproximam

{: .exemplo }
> Use $$\eta=0{,}25$$ e faça três atualizações a partir de $$a_0=0$$. Na partida, $$C'(0)=-2$$; assim, $$a_1=0-0{,}25(-2)=0{,}5$$. Agora $$C'(0{,}5)=2(0{,}5-1)=-1$$, diferente de $$-2$$. Portanto, $$a_2=0{,}5-0{,}25(-1)=0{,}75$$. Recalculando mais uma vez, $$C'(0{,}75)=-0{,}5$$ e $$a_3=0{,}75-0{,}25(-0{,}5)=0{,}875$$.

| Passo $$n$$ | Posição $$a_n$$ | Derivada para o próximo passo | Custo $$C(a_n)$$ |
|---|---|---|---|
| $$0$$ | $$0$$ | $$-2$$ | $$1$$ |
| $$1$$ | $$0{,}5$$ | $$-1$$ | $$0{,}25$$ |
| $$2$$ | $$0{,}75$$ | $$-0{,}5$$ | $$0{,}0625$$ |
| $$3$$ | $$0{,}875$$ | — | $$0{,}015625$$ |

Para conferir uma linha: $$C(0{,}75)=(0{,}75-1)^2=(-0{,}25)^2=0{,}0625$$. As posições caminham em direção a **$$a=1$$**, enquanto os custos caminham em direção a **$$C=0$$**. Não confunda o valor do parâmetro com o valor do custo. Neste exemplo, o mesmo padrão continua: a distância até $$1$$ cai pela metade a cada atualização com essa taxa.

{: .pratique }
> Em papel, desenhe dois eixos: $$a$$ na horizontal e $$C(a)$$ na vertical. Marque $$(0,1)$$, $$(1,0)$$ e $$(2,1)$$ e esboce a parábola em forma de U. Acrescente os quatro pontos da tabela na ordem dos passos. Se preferir, faça uma tabela com as colunas “lado de $$1$$” e “distância até $$1$$”. O desenho ajuda a enxergar o caminho, mas as contas confirmam os custos.

## 3. Exemplo resolvido: mudar a taxa muda o caminho

Para comparar taxas, **recomece sempre em $$a_0=0$$**. Assim, só a taxa muda. Uma taxa maior pode fazer o ponto passar de um lado ao outro do mínimo. Passar para o outro lado, por si só, não mostra se o custo diminuiu.

{: .exemplo }
> Compare $$\eta=1$$, $$\eta=1{,}5$$ e $$\eta=0{,}75$$, sempre com $$a_0=0$$ e $$C'(0)=-2$$. Com $$\eta=1$$, obtemos $$a_1=2$$. Nesse novo ponto, $$C'(2)=2$$; logo $$a_2=2-1(2)=0$$. O caminho repete $$0\to2\to0\to2$$, com custo $$1$$ em ambos os lados: é **oscilação persistente**. Com $$\eta=1{,}5$$, obtemos $$a_1=3$$, cuja derivada é $$C'(3)=4$$. Então $$a_2=3-1{,}5(4)=-3$$. Os custos crescem: $$C(0)=1$$, $$C(3)=4$$ e $$C(-3)=16$$. O caminho cruza $$1$$ e se afasta: é **divergência**. Já com $$\eta=0{,}75$$, as derivadas em $$0$$, $$1{,}5$$ e $$0{,}75$$ são, respectivamente, $$-2$$, $$1$$ e $$-0{,}5$$. Assim, as posições são $$0\to1{,}5\to0{,}75\to1{,}125$$. O caminho troca de lado, mas se aproxima de $$1$$: é **oscilação amortecida**.

| Taxa $$\eta$$ | Posições desde $$a_0$$ | Custos correspondentes | Leitura |
|---|---|---|---|
| $$1$$ | $$0; 2; 0$$ | $$1; 1; 1$$ | Oscila sem melhorar |
| $$1{,}5$$ | $$0; 3; -3$$ | $$1; 4; 16$$ | Oscila e se afasta |
| $$0{,}75$$ | $$0; 1{,}5; 0{,}75; 1{,}125$$ | $$1; 0{,}25; 0{,}0625; 0{,}015625$$ | Oscila e se aproxima |

{: .atencao }
> $$-3$$ é uma posição permitida, pois o domínio de $$C$$ é $$\mathbb R$$. Oscilar significa trocar de lado; para saber se há melhora, observe também a distância até $$1$$ ou o custo. As comparações da tabela valem para **esta função e esta partida**.

## 4. Uma conta para entender as tabelas

Há uma maneira curta de conferir o que acontece neste custo. A distância **com sinal** até $$1$$ é $$a_n-1$$: ela é negativa à esquerda de $$1$$ e positiva à direita. Subtraindo $$1$$ da regra de atualização e colocando $$a_n-1$$ em evidência, temos

$$
a_{n+1}-1=(a_n-1)-2\eta(a_n-1)=(1-2\eta)(a_n-1).
$$

Assim, com $$\eta=0{,}25$$, o fator é $$0{,}5$$: a distância cai à metade sem mudar de lado e o custo, que é seu quadrado, fica dividido por $$4$$ a cada passo. Com $$\eta=0{,}75$$, o fator é $$-0{,}5$$: troca o lado, mas a distância em tamanho cai à metade; o custo também fica dividido por $$4$$. Com $$\eta=1$$, o fator $$-1$$ troca o lado sem reduzir a distância nem o custo. Com $$\eta=1{,}5$$, o fator $$-2$$ troca o lado e dobra a distância; o custo é multiplicado por $$4$$.

O sinal do fator indica o lado; seu tamanho indica o que acontece com a distância. **Esta identidade foi obtida da função $$C(a)=(a-1)^2$$; não é uma regra para qualquer custo.** Uma tabela com poucos passos mostra valores, enquanto essa conta explica por que os padrões continuam aqui quando mantemos a mesma taxa.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Em cada item, use $$C(a)=(a-1)^2$$, $$C'(a)=2(a-1)$$ e $$a_0=0$$. Recomece em zero ao trocar $$\eta$$; anote as derivadas nas novas posições. Calculadora comum e gráfico em papel são opcionais. Mostre suas contas e distinga posição de custo.

1. Com $$\eta=0{,}25$$, monte uma tabela para $$n=0,1,2,3$$ com posição, derivada usada no próximo passo e custo. Para quais números as posições e os custos caminham?
2. Recomece em zero com $$\eta=0{,}1$$. Calcule três atualizações e os custos de $$n=0$$ até $$3$$. Compare o custo depois de três passos com o do item 1. Essa comparação permite dizer que uma taxa será melhor para todo problema?
3. Faça testes separados com $$\eta=1$$ e $$\eta=1{,}5$$. Em cada teste, calcule $$a_0,a_1,a_2$$ e os três custos. Qual caminho oscila sem reduzir o custo? Qual se afasta de $$1$$? É permitido calcular $$C(-3)$$?
4. Para $$\eta=0{,}75$$, obtenha $$a_1,a_2,a_3$$ e os custos de $$n=0$$ a $$3$$. Marque as posições dos dois lados de $$1$$ num esboço da parábola ou numa tabela em papel. Por que trocar de lado não significa, necessariamente, afastar-se?
5. Complete, somente para esta função: $$a_{n+1}-1=$$ ______ $$\cdot(a_n-1)$$. Use o fator obtido para explicar por que $$\eta=1$$ mantém o custo e $$\eta=0{,}75$$ o reduz, embora ambas as taxas produzam trocas de lado. Sua explicação serviria automaticamente para outro custo?
