<div align="center">

![minhaLge — Guia sanitizado para LG webOS](assets/banner.svg)

<p>
  <a href="https://github.com/marcelocoi/minhaLge/actions/workflows/ci.yml">
    <img src="https://github.com/marcelocoi/minhaLge/actions/workflows/ci.yml/badge.svg" alt="Quality & Privacy CI">
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-31d7ff.svg?style=flat" alt="License: MIT">
  </a>
  <img src="https://img.shields.io/badge/Plataforma-LG%20webOS-0d253d.svg?style=flat" alt="Plataforma: LG webOS">
  <img src="https://img.shields.io/badge/Scripts-Bash-1f6feb.svg?style=flat" alt="Scripts: Bash">
  <img src="https://img.shields.io/badge/Dados-100%25%20Sanitizado-2ea043.svg?style=flat" alt="100% Sanitizado">
</p>

<p>
  <strong>🇧🇷 Português</strong> •
  <a href="README.en.md">🇺🇸 English</a>
</p>

<p>
  <a href="#evidências-reais">Evidências</a> •
  <a href="#fluxo-técnico">Fluxo Técnico</a> •
  <a href="#ferramentas-e-referências">Ferramentas</a> •
  <a href="#instalação-independente-do-amazoff">AmazOff</a> •
  <a href="#procedimento-reproduzível">Procedimento</a> •
  <a href="#contornos-usados-e-por-que-funcionaram">Contornos</a> •
  <a href="#scripts-auxiliares">Scripts</a> •
  <a href="#reversão">Reversão</a> •
  <a href="#privacidade-e-segurança">Segurança</a>
</p>

</div>

---

Guia comunitário para **root persistente**, **Homebrew Channel**, **Glasshouse** e **personalização reversível** em TVs LG com webOS. Este repositório documenta uma instalação real ponta a ponta, totalmente sanitizada: não contém IPs reais, tokens, MAC addresses, OTA IDs, senhas, nomes de rede, metadados EXIF/GPS ou identificadores exclusivos da TV.

> [!WARNING]
> Use este projeto apenas na sua própria TV e exclusivamente em rede local (LAN). Root e alterações de launcher podem causar perda de garantia, instabilidade ou necessidade de restauração de fábrica.

## O que este guia cobre

- Preparação do **Developer Mode** e conferência de compatibilidade no **RootMy.TV**;
- Solução de conectividade e regras de firewall restritas por IP entre computador e TV;
- Execução do **ManifestBro** com obtenção de **root persistente** e instalação do **Homebrew Channel**;
- Deploy do **Glasshouse** via telnet root (fallback quando o SSH do Developer Mode é removido);
- Instalação reversível do **Home Chooser** e personalização da tela inicial com wallpaper próprio;
- Validação pós-reinício sem alteração de estado e procedimento completo de reversão ao **LG Home**.

## Evidências reais

Capturas da instalação real na TV após sanitização visual e remoção completa de metadados EXIF/GPS:

| Root via ManifestBro (`We are ROOT!`) | Painel pós-root (`LG App Update Blocker`) |
| :---: | :---: |
| ![Execução do ManifestBro obtendo acesso root na TV LG webOS](assets/screenshots/manifestbro-root.jpg) | ![Interface LG App Update Blocker com 26 domínios de atualização bloqueados](assets/screenshots/update-blocker.jpg) |
| *Instalação do Homebrew Channel usando `/media/internal/downloads` com confirmação `We are ROOT!`.* | *Bloqueio de domínios de atualização e gestão local pós-root sem exposição à internet.* |

| Home Flutter com texto personalizado (`com.webos.app.home`) | Screensaver personalizado |
| :---: | :---: |
| ![Tela inicial oficial da LG com texto personalizado](assets/screenshots/novo-texto-home.jpg) | ![Screensaver diferente aplicado após o root](assets/screenshots/screensaver-custom.jpg) |
| *Overlay persistente de `i18n` mantendo a interface oficial da LG.* | *Personalização visual complementar com screensaver.* |

| AmazOff em execução |
| :---: |
| ![AmazOff com serviço em execução e Autostart configurado](assets/screenshots/amazoff.jpg) |
| *AmazOff Patcher com o serviço em execução e opções de reversão visíveis.* |

| Evidência real |
| :---: |
| ![Evidência real](assets/screenshots/IMG_0506.jpg) |

<details>
<summary>Visualizar wallpaper editável incluído no repositório (<code>assets/marcelocoi-home.svg</code>)</summary>
<br>

![Wallpaper personalizado editável para o Glasshouse Home](assets/marcelocoi-home.svg)

</details>

## Fluxo técnico

