---
title: "Aula 15 — Continuidade e gráficos com saltos"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 15
---

# Aula 15 — Continuidade e gráficos com saltos
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-15.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na aula anterior, vimos que o valor de uma função em uma entrada e a altura a que suas saídas chegam perto dela são perguntas diferentes. Agora vamos compará-los para decidir se o gráfico tem um buraco, um ponto fora do traço, um salto ou uma junção contínua. Faça esboços no caderno: ponto cheio é uma saída que pertence à função; círculo vazio marca uma altura que não é atingida naquela entrada.

## 1. As três verificações em um ponto interior

Para estudar a continuidade em $$c$$, suponha primeiro que o domínio tenha entradas diferentes de $$c$$ arbitrariamente próximas **dos dois lados**. Pergunte, nesta ordem:

1. **Valor:** $$f(c)$$ está definido? A entrada $$c$$ pertence ao domínio?
2. **Chegada:** existe um limite bilateral real e finito quando $$x$$ se aproxima de $$c$$? As alturas de chegada pela esquerda e pela direita precisam existir e ser iguais.
3. **Encontro:** o limite encontrado é igual a $$f(c)$$?

Somente quando as três respostas forem sim dizemos que $$f$$ é **contínua em $$c$$**. A primeira pergunta olha exatamente o ponto; a segunda olha entradas próximas, mas diferentes dele. Se não houver valor no ponto, a terceira comparação não se aplica. Se as laterais discordarem, também não haverá um único limite bilateral para comparar.

Por exemplo, considere $$g(x)=2x+10$$ com domínio $$[0,4]$$. Em $$c=1$$, $$g(1)=12$$; as saídas pelos dois lados chegam a $$12$$, e o limite é igual a $$g(1)$$. Logo, $$g$$ é contínua em $$1$$. Aqui o domínio é um **intervalo**, não apenas uma lista finita de gastos possíveis: é isso que permite aproximar-se de $$1$$ por entradas distintas dos dois lados.

## 2. Buraco e valor deslocado: duas falhas que se corrigem no ponto

Considere $$p(x)=(x^{2}-1)/(x-1)$$, com domínio real, exceto $$1$$. Para $$x\neq1$$, podemos fatorar $$x^{2}-1=(x-1)(x+1)$$ e obter $$p(x)=x+1$$. Essa simplificação vale **somente nas entradas permitidas**: não autoriza calcular $$p(1)$$ na expressão original. Pelos dois lados de $$1$$, as saídas se aproximam de $$2$$. Portanto o limite bilateral existe e vale $$2$$, mas $$p(1)$$ está ausente. No desenho da reta $$y=x+1$$, há um círculo vazio em $$(1,2)$$ e nenhum ponto cheio com entrada $$1$$.

Podemos criar **outra função** que concorde com $$p$$ fora de $$1$$ e tenha valor $$2$$ em $$1$$. Ela será contínua ali. Chamamos essa falha de **removível**: preencher o buraco com a altura de chegada resolve o problema sem alterar os trechos vizinhos.

{: .exemplo }
> Seja $$h(x)=x+1$$ para $$x\neq1$$ e $$h(1)=7$$, com domínio $$\mathbb{R}$$. Em $$c=1$$, o valor existe: $$h(1)=7$$. Dos dois lados, usamos $$x+1$$, então as saídas chegam a $$2$$ e o limite bilateral é $$2$$. Como $$2\neq7$$, falha a terceira verificação; $$h$$ não é contínua em $$1$$. Desenhe círculo vazio em $$(1,2)$$ no traço e ponto cheio em $$(1,7)$$. Trocar **apenas** o valor em $$1$$ por $$2$$ cria uma função contínua nesse ponto. Ao contrário do buraco de $$p$$, aqui havia um valor, mas ele estava deslocado.

{: .atencao }
> Buraco significa que falta a saída no alvo; ponto deslocado significa que a saída existe, mas difere do limite. Nos dois casos as laterais chegam à mesma altura. Mudar ou acrescentar apenas o valor no alvo pode reparar a continuidade.

## 3. Salto: as alturas de chegada não se encontram

Defina $$s(x)=0$$ quando $$x<0$$ e $$s(x)=1$$ quando $$x\geq0$$, com domínio $$\mathbb{R}$$. O valor $$s(0)=1$$ está definido. À esquerda de zero, as saídas chegam a $$0$$; à direita, chegam a $$1$$. Como são alturas diferentes, **não existe limite bilateral** em zero. Falha a segunda verificação: o problema não é falta de valor no ponto. Desenhe um círculo vazio em $$(0,0)$$ no trecho da esquerda e um ponto cheio em $$(0,1)$$ no trecho da direita. Esse é um **salto**.

