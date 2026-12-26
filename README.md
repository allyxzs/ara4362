# 🏆 ARA 4362 · Chronicler · Film Festivals

[![CI](https://github.com/allyxzs/ara4362/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4362/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4362/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4362/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4362/)

## About
A local-first, trilingual screen agent for **Film Festivals** in the **Chronicler** role. Run the day: timeline, welcome and plan B.

- 🏆 Submission deadlines
- 🏆 Screening schedule
- 🏆 Q&A notes
- 🏆 Award picks

## Screenshot
![ARA 4362 screenshot](docs/screenshot.png)

## Demo
![ARA 4362 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: it does not download or redistribute protected works.

## Development
Crystal is the primary language: the tested core lives in `src/ara4362.cr` with specs in `spec/ara4362_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