```mermaid
flowchart LR
  A["Etapa 1 · Rede & UFW<br/>TCP 50000 (LAN)"] --> B["Etapa 2 · Compatibilidade<br/>RootMy.TV"]
  B --> C["Etapa 3 · Root & Homebrew<br/>ManifestBro"]
  C --> D["Etapa 4 · Telnet Root<br/>Porta 23 · uid=0"]
  D --> E["Etapa 5 · Deploy Glasshouse<br/>Porta 8080 (LAN)"]
  E --> F["Etapa 6 · Home Chooser<br/>Wallpaper & Reversão"]
  F --> G["Etapa 7 · Pós-reboot<br/>./scripts/verify-tv.sh"]
```

## Estrutura do repositório

```text
minhaLge/
├── .github/
│   ├── ISSUE_TEMPLATE/          # Formulários YAML de bug e relato de compatibilidade
│   ├── PULL_REQUEST_TEMPLATE.md # Checklist de revisão e sanitização
│   └── workflows/ci.yml         # CI: bash -n, ShellCheck, higiene e bloqueio de EXIF/segredos
├── assets/
│   ├── banner.svg               # Banner vetorial do repositório
│   ├── marcelocoi-home.svg      # Wallpaper editável para o Glasshouse Home
│   └── screenshots/             # Evidências reais sanitizadas (sem EXIF/GPS)
├── docs/
│   ├── AMAZOFF.md                # Instalação independente do AmazOff
│   └── DIAGNOSTICO.md            # Diagnóstico detalhado e histórico técnico da instalação
├── scripts/
│   ├── serve-manifestbro.sh     # Servidor HTTP local na LAN para o ManifestBro
│   ├── install-home-chooser.sh  # Instalação do Home Chooser via telnet root
│   └── verify-tv.sh             # Verificação pós-instalação somente leitura
├── .env.example                 # Modelo de variáveis locais (nunca versionar .env)
├── CHANGELOG.md                 # Histórico de versões (Keep a Changelog)
├── CODE_OF_CONDUCT.md           # Código de conduta da comunidade
├── CONTRIBUTING.md              # Guia de contribuição e checklist de sanitização
├── LICENSE                      # Licença MIT
└── SECURITY.md                  # Política de segurança e escopo LAN-only
```

## Ferramentas e referências

