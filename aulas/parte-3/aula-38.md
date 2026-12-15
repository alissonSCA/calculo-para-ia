---
title: "Aula 38 — Regra da cadeia e retropropagação: uma primeira ideia"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 38
---

# Aula 38 — Regra da cadeia e retropropagação: uma primeira ideia
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-38.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma conta pode ter várias etapas: a saída de uma vira a entrada da seguinte. Nesta aula, vamos percorrer um modelo pequeno da entrada até o custo e voltar pelas mesmas etapas para descobrir como o custo varia. Os números são apenas ilustrativos, sem unidades; papel e calculadora comum são suficientes.

## 1. Quem é dado e quem podemos ajustar?

Escolhemos um par de dados: a **entrada $$x$$** e o **valor observado $$y$$**. Durante cada cálculo, os dois ficam fixos. Os números $$w$$ (peso) e $$b$$ (deslocamento) são os **parâmetros ajustáveis**. O modelo calcula $$z=wx+b$$; a sigmoide transforma $$z$$ na previsão $$h=\sigma(z)=1/(1+e^{-z})$$; por fim, o custo $$J=(h-y)^2$$ compara previsão e observação. A sigmoide produz valores entre zero e um. Aqui, $$w$$ e $$b$$ podem ser quaisquer números reais.

**Diagrama da ida — leia da esquerda para a direita:**

$$
x\quad\rightarrow\quad z=wx+b\quad\rightarrow\quad h=\sigma(z)\quad\rightarrow\quad J=(h-y)^2
$$

O **observado $$y$$ também é dado fixo** e entra apenas na comparação final, $$J=(h-y)^2$$. Já $$h$$ é a **previsão**, não o observado. Primeiro encontramos os valores de $$z$$, $$h$$ e $$J$$ nessa ordem. O custo é um quadrado: nunca é negativo.

{: .atencao }
> Uma previsão pode diferir do observado. Manter $$x$$ e $$y$$ fixos ao derivar não significa que os parâmetros $$w$$ e $$b$$ estejam fixos para sempre; queremos justamente saber o efeito de variar cada um deles.

## 2. A volta: inclinações de uma etapa por vez

Uma **inclinação local** mede a variação de uma saída quando mudamos um pouco a entrada daquela etapa. Para voltar do custo até os parâmetros, usamos estas quatro inclinações, calculadas nos valores encontrados na ida:

| Etapa | Inclinação local | O que fica fixo |
|---|---|---|
| Comparação | $$dJ/dh=2(h-y)$$ | $$y$$ |
| Sigmoide | $$dh/dz=h(1-h)$$ | Valor $$h$$ encontrado na ida |
| Peso | $$\partial z/\partial w=x$$ | $$x$$ e $$b$$ |
| Deslocamento | $$\partial z/\partial b=1$$ | $$x$$ e $$w$$ |

O símbolo $$\partial$$ lembra que há mais de um parâmetro: em cada componente, variamos um e mantemos o outro fixo. Os caminhos de $$w$$ e de $$b$$ passam ambos por $$z$$, $$h$$ e $$J$$. Multiplicamos primeiro as inclinações desse trecho comum:

$$
\delta=2(h-y)h(1-h).
$$

Lemos $$\delta$$ como “delta”: é a inclinação do custo em relação a $$z$$. Depois, cada parâmetro acrescenta seu próprio fator:

$$
∂J/∂w=δx,\qquad ∂J/∂b=δ,\qquad ∇J=(δx,δ).
$$

O vetor $$\nabla J$$ (gradiente) reúne as duas inclinações, na ordem **$$(w,b)$$**. Esta volta que reaproveita a parte comum é a ideia de **retropropagação**: calculamos sensibilidades do custo, sem fazer o dado “voltar” nem alterar os parâmetros durante a conta.

## 3. Dois percursos completos

