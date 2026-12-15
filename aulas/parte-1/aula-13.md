---
title: "Aula 13 — Guia de estudo: revisão para a Prova 1"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 13
---

# Aula 13 — Guia de estudo: revisão para a Prova 1
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-13.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Este capítulo reúne ideias das aulas anteriores para você estudar no seu ritmo. Leia uma seção, refaça as contas dos exemplos no caderno e depois tente os exercícios de fixação. Todos os números e modelos aqui são inventados para aprender matemática; não são dados de uma aplicação real. Papel basta, e uma calculadora comum é opcional.

## 1. Comece pelas entradas permitidas

Uma função atribui uma saída a cada entrada de seu **domínio**. A fórmula sozinha não informa quais entradas fazem parte do modelo: escreva o domínio antes de montar a tabela ou o gráfico. Num domínio finito, o gráfico contém apenas os pontos correspondentes às entradas listadas; não desenhe os trechos entre eles. Num intervalo real, há entradas intermediárias, e pode fazer sentido traçar um trecho contínuo da curva. Identifique o eixo horizontal como entrada, o vertical como saída e marque a escala.

Se $$F(x)=3x+4$$ para $$x$$ em um conjunto declarado, o $$3$$ indica quanto a saída muda quando a entrada aumenta uma unidade **e ambas as entradas estão no domínio**. O $$4$$ é a saída em zero somente se $$0$$ for uma entrada permitida. Uma saída prevista, indicada por $$\hat y$$, não é a mesma coisa que um valor observado $$y$$. Se a questão pedir resíduo, confira a ordem da subtração indicada: por exemplo, “previsão menos observado” significa $$\hat y-y$$.

{: .exemplo }
> Um equipamento ilustrativo aceita apenas as entradas $$D=\{-2,0,2\}$$ e usa $$F(x)=3x+4$$. Substituindo, $$F(-2)=3\cdot(-2)+4=-2$$, $$F(0)=4$$ e $$F(2)=10$$. A tabela de pares é $$(-2,-2)$$, $$(0,4)$$ e $$(2,10)$$. No desenho, marque apenas esses três pontos: o eixo $$x$$ indica a entrada, e o eixo $$F(x)$$ indica a saída. Embora a conta $$F(1)=7$$ seja possível na expressão, $$1\notin D$$; portanto $$(1,7)$$ não integra este gráfico. Aqui $$F(0)=4$$ é permitido, e a mudança de $$x=0$$ para $$x=2$$ aumenta a saída em $$6$$, ou $$3$$ por unidade.

Para uma composição $$g(f(x))$$, primeiro encontre $$f(x)$$ e depois verifique se essa saída pode entrar em $$g$$. Se a segunda regra for um logaritmo $$g(u)=\ln u$$, sua entrada precisa satisfazer $$u>0$$: $$\ln 0$$ e o logaritmo real de um número negativo não estão definidos. Lembre que $$\log_q v=w$$ quer dizer $$q^w=v$$, para $$q>0$$, $$q\ne1$$ e $$v>0$$. Por exemplo, $$3^2=9$$ equivale a $$\log_3 9=2$$. Para uma expressão quadrática $$A(x-h)^2+k$$, o vértice é $$(h,k)$$; só fale em mínimo ou máximo **atingido** no vértice se $$h$$ estiver no domínio.

## 2. Ativações: uma entrada; softmax: vários escores

Uma **ativação** recebe um número real $$z$$. A ReLU é $$\operatorname{ReLU}(z)=\max(0,z)$$: entradas negativas saem como zero, e positivas conservam seu valor. A sigmoid $$\sigma(z)=1/(1+e^{-z})$$ produz valores estritamente entre $$0$$ e $$1$$. A tangente hiperbólica $$\tanh(z)=(e^z-e^{-z})/(e^z+e^{-z})$$ produz valores estritamente entre $$-1$$ e $$1$$, inclusive saídas negativas. Em zero, ReLU e tanh dão $$0$$, enquanto a sigmoid dá $$1/2$$. Aqui $$e$$ é a base da exponencial natural, e $$e^{\ln a}=a$$ para $$a>0$$.

A **softmax** recebe uma lista de escores reais $$(z_1,\ldots,z_n)$$, com pelo menos dois escores. Transforme cada escore em $$e^{z_i}$$, some todas essas exponenciais e divida cada uma **pela mesma soma**: $$s_i=e^{z_i}/(e^{z_1}+\cdots+e^{z_n})$$. As saídas são positivas e somam $$1$$. Essa soma é consequência da conta, não uma medição de quantas vezes um evento aconteceu.