| Ferramenta | Função no procedimento | Referência oficial |
| :--- | :--- | :--- |
| **OpenAI Codex** | Organização, execução e verificação do procedimento | [openai.com/codex](https://openai.com/codex/) |
| **RootMy.TV** | Consulta oficial de compatibilidade e método de root | [rootmy.tv](https://rootmy.tv/) |
| **ManifestBro** | Exploit de root e instalação inicial do Homebrew | [slatinsky/manifestbro](https://github.com/slatinsky/manifestbro) |
| **webOS Homebrew Channel** | Base de acesso root persistente e apps homebrew | [webosbrew/webos-homebrew-channel](https://github.com/webosbrew/webos-homebrew-channel) |
| **Glasshouse** | Painel local, launcher, wallpapers e administração | [rorygallagher2024/glasshouse](https://github.com/rorygallagher2024/glasshouse) |
| **Home Chooser** | Seleção reversível do aplicativo aberto pelo botão Home | [webosbrew/home-chooser](https://github.com/webosbrew/home-chooser) |
| **webOS Dev Manager** | Alternativa gráfica para instalar pacotes `.ipk` | [webosbrew/dev-manager](https://github.com/webosbrew/dev-manager) |
| **AmazOff** | Patcher opcional do aplicativo oficial Amazon Prime Video | [azoffshowy/AmazOff](https://github.com/azoffshowy/AmazOff) |
| **webos10-homescreen-customization** | Referência de personalização do Home no webOS 10 | [mareklarek/webos10-homescreen-customization](https://github.com/mareklarek/webos10-homescreen-customization) |
| **Glasshouse Implementation** | Notas de arquitetura e implementação | [rorygallagher2024.github.io/glasshouse](https://rorygallagher2024.github.io/glasshouse/IMPLEMENTATION/) |

## Instalação independente do AmazOff

Quer instalar somente o AmazOff? Siga diretamente o guia [docs/AMAZOFF.md](docs/AMAZOFF.md). Ele começa pelos pré-requisitos de root/Homebrew Channel, oferece instalação pelo Homebrew Channel ou por IPK oficial, validação e reversão, sem exigir Glasshouse, Home Chooser ou o overlay do Home.

## Pré-requisitos

- TV LG compatível com webOS conectada à **mesma rede local (LAN)** do computador;
- **Developer Mode** instalado e ativado na TV;
- Computador Linux, macOS ou Windows com terminal, `curl`, `nc` (Netcat) e Python 3;
- Backup prévio das configurações importantes da TV;
- **Nenhum port-forwarding** para a internet: todas as portas usadas devem permanecer restritas à LAN.

## Procedimento reproduzível

Defina as variáveis apenas no terminal local. Nunca salve valores reais em arquivos versionados (veja [.env.example](.env.example)):

```bash
export TV_IP="IP_DA_TV"
export PC_IP="IP_DO_COMPUTADOR"
export MANIFESTBRO_DIR="$PWD/manifestbro"
```

### 1. Verificar a rede

Teste primeiro a rota básica entre o computador e a TV:

```bash
ping -c 3 "$TV_IP"
nc -vz "$TV_IP" 23
```

Se o computador hospedar o ManifestBro, libere somente a porta TCP necessária para o IP da TV. Em sistemas com UFW:

```bash
sudo ufw allow from "$TV_IP" to any port 50000 proto tcp
sudo ufw status numbered
```

> [!TIP]
> Estar no mesmo bloco `192.168.x.x` não garante conectividade bidirecional: firewalls locais, isolamento de clientes Wi-Fi ou redes de visitantes costumam bloquear conexões de entrada vindas da TV.

### 2. Conferir compatibilidade

Abra o [RootMy.TV](https://rootmy.tv/) e confira o OTA ID e o firmware exibidos pela TV. Não substitua o firmware por tentativa e erro — use apenas o método indicado para o modelo exato.

### 3. Executar o ManifestBro

Clone o projeto oficial e siga o README correspondente à versão atual:

```bash
git clone https://github.com/slatinsky/manifestbro.git
cd manifestbro
python3 launcher.py --local-ip "$PC_IP" --local-port 50000 --tv-ip "$TV_IP"
```

Durante o processo, a TV pode abrir o navegador e baixar o manifesto local. Aguarde a conclusão e reinicie a TV quando a ferramenta solicitar.

### 4. Verificar root e Homebrew

Depois do reinício, confirme que o telnet root está acessível:

```bash
printf 'id\n[ -d /var/lib/webosbrew ] && echo HBC_PRESENT\n' \
  | timeout 8 nc "$TV_IP" 23
```

O resultado esperado contém `uid=0(root)` e `HBC_PRESENT`. Se a porta `23` estiver fechada, verifique se o Developer Mode foi removido pelo instalador e se a TV foi reiniciada completamente.

### 5. Instalar Glasshouse

Use o script oficial do Glasshouse. A opção `--telnet` é útil quando o SSH de Developer Mode já não está disponível, mas o telnet root do Homebrew está ativo:

```bash
git clone https://github.com/rorygallagher2024/glasshouse.git
cd glasshouse
bash server/deploy.sh "$TV_IP" --telnet --app
```

Valide o painel na rede local:

```bash
curl -I --connect-timeout 5 "http://$TV_IP:8080/"
```

> [!CAUTION]
> Nunca publique a porta `8080` (nem `23`, `50000` ou `9998`) na internet. O painel foi projetado exclusivamente para uso em rede local confiável.

### 6. Instalar Home Chooser

O Home Chooser pode ser instalado pela lista do Homebrew Channel ou pelo IPK da release oficial. O comando abaixo deve sempre apontar para uma release verificada no repositório oficial:

```bash
HC_VERSION="0.3.0" TV_IP="$TV_IP" ./scripts/install-home-chooser.sh
```

Confirme a instalação:

```bash
printf '[ -d /media/developer/apps/usr/palm/applications/org.webosbrew.homechooser ] && echo HOME_CHOOSER_PRESENT\n' \
  | timeout 8 nc "$TV_IP" 23
```

### 7. Personalizar a tela inicial

O Glasshouse Home aceita wallpapers próprios. O arquivo [assets/marcelocoi-home.svg](assets/marcelocoi-home.svg) é uma arte editável. Converta para JPEG antes do upload:

```bash
convert assets/marcelocoi-home.svg -quality 92 /tmp/marcelocoi-home.jpg

for slot in morning afternoon evening night; do
  curl --fail -X POST -H 'Content-Type: image/jpeg' \
    --data-binary @/tmp/marcelocoi-home.jpg \
    "http://$TV_IP:8080/api/home/wallpapers/upload?slot=$slot"
done

curl --fail -X POST -H 'Content-Type: application/json' \
  --data '{"choose":"own"}' \
  "http://$TV_IP:8080/api/home/wallpapers"
```

Ative o Glasshouse Home pelo painel. Para associar o botão **Home** a esse launcher, abra o **Home Chooser** na TV e selecione `Glasshouse Home`. Essa confirmação pela interface mantém o retorno ao Home nativo da LG simples e seguro.

### 8. Overlay persistente do Home Flutter original (sem trocar o launcher)

Em TVs com **webOS 10.3.2**, o aplicativo Home oficial (`com.webos.app.home`) é um app Flutter cujos assets ficam em `/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/`. A subpasta `i18n` é um symlink para `/mnt/lg/wee/ui_l10n/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n`.

Para personalizar textos da interface oficial da LG mantendo o root e **sem instalar launcher alternativo, Glasshouse Home ou Home Chooser**:

1. Confirme `id` (`uid=0(root)`) e a presença de `/var/lib/webosbrew`.
2. Salve as traduções modificadas (`"Start a new experience with webOS.": "Bem vindo a TV de Marcelocoi"`) em área persistente:
   - `/var/lib/webosbrew/custom/tv-home-pt.json`
   - `/var/lib/webosbrew/custom/tv-home-pt_PT.json`
3. Registre o hook executável em `/var/lib/webosbrew/init.d/10-home-pt` (**sem extensão `.sh`**, pois o `run-parts` do Homebrew pode ignorar arquivos com ponto).
4. O script aguarda o boot, desmonta overlays anteriores se existirem, copia os assets para `/tmp/weboshome-merged` com `cp -R --no-dereference`, remove o symlink `i18n`, cria um diretório `i18n` real com todos os JSONs originais, sobrescreve `pt.json` e `pt_PT.json`, executa `mount --bind /tmp/weboshome-merged "$ASSETS_DIR"`, encerra `com.webos.app.home` e o relança via Luna bus.

Você pode aplicar automaticamente com o script sanitizado:

```bash
TV_IP="$TV_IP" ./scripts/apply-home-overlay.sh
```

Validação pós-reinício:

```bash
id
mount | grep '/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets'
grep -i -m1 'Start a new experience' \
  /usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n/pt.json
grep -i -m1 'Start a new experience' \
  /usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n/pt_PT.json
```

## Contornos usados e por que funcionaram

Veja o relato técnico completo em [docs/DIAGNOSTICO.md](docs/DIAGNOSTICO.md).

### Troubleshooting: por que montar arquivos individuais não funciona quando `i18n` é symlink

Montar apenas `pt.json` ou `pt_PT.json` diretamente não é confiável porque `i18n` é um symlink para a partição de idiomas (`/mnt/lg/wee/ui_l10n/.../i18n`) e o Flutter continua resolvendo o symlink original. A solução funcional é criar um overlay completo da pasta `assets` em `/tmp/weboshome-merged`, substituir o symlink `i18n` por um diretório real contendo todos os idiomas originais, sobrescrever apenas `pt.json` e `pt_PT.json`, aplicar `mount --bind` na pasta `assets` e reiniciar o processo `com.webos.app.home` para recarregar os assets. Como a montagem é volátil, o hook `/var/lib/webosbrew/init.d/10-home-pt` reaplica o overlay a cada boot sem alterar a partição somente leitura da LG.

### A TV não alcançava o servidor local

- **Sintoma**: o navegador da TV não conseguia baixar o manifesto no computador, embora ambos estivessem no mesmo roteador.
- **Causa**: o firewall do computador bloqueava conexões de entrada na porta TCP `50000`.
- **Correção**:

```bash
sudo ufw allow from "$TV_IP" to any port 50000 proto tcp
```

Depois da regra, a TV respondeu HTTP 200 ao manifesto hospedado localmente. A regra permanece restrita ao IP da TV; evite `allow 50000/tcp` aberto para toda a rede sem necessidade.

### SSH de Developer Mode deixou de responder após o root

O Developer Mode pode ser removido pelo instalador do Homebrew/root. Nesse cenário, a porta SSH original pode fechar, enquanto o telnet root do Homebrew permanece disponível:

```bash
printf 'id\n' | timeout 8 nc "$TV_IP" 23
```

O Glasshouse foi implantado com `--telnet`, sem depender do SSH de Developer Mode.

### Instalação inicial do Homebrew falhou por caminho temporário

O instalador foi ajustado para usar `/media/internal/downloads` como área de transferência persistente em vez de um caminho temporário específico do navegador. Isso evitou que o script de autoroot fosse removido antes da etapa de instalação do Homebrew.

> [!IMPORTANT]
> Ao adaptar esse contorno, mantenha os arquivos temporários em uma pasta controlada, remova-os ao final e nunca publique dumps ou logs que contenham IPs, tokens ou respostas da TV.

## Scripts auxiliares

| Script | Variáveis | Descrição | Altera a TV? |
| :--- | :--- | :--- | :---: |
| [`scripts/serve-manifestbro.sh`](scripts/serve-manifestbro.sh) | `MANIFESTBRO_DIR`, `LOCAL_PORT` (`50000`) | Hospeda o `webroot` do ManifestBro localmente via Python HTTP server | Não |
| [`scripts/install-home-chooser.sh`](scripts/install-home-chooser.sh) | `TV_IP`, `HC_VERSION` (`0.3.0`) | Baixa a release oficial do Home Chooser em `/media/internal/downloads`, instala via `luna-send` e limpa o `.ipk` | Sim |
| [`scripts/verify-tv.sh`](scripts/verify-tv.sh) | `TV_IP` | Valida conectividade (`ping`), acesso root/Homebrew (`nc :23`) e resposta HTTP do Glasshouse (`:8080`) | Não |
| [`scripts/apply-home-overlay.sh`](scripts/apply-home-overlay.sh) | `TV_IP`, `HOME_GREETING` | Aplica (ou reverte com `--revert`) o overlay persistente de `i18n` no Home Flutter oficial | Sim |

O AmazOff não possui script de download neste repositório: use o [guia independente](docs/AMAZOFF.md) e baixe o IPK somente das fontes oficiais indicadas nele.

## Verificação pós-instalação

Você pode executar o script automatizado somente leitura:

```bash
TV_IP="$TV_IP" ./scripts/verify-tv.sh
```

Ou validar manualmente cada componente após um reinício real da TV:

```bash
curl -fsS "http://$TV_IP:8080/" >/dev/null && echo GLASSHOUSE_HTTP_OK

printf 'id\n[ -f /var/lib/tvweb/tvweb.js ] && echo GLASSHOUSE_PRESENT\n[ -f /var/lib/webosbrew/init.d/50-tvweb ] && echo GLASSHOUSE_PERSIST\n' \
  | timeout 8 nc "$TV_IP" 23
```

**Resultado esperado:**

- `uid=0(root)`;
- `GLASSHOUSE_PRESENT`;
- `GLASSHOUSE_PERSIST`;
- resposta HTTP `200` no painel local;
- Home Chooser instalado;
- wallpaper selecionado como `own`.

## Reversão

1. Abra o **Home Chooser** na TV e escolha `LG Home`.
2. No **Glasshouse**, desative o Glasshouse Home caso não queira mais utilizá-lo.
3. Remova o wallpaper próprio diretamente pelo painel.
4. Para remover o Glasshouse, siga o procedimento oficial de desinstalação da documentação do projeto — não apague arquivos de serviço manualmente.
5. Para remover o Home Chooser, desinstale-o pelo Homebrew Channel ou pelo gerenciador de aplicativos.
6. Para reverter o overlay do Home Flutter oficial, remova o hook `/var/lib/webosbrew/init.d/10-home-pt`, desmonte o overlay e reinicie `com.webos.app.home` (ou execute `TV_IP="$TV_IP" ./scripts/apply-home-overlay.sh --revert`).

## Privacidade e segurança

- Não publique IPs de rede doméstica, MAC addresses, OTA IDs, tokens, senhas, QR codes, logs crus, metadados EXIF/GPS ou arquivos baixados da TV.
- Use sempre placeholders como `IP_DA_TV`, `IP_DO_COMPUTADOR` e `SEU_TOKEN` em exemplos e issues.
- Nunca encaminhe as portas `23`, `8080`, `50000` ou `9998` para a internet.
- Revise `git diff --cached` e rode `bash -n scripts/*.sh` antes de cada commit — o workflow de [CI](.github/workflows/ci.yml) valida automaticamente sintaxe, linting e padrões sensíveis.
- Se um segredo for publicado por engano, considere-o comprometido e revogue/troque imediatamente; apagar o arquivo em um commit posterior não remove o dado do histórico.

Consulte [SECURITY.md](SECURITY.md) para detalhes adicionais.

## Contribuição e licença

Contribuições, relatos sanitizados de compatibilidade e melhorias na documentação são bem-vindos! Leia [CONTRIBUTING.md](CONTRIBUTING.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) e o histórico em [CHANGELOG.md](CHANGELOG.md).

Este projeto é distribuído sob a licença **MIT** — veja [LICENSE](LICENSE). As ferramentas externas citadas permanecem sob as licenças de seus respectivos autores.

## Autor
Mantido por **[COI Engenharia](https://coiengenharia.com.br)** • Instagram: [@eng.marcelocoi](https://www.instagram.com/eng.marcelocoi/)
