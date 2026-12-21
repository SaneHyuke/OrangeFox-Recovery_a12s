# OrangeFox Recovery — Samsung Galaxy (`a12s` / `m12` / `a21s`)

Automação de compilação do **OrangeFox Recovery** para o **Samsung Galaxy A12s (SM-A127F), M12 (SM-M127F) e A21s (SM-A217F)** — todos Exynos 850 (`universal3830`) —, utilizando o sync oficial do OrangeFox (`gitlab.com/OrangeFox/sync.git`, manifests `fox_14.1`/`fox_12.1`) e device trees TWRP (fork `SaneHyuke/android_device_samsung_a127x` para o A12s; `twrpdtgen/android_device_samsung_m12` e `twrpdtgen/android_device_samsung_a21s` para M12/A21s).

## Estrutura Gerada

```text
.
├── .github/workflows/
│   ├── orangefox-recovery-builder.yml
│   └── release-checksum-audit.yml
└── device/samsung/
    ├── a12s/   (Galaxy A12s SM-A127F)
    ├── m12/    (Galaxy M12 SM-M127F)
    └── a21s/   (Galaxy A21s SM-A217F)
        └── AndroidProducts.mk, BoardConfig.orangefox.mk, fox_<codename>.mk, vendorsetup.sh
└── scripts/
    └── convert-twrp-to-fox.sh
```

## Como Executar no GitHub

1. Envie todos os arquivos deste pacote para a branch `main` do seu repositório.
2. Na aba **Actions**, selecione **OrangeFox Recovery Builder** e clique em **Run workflow**: escolha `device_codename` (`a12s` padrão, `m12` ou `a21s` — trees TWRP do `twrpdtgen`) e o manifest (padrão `fox_14.1`; `fox_12.1` também disponível).
