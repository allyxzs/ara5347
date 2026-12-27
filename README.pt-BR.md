# 💬 ARA 5347 · Cronista · Comunicação Não Violenta

[![CI](https://github.com/allyxzs/ara5347/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5347/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5347/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5347/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5347/)

## Sobre
Agent local-first e trilíngue para **Comunicação Não Violenta** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- 💬 Primeiros passos em comunicação não violenta
- 💬 Rotina de comunicação não violenta
- 💬 Erros comuns em comunicação não violenta
- 💬 Revisão de comunicação não violenta

## Print
![ARA 5347 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5347 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Conteúdo educativo de bem-estar: não faz diagnóstico e não substitui terapia nem acompanhamento profissional. Em crise, procure ajuda profissional ou de emergência.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5347.cr` with specs in `spec/ara5347_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
