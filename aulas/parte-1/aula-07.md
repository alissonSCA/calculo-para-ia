---
title: "Aula 07 — Composição e ordem das operações"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 7
---

# Aula 07 — Composição e ordem das operações
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-07.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma função pode receber como entrada a saída de outra. Nesta aula, você vai acompanhar esse caminho, comparar as duas ordens possíveis e verificar se cada etapa aceita o número que chega até ela. Faça as contas intermediárias no caderno; não é preciso calcular derivadas.

## 1. Uma saída entra na próxima regra

Considere $$f(x)=2x+1$$ e $$g(u)=u^2$$, ambas definidas para todos os números reais. A letra $$u$$ apenas dá nome à entrada de $$g$$. Se começamos com $$x=2$$, primeiro aplicamos $$f$$: $$f(2)=2\cdot2+1=5$$. Só então aplicamos $$g$$ ao resultado: $$g(5)=5^2=25$$.

$$
2 → f(2)=5 → g(f(2))=25
$$

Chamamos $$g(f(x))$$ de **composição**: lemos “$$g$$ de $$f$$ de $$x$$”. A regra de dentro, $$f$$, age primeiro; a de fora, $$g$$, recebe sua saída. Isso não é uma multiplicação entre $$g$$ e $$f$$. Para escrever a regra composta, colocamos **toda** a saída de $$f$$ no lugar da entrada de $$g$$: $$g(f(x))=(2x+1)^2$$. Os parênteses mostram que o quadrado atinge $$2x+1$$ inteiro.

{: .exemplo }
> Na entrada $$x=2$$, compare as ordens para $$f(x)=2x+1$$ e $$g(u)=u^2$$. Primeiro $$f$$, depois $$g$$: $$2\rightarrow5\rightarrow25$$, então $$g(f(2))=25$$. Primeiro $$g$$, depois $$f$$: $$2\rightarrow4\rightarrow9$$, então $$f(g(2))=9$$. As expressões correspondentes são $$g(f(x))=(2x+1)^2$$ e $$f(g(x))=2x^{2}+1$$. Em ambas, todas as entradas reais são permitidas; mesmo assim, trocar a ordem mudou a resposta.

Em uma entrada particular, as respostas até podem coincidir. Isso não torna as duas regras compostas iguais: para saber qual percurso se quer, observe qual função aparece **dentro** dos parênteses. Quando houver dúvida, desenhe duas setas e escreva o valor que passa de uma regra à outra.

## 2. Uma previsão passa por outra transformação

Na loja ilustrativa das aulas anteriores, $$x$$ mede gasto diário em anúncios, em **centenas de reais**. Agora usamos a versão **contínua** do modelo: $$\hat y(x)=2x+10$$, para $$x\in[0,4]$$. Sua saída mede **pedidos previstos**; o intervalo permite, por exemplo, $$x=1,5$$, isto é, R$ 150. Não estamos afirmando que cada previsão seja o número observado de pedidos.

Defina $$S(u)=(u-14)^2$$ para $$u\geq0$$ pedidos previstos. A referência $$14$$ pedidos é fixa; $$S$$ mede o **quadrado da diferença** entre a previsão e essa referência, em pedidos ao quadrado. Para aplicar $$S$$ ao modelo, a previsão precisa vir primeiro:

$$
x → \hat y(x)=2x+10 → S(\hat y(x))=(2x-4)^2
$$

{: .exemplo }
> Se $$x=3$$ (R$ 300), a primeira etapa prevê $$\hat y(3)=2\cdot3+10=16$$ pedidos. Esse $$16$$ é entrada permitida de $$S$$, pois $$16\geq0$$. A segunda etapa dá $$S(16)=(16-14)^2=4$$ pedidos ao quadrado. O resultado $$4$$ não é uma previsão de quatro pedidos: é a diferença quadrática entre $$16$$ e $$14$$.

Em $$[0,4]$$, a previsão $$2x+10$$ vai de $$10$$ a $$18$$, sempre aceita por $$S$$. Portanto, o domínio de $$S(\hat y(x))$$ é **$$[0,4]$$**. Na versão **discreta** da loja, $$x\in\{0,1,2,3,4\}$$; a mesma expressão $$(2x-4)^2$$ só aceita essas cinco entradas. A fórmula escrita não transforma sozinha um domínio discreto em um intervalo.