Trocar somente $$s(0)$$ não altera nenhum dos dois trechos nem suas alturas de chegada. Por isso nenhum novo valor isolado em zero resolve o salto. O contraste com o buraco é decisivo: no buraco havia uma única altura de chegada, embora faltasse o valor; no salto, há duas alturas diferentes, ainda que o valor no ponto esteja definido.

## 4. Uma mudança de expressão pode ser contínua

A ReLU é usada como exemplo simples de função em aplicações de IA. Ela é dada por $$R(z)=\max(0,z)$$, com domínio $$\mathbb{R}$$: vale $$0$$ para $$z\leq0$$ e vale $$z$$ para $$z>0$$. Em zero, $$R(0)=0$$. À esquerda as saídas são $$0$$; à direita, quando $$z$$ se aproxima de zero, as saídas $$z$$ também se aproximam de $$0$$. As duas laterais são $$0$$, portanto o limite bilateral existe, é finito e coincide com o valor no ponto. **A ReLU é contínua em zero.**

{: .exemplo }
> Compare $$s$$ e $$R$$ no alvo zero. As duas funções mudam de expressão, mas em $$s$$ as laterais são $$0$$ e $$1$$: há salto. Em $$R$$ as laterais são $$0$$ e $$0$$, e $$R(0)=0$$: as três verificações passam. Ao esboçar $$R$$, trace uma parte horizontal à esquerda e outra inclinada à direita, encontrando-se no ponto cheio $$(0,0)$$. O gráfico forma um canto, mas não um salto.

## 5. E se o ponto for a borda do domínio?

O teste com **duas** laterais vale para um ponto interior que pode ser alcançado pelos dois lados. Tome $$w(x)=x+1$$ com domínio $$[0,2]$$. A entrada $$0$$ está incluída e $$w(0)=1$$. Só há entradas permitidas próximas de zero **pela direita**; por esse lado, as saídas chegam a $$1$$. Dizemos que $$w$$ é contínua em $$0$$ **relativamente ao seu domínio**, pois a altura de chegada pelo lado disponível coincide com o valor na borda.

Não inventamos uma lateral esquerda fora do domínio nem chamamos sua ausência de salto. Se a borda não pertencesse ao domínio, não haveria valor ali para afirmar continuidade *naquele ponto*. Para domínios com entradas isoladas, como uma lista finita, o teste de aproximação usado nesta aula também não é o teste adequado.

## Fixação — resolva no caderno

Para os itens 1 a 4, registre: valor no alvo (ou ausência), alturas laterais, existência e valor do limite bilateral, comparação com o valor e conclusão. Justifique cada resposta e, quando pedido, indique ponto cheio e círculo vazio. No item 5, use somente o lado disponível do domínio. Não é preciso usar código.

1. A função $$a(x)=2x+1$$ tem domínio $$[-1,1]$$. Verifique a continuidade em $$c=0$$ e indique como marcar o ponto do gráfico nessa entrada.
2. A função $$b(x)=(x^{2}-4)/(x-2)$$ tem domínio real, exceto $$2$$. Fatore o numerador e estude $$c=2$$. Onde fica o círculo vazio? Que valor uma **nova função** deve receber em $$2$$ para preencher o buraco sem mudar as outras saídas?
3. Defina $$d(x)=x+2$$ para $$x\neq0$$ e $$d(0)=5$$, com domínio $$\mathbb{R}$$. Estude $$c=0$$, descreva o círculo vazio e o ponto cheio e diga que troca pontual tornaria a função contínua em zero.
4. Seja $$j(x)=-1$$ para $$x<0$$ e $$j(x)=2$$ para $$x\geq0$$, com domínio $$\mathbb{R}$$. Estude $$c=0$$ e esboce as marcas no alvo. Mudar apenas $$j(0)$$ resolveria a falha? Compare as alturas laterais de $$j$$ com as da ReLU em zero.
5. Seja $$m(x)=3-x$$ com domínio $$[0,2]$$. Em $$c=0$$, identifique o lado que oferece entradas permitidas próximas, encontre $$m(0)$$ e a altura de chegada por esse lado. Classifique a continuidade **relativa ao domínio** e explique por que não há salto.
