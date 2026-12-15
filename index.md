---
title: Início
layout: home
nav_order: 1
---

<div class="hero" markdown="0">
  <div class="eyebrow">Disciplina</div>
  <h1>Cálculo para Inteligência Artificial</h1>
  <p>Funções, limites, derivadas e gradientes, sempre olhando para onde eles aparecem em aprendizado de máquina.</p>
  <a class="btn btn-light" href="cronograma/">Cronograma e materiais</a>
  <a class="btn btn-ghost" href="avaliacao/">Avaliação</a>
</div>

<div class="prof" markdown="0">
  <div class="avatar">AA</div>
  <div><small>Professor</small><strong>Alisson Sampaio de C. Alencar</strong></div>
</div>

## Avisos

{: .nota }
> Os avisos da disciplina serão publicados aqui. Fique de olho!

## Unidades

<div class="cards" markdown="0">
  <a class="card u1" href="cronograma/#unidade-1-funções-e-modelos">
    <span class="tag">Unidade 1 · Aulas 1 a 13</span>
    <span class="card-title">Funções e modelos</span>
    <span class="card-text">Funções lineares, quadráticas, exponenciais e logaritmos, ativações e softmax.</span>
  </a>
  <a class="card u2" href="cronograma/#unidade-2-limites-e-derivadas">
    <span class="tag">Unidade 2 · Aulas 14 a 27</span>
    <span class="card-title">Limites e derivadas</span>
    <span class="card-text">Limites, continuidade, derivada, regras de derivação e extremos.</span>
  </a>
  <a class="card u3" href="cronograma/#unidade-3-várias-variáveis-e-otimização">
    <span class="tag">Unidade 3 · Aulas 28 a 40</span>
    <span class="card-title">Várias variáveis e otimização</span>
    <span class="card-text">Derivadas parciais, gradiente, descida do gradiente e retropropagação.</span>
  </a>
</div>

## Por que Cálculo em IA?

Treinar um modelo é minimizar uma função de perda, e isso se faz com derivadas. A regra de atualização da **descida do gradiente** resume o curso:

$$
\theta_{k+1} = \theta_k - \eta \, \nabla L(\theta_k)
$$

onde $$L$$ é a função de perda e $$\eta$$ é a taxa de aprendizado. Ao final da disciplina você vai entender cada pedaço dessa expressão.