{: .exemplo }
> Para dois escores ilustrativos $$(\ln 3,\ln 5)$$, as exponenciais são $$(3,5)$$, pois $$e^{\ln 3}=3$$ e $$e^{\ln 5}=5$$. O denominador compartilhado é $$3+5=8$$. Assim, a softmax devolve $$(3/8,5/8)$$, cuja soma é $$8/8=1$$. O segundo escore recebe a maior parcela **neste vetor**; sem registros observados, não podemos dizer que a segunda opção ocorreu em $$5/8$$ dos casos. Se aplicássemos a sigmoid a cada escore separadamente, não haveria esse denominador compartilhado.

## 3. Limites laterais: olhe para as vizinhanças

Ao escrever $$x\to c^-$$, aproximamos a **entrada** de $$c$$ pela esquerda, usando valores menores que $$c$$; em $$x\to c^+$$, usamos valores maiores. O sinal junto de $$c$$ identifica o lado de chegada, não o sinal da saída. Para estudar qualquer limite, escolha entradas permitidas cada vez mais próximas de $$c$$, sempre **diferentes de $$c$$**. Um valor em $$c$$ não substitui essa observação.

Se o domínio oferecer entradas arbitrariamente próximas dos dois lados e as alturas de chegada forem iguais, haverá limite bilateral com essa altura. Se as laterais forem diferentes, não haverá limite bilateral real. Se faltarem entradas permitidas arbitrariamente próximas de um lado, não declare uma lateral naquele lado. Num gráfico de regra por trechos, círculo vazio indica ponto excluído e ponto cheio indica valor incluído; essas marcas ajudam a ler o valor no ponto, mas as aproximações são lidas nos trechos próximos.

Para praticar a leitura sem fazer uma conta longa, imagine uma função definida para todo real por $$H(x)=x+1$$ quando $$x<3$$ e $$H(x)=7-x$$ quando $$x\geq3$$. À esquerda de $$3$$, acompanhe as saídas de entradas como $$2{,}9$$ e $$2{,}99$$; à direita, use $$3{,}1$$ e $$3{,}01$$. Compare as alturas que os dois trechos sugerem antes de perguntar pelo valor em $$3$$. Se um termo algébrico for cancelado numa expressão com denominador, registre primeiro quais entradas eram proibidas: simplificar uma conta nas entradas válidas não acrescenta automaticamente um ponto ao domínio.

## Fixação — resolva no caderno

Reserve um momento para cada item. Escreva o domínio ao lado da regra, mostre as substituições e use eixos identificados nos desenhos. Estes exercícios são para estudo, sem pontuação.

1. A função $$P(t)=t^2-1$$ aceita apenas $$t\in\{-2,-1,1,3\}$$. Monte uma tabela de entradas e saídas; desenhe seu gráfico com apenas os pontos permitidos. $$t=0$$ pertence ao domínio? Explique por que não se deve ligar os pontos.
2. Considere $$f(x)=2x+1$$ para $$x\in\mathbb R$$ e $$g(u)=\ln u$$ para $$u>0$$. Escreva $$g(f(x))$$, encontre seu domínio e calcule $$g(f(0))$$. Relacione também $$4^2$$ com $$\log_4 16$$.
3. Calcule $$\operatorname{ReLU}(-4)$$, $$\operatorname{ReLU}(2)$$, $$\sigma(\ln 3)$$ e $$\tanh(-\ln 3)$$. Use $$e^{\ln 3}=3$$ e $$e^{-\ln 3}=1/3$$; indique qual dessas regras pode fornecer uma saída negativa.
4. Aplique a softmax ao vetor ilustrativo $$(\ln 4,0,\ln 5)$$. Mostre as três exponenciais, o denominador comum, as três frações e sua soma. Por que a soma obtida não revela frequências observadas?
5. Defina $$T(x)=x+2$$ para $$x<1$$ e $$T(x)=4-x$$ para $$x\geq1$$, com domínio $$\mathbb R$$. Usando entradas diferentes de $$1$$, descreva a altura de chegada por cada lado de $$1$$ e diga se há limite bilateral. Em um esboço, marque com círculo vazio o final do trecho excluído e com ponto cheio o início do trecho incluído; identifique os eixos.

{: .pratique }
> Antes de encerrar, confira em cada resposta: a entrada é permitida? A saída vem da regra correta? Ao falar de limite, usei entradas próximas em vez de substituir diretamente o número-alvo?