{: .exemplo }
> Fixe $$x=1$$ e $$y=1$$; comece com $$w=0$$ e $$b=0$$. **Ida:** $$z=0\cdot1+0=0$$; $$h=\sigma(0)=1/2$$; $$J=(1/2-1)^2=1/4$$. **Volta:** $$dJ/dh=2(1/2-1)=-1$$, $$dh/dz=(1/2)(1-1/2)=1/4$$, $$\partial z/\partial w=x=1$$ e $$\partial z/\partial b=1$$. Assim, $$\delta=(-1)(1/4)=-1/4$$ e $$\nabla J=(\delta\cdot1,\delta)=(-1/4,-1/4)$$. O custo é $$1/4$$; os sinais negativos pertencem às inclinações, não ao custo.

{: .exemplo }
> Mantenha $$y=1$$, $$w=0$$ e $$b=0$$, mas fixe agora $$x=0$$. **Ida:** $$z=0\cdot0+0=0$$, $$h=1/2$$ e $$J=1/4$$. **Volta:** $$dJ/dh=-1$$, $$dh/dz=1/4$$, $$\partial z/\partial w=x=0$$ e $$\partial z/\partial b=1$$. Logo, $$\delta=-1/4$$ e $$\nabla J=(\delta\cdot0,\delta)=(0,-1/4)$$. Para esta entrada nula, $$z=w\cdot0+b=b$$: mudar apenas $$w$$ não muda o custo, embora mudar $$b$$ possa mudá-lo.

## 4. Calcular inclinações não é dar um passo

O gradiente descreve o custo **perto dos parâmetros atuais, para este dado fixo**. Para propor outros parâmetros, fazemos uma conta separada: escolhemos uma taxa $$\eta>0$$ (lê-se “eta”) e aplicamos a regra **par novo = par atual $$-\eta\nabla J$$**. No primeiro exemplo, se escolhermos $$\eta=0{,}1$$, o passo proposto será $$(0,0)-0{,}1(-1/4,-1/4)=(0{,}025; 0{,}025)$$. Esse par não é o gradiente: foi calculado **depois** dele. Para verificar o efeito de um passo, é preciso recalcular o custo com o par novo; as inclinações, sozinhas, não garantem o resultado de qualquer tamanho de passo.

{: .atencao }
> A sigmoide tem derivada em todo número real. A ReLU, que vale $$0$$ em $$z=0$$, **não é derivável nesse ponto**: sua inclinação pela esquerda é $$0$$, e pela direita é $$1$$. Saber que a saída vale zero não autoriza escrever $$dh/dz=0$$ ali como derivada comum.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Em cada conta, anote primeiro $$z,h,J$$ e só depois as inclinações locais, $$\delta$$ e o gradiente. Use $$h=1/(1+e^{-z})$$ e $$dh/dz=h(1-h)$$; calculadora comum é opcional. Não é preciso programar.

1. Com $$x=1,y=1,w=b=0$$, desenhe as três etapas da ida; identifique os dados fixos, os parâmetros e a previsão. Calcule $$z,h,J$$, as quatro inclinações locais e $$\nabla J$$.
2. Com $$x=2,y=0,w=b=0$$, calcule a ida, $$\delta$$ e o gradiente. Por que as duas componentes diferem mesmo usando o mesmo $$\delta$$?
3. Com $$x=0,y=1,w=b=0$$, encontre $$z,h,J,\delta$$ e $$\nabla J$$. Explique por que variar apenas $$w$$ não altera o custo **deste dado**.
4. Alguém confundiu o gradiente $$(-1/4,-1/4)$$ do primeiro exemplo com os parâmetros novos. Explique a diferença; só então escolha $$\eta=0{,}1$$ e calcule o par proposto. Como verificaria se o custo diminuiu?
5. Se trocarmos a sigmoide pela ReLU e encontrarmos $$z=0$$, podemos concluir que $$dh/dz=0$$ porque a saída é zero? Justifique usando as inclinações dos dois lados de zero e distinga, em uma frase, retropropagação de atualização.