As unidades ajudam a escolher a ordem: gasto entra na previsão; pedidos previstos entram em $$S$$. Se começássemos por $$S(x)$$, estaríamos colocando centenas de reais onde a regra espera pedidos. A comparação de ordens da seção anterior usou regras sem unidades para evitar essa confusão.

## 3. O domínio precisa passar por duas portas

O **domínio** de uma composição reúne as entradas que completam o percurso. Para $$g(f(x))$$ existir, verifique nesta ordem:

1. A entrada inicial $$x$$ está no domínio de $$f$$?
2. A saída $$f(x)$$ está no domínio de $$g$$?

Se qualquer resposta for “não”, a composição para naquela etapa. Ao inverter a ordem, repetimos a verificação: $$x$$ deve ser aceito por $$g$$, e $$g(x)$$ deve ser aceito por $$f$$. Não basta conferir só a fórmula final.

Veja $$p(x)=x^2$$ **apenas para** $$x\in[-2,2]$$, e $$L(u)=\ln u$$ **apenas para** $$u>0$$. Na composição $$L(p(x))=\ln(x^2)$$, primeiro precisamos de $$-2\leq x\leq2$$. Depois, a saída $$x^2$$ precisa ser positiva. Ela é zero quando $$x=0$$, por isso o domínio é $$[-2,0) ∪ (0,2]$$. Por exemplo, em $$x=-2$$, a passagem é $$-2\rightarrow4\rightarrow\ln4$$, válida; em $$x=0$$, chegamos a $$p(0)=0$$, mas $$\ln0$$ não existe nos reais. **O quadrado aceita zero; o logaritmo não o recebe.**

Se alguém escrever apenas a expressão $$\ln(x^2)$$ sem a restrição dada para $$p$$, aceitará qualquer real diferente de zero. Já a **composição definida aqui** continua limitada a $$[-2,2]$$ antes de excluir zero. O domínio pertence às funções que escolhemos, não apenas à aparência da expressão.

Na ordem contrária, $$p(L(x))=(\ln x)^2$$, a primeira porta exige $$x>0$$ e a segunda exige que $$\ln x$$ esteja entre $$-2$$ e $$2$$. É outro percurso, com outras condições. Uma saída negativa de $$\ln x$$ pode ser válida; o que o logaritmo não aceita é uma **entrada** menor ou igual a zero.

{: .atencao }
> Verifique a entrada inicial e, depois, a saída intermediária. Fazer uma conta algébrica fora do domínio de uma função não autoriza usar essa entrada na composição.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Mostre as etapas intermediárias e justifique os domínios; calculadora comum é opcional. Os dados são ilustrativos.

1. Para $$f(x)=3x+1$$ e $$g(u)=u^2$$, ambas com domínio real, desenhe os dois percursos iniciados em $$x=2$$. Calcule $$g(f(2))$$ e $$f(g(2))$$ e escreva as duas expressões compostas. Qual é o domínio de cada uma?
2. Na loja contínua, $$\hat y(x)=2x+10$$ para $$x\in[0,4]$$ e $$S(u)=(u-14)^2$$ para $$u\geq0$$. Desenhe as setas para $$x=1$$ e $$x=3$$, anote as previsões intermediárias e os resultados finais. Que grandeza mede a saída de $$S$$? E se o domínio da loja fosse $$\{0,1,2,3,4\}$$?
3. Com $$p(x)=x^2$$ definido só em $$[-2,2]$$ e $$L(u)=\ln u$$ para $$u>0$$, encontre o domínio de $$L(p(x))$$. Indique o ponto em que o percurso para para $$x=0$$ e explique por que $$x=3$$ também não é permitido.
4. Defina $$a(x)=x+2$$ apenas em $$[-3,1]$$ e $$b(u)=\ln u$$ para $$u>0$$. Determine o domínio de $$b(a(x))$$. Teste $$x=-2$$, $$x=-1$$ e $$x=2$$, identificando a etapa que impede qualquer entrada inválida.
5. Para $$h(x)=2^x$$ com domínio real e $$L(x)=\ln x$$ para $$x>0$$, compare as condições para $$L(h(x))$$ e $$h(L(x))$$. Qual dos dois percursos pode começar em $$x=-1$$? Justifique verificando a saída da primeira etapa.
