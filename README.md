# Linux Setup 

Este repositório documenta e automatiza **meu ambiente Linux completo**, focado em:

* 🧠 **Análise quantitativa e ciência de dados** (Python, Spyder, Plotly)
* 🖥️ **Produtividade extrema** com i3wm
* 🧪 Ambientes Python **reprodutíveis** (micromamba / conda)
* 🎛️ Setup minimalista, leve e versionado

O objetivo é permitir que **qualquer nova máquina ou distro compatível** seja configurada de forma previsível, rápida e sem retrabalho.

---

## 🏗️ Filosofia do Setup

* **Reprodutibilidade > Customização ad-hoc**
* **Configuração declarativa sempre que possível**
* Separação clara entre:

  * Sistema operacional
  * Window Manager / UI
  * Ambientes Python
  * Scripts utilitários
* Nenhuma dependência oculta ou manual não documentada

---

## 🖥️ Stack Principal

### Sistema

* **Distro base**: Debian (12+)
* **Window Manager**: i3wm (4.20.x)
* **Terminal**: Kitty
* **Compositor**: Picom (configuração leve)
* **Barra de status**: Polybar

### Desenvolvimento & Quant

* **Python**: micromamba / conda
* **IDE**: Spyder
* **Principais libs**:

  * numpy, pandas, scipy
  * matplotlib, plotly
  * scikit-learn
  * statsmodels

---

## 📁 Estrutura do Repositório

```text
linux-setup/
├── apt/              # Pacotes do sistema (APT)
│   └── packages.txt
├── micromamba/       # Ambientes Python
│   └── env.yml
├── i3/               # Configuração do i3wm
│   ├── config
│   └── scripts/
├── picom/            # Compositor
│   └── picom.conf
├── polybar/          # Barra de status
│   └── config.ini
├── kitty/            # Terminal
│   └── kitty.conf
├── scripts/          # Scripts utilitários
│   └── bootstrap.sh
└── README.md
```

---

## 🚀 Instalação Rápida (Nova Máquina)

> ⚠️ Este processo **não sobrescreve arquivos automaticamente** sem backup.

### 1️⃣ Clonar o repositório

```bash
git clone git@github.com:Edu-Moreira/linux-setup.git
cd linux-setup
```

### 2️⃣ Instalar pacotes do sistema

```bash
sudo apt update
xargs -a apt/packages.txt sudo apt install -y
```

### 3️⃣ Configurar ambientes Python

```bash
micromamba create -f micromamba/env.yml
```

### 4️⃣ Copiar configurações (dotfiles)

```bash
cp -r i3 picom polybar kitty ~/.config/
```

---

## 🧪 Ambientes Python

Os ambientes são definidos de forma **declarativa** via `env.yml`, garantindo:

* Mesmas versões de bibliotecas
* Compatibilidade entre máquinas
* Facilidade de atualização

```bash
micromamba activate quant
spyder
```

---

## 🧩 i3wm — Princípios de Layout

* Workspaces semânticos
* Scripts de layout determinísticos
* Suporte explícito a multi-monitor
* Foco em teclado (zero dependência de mouse)

Toda alteração no comportamento do i3 **deve** ser versionada neste repositório.

---

## 🔄 Backup e Migração

Este repositório é a **fonte única da verdade** do ambiente.

Para migrar:

1. Clone
2. Instale dependências
3. Copie configs
4. Ative envs

Sem ajustes manuais.

---

## 🛠️ Roadmap

* [ ] Bootstrap 1‑comando
* [ ] Detecção automática de distro
* [ ] Perfil notebook vs desktop
* [ ] Scripts de health‑check do sistema

---

## 📜 Licença

Uso pessoal e educacional.

---

## ✍️ Autor

**Eduardo Moreira**
Quant • Python • Linux • i3wm
