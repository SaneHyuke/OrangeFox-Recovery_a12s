# OrangeFox Recovery R17.0 — Samsung Galaxy A12s (`a12s`)

Automação de compilação do **OrangeFox Recovery R17.0** para o **Samsung Galaxy A12s (SM-A127F · exynos850)**, utilizando o sync oficial do OrangeFox (`gitlab.com/OrangeFox/sync.git`) e o device tree [`SaneHyuke/android_device_samsung_a127x`](https://github.com/SaneHyuke/android_device_samsung_a127x.git).

## Estrutura Gerada

```text
.
├── .github/workflows/
│   ├── orangefox-r17-build.yml
│   └── release-checksum-audit.yml
├── device/samsung/a12s/
│   ├── AndroidProducts.mk
│   ├── BoardConfig.orangefox.mk
│   ├── fox_a12s.mk
│   └── vendorsetup.sh
└── scripts/
    └── convert-twrp-to-fox.sh
```

## Como Executar no GitHub

1. Envie todos os arquivos deste pacote para a branch `main` do seu repositório.
2. Na aba **Actions**, selecione **OrangeFox R17.0 Build (a12s · Android 12.1)** e clique em **Run workflow** (escolhendo o branch manifest `12.1`).
