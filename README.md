# minhaLge

Guia comunitário para root, Homebrew e personalização de TVs LG com webOS. Este material documenta uma instalação real, mas foi sanitizado: não contém IPs, tokens, MAC addresses, senhas, nomes de rede ou identificadores exclusivos da TV.

> Use este projeto apenas na sua própria TV. Root e alterações de launcher podem causar perda de garantia, instabilidade ou necessidade de restauração.

## O que este guia cobre

- preparação do Developer Mode;
- identificação de modelo, firmware e OTA ID;
- verificação de compatibilidade no RootMy.TV;
- solução de conectividade entre computador e TV;
- instalação do ManifestBro e obtenção de root persistente;
- instalação e verificação do Homebrew Channel;
- instalação do Glasshouse;
- instalação do Home Chooser;
- criação de um wallpaper personalizado para a tela inicial;
- validação pós-reinício e reversão para o Home original da LG.

## Ferramentas e referências

- [OpenAI Codex](https://openai.com/codex/) — ferramenta usada para organizar, executar e verificar este procedimento.
- [RootMy.TV](https://rootmy.tv/) — consulta de compatibilidade e método de root.
- [ManifestBro](https://github.com/slatinsky/manifestbro) — ferramenta de root e instalação inicial.
- [webOS Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) — base para acesso root persistente e apps homebrew.
- [Glasshouse](https://github.com/rorygallagher2024/glasshouse) — painel local, launcher, wallpapers e administração.
- [Home Chooser](https://github.com/webosbrew/home-chooser) — escolha reversível do app que abre com Home.
- [webOS Dev Manager](https://github.com/webosbrew/dev-manager) — alternativa gráfica para instalar IPKs.

## Pré-requisitos

1. TV LG compatível com webOS e conectada à mesma rede local do computador.
2. Developer Mode instalado na TV e ativado.
3. Computador Linux, macOS ou Windows com terminal, `curl`, `nc`/Netcat e Python 3.
4. Backup das configurações importantes da TV.
5. Nenhum port-forwarding para a internet. As portas usadas devem ficar somente na LAN.

## Procedimento reproduzível

Defina as variáveis apenas no terminal local. Não as salve em arquivos versionados:

```bash
export TV_IP="IP_DA_TV"
export PC_IP="IP_DO_COMPUTADOR"
export MANIFESTBRO_DIR="$PWD/manifestbro"
```

### 1. Verificar a rede

Teste primeiro a rota básica:

```bash
ping -c 3 "$TV_IP"
nc -vz "$TV_IP" 23
```

Se o computador hospedar o ManifestBro, libere somente a porta TCP necessária para o IP da TV. Em sistemas com UFW:

```bash
sudo ufw allow from "$TV_IP" to any port 50000 proto tcp
sudo ufw status numbered
```

O endereço do computador deve estar acessível pela TV. O fato de os dois dispositivos estarem no mesmo bloco `192.168.x.x` não garante que o firewall permita conexões entre eles.

### 2. Conferir compatibilidade

Abra [RootMy.TV](https://rootmy.tv/) e confira o OTA ID e o firmware exibidos pela TV. Não substitua o firmware por tentativa e erro. Use apenas o método indicado para o modelo exato.

### 3. Executar o ManifestBro

Clone o projeto oficial e siga o README correspondente à versão atual:

```bash
git clone https://github.com/slatinsky/manifestbro.git
cd manifestbro
python3 launcher.py --local-ip "$PC_IP" --local-port 50000 --tv-ip "$TV_IP"
```

Durante o processo, a TV pode abrir o navegador e baixar o manifesto local. Aguarde o término e reinicie a TV quando a ferramenta solicitar.

### 4. Verificar root e Homebrew

Depois do reinício, confirme que o telnet root está acessível:

```bash
printf 'id\n[ -d /var/lib/webosbrew ] && echo HBC_PRESENT\n' \
  | timeout 8 nc "$TV_IP" 23
```

O resultado esperado contém `uid=0(root)` e `HBC_PRESENT`. Se a porta 23 estiver fechada, verifique se o Developer Mode foi removido pelo instalador e se a TV foi reiniciada.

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

Não publique a porta `8080` na internet.

### 6. Instalar Home Chooser

O Home Chooser pode ser instalado pela lista do Homebrew Channel ou pelo IPK da release oficial. O exemplo abaixo sempre deve apontar para uma release conferida no repositório oficial:

```bash
HC_VERSION="0.3.0" TV_IP="$TV_IP" ./scripts/install-home-chooser.sh
```

Confirme a instalação:

```bash
printf '[ -d /media/developer/apps/usr/palm/applications/org.webosbrew.homechooser ] && echo HOME_CHOOSER_PRESENT\n' \
  | timeout 8 nc "$TV_IP" 23
```

### 7. Personalizar a tela inicial

O Glasshouse Home aceita wallpapers próprios. O arquivo deste repositório, `assets/marcelocoi-home.svg`, é uma arte editável. Converta para JPEG antes do upload:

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

Ative o Glasshouse Home pelo painel. Se quiser que o botão Home use esse launcher, abra o Home Chooser na TV e selecione `Glasshouse Home`. Essa confirmação pela interface é a forma recomendada, pois mantém o retorno ao Home da LG simples.

## Contornos usados e por que funcionaram

### A TV não alcançava o servidor local

Sintoma: o navegador da TV não conseguia baixar o manifesto no computador, embora ambos estivessem no mesmo roteador.

Causa: o firewall do computador bloqueava conexões de entrada na porta TCP `50000`.

Correção:

```bash
sudo ufw allow from "$TV_IP" to any port 50000 proto tcp
```

Depois da regra, a TV respondeu HTTP 200 ao manifesto hospedado localmente. A regra é restrita ao IP da TV; não use `allow 50000/tcp` aberto para toda a rede sem necessidade.

### SSH de Developer Mode deixou de responder após o root

O Developer Mode pode ser removido pelo instalador do Homebrew/root. Nesse cenário, a porta SSH original pode fechar, enquanto o telnet root do Homebrew permanece disponível:

```bash
printf 'id\n' | timeout 8 nc "$TV_IP" 23
```

O Glasshouse foi implantado com `--telnet`, sem depender do SSH de Developer Mode.

### Instalação inicial do Homebrew falhou por caminho temporário

O instalador foi ajustado para usar `/media/internal/downloads` como área de transferência persistente em vez de um caminho temporário específico do navegador. Isso evitou que o script de autoroot fosse removido antes da etapa de instalação do Homebrew.

Ao adaptar esse contorno, mantenha os arquivos temporários em uma pasta controlada, remova-os ao final e nunca publique dumps ou logs que contenham IPs, tokens ou respostas da TV.

## Verificação pós-instalação

```bash
curl -fsS "http://$TV_IP:8080/" >/dev/null && echo GLASSHOUSE_HTTP_OK

printf 'id\n[ -f /var/lib/tvweb/tvweb.js ] && echo GLASSHOUSE_PRESENT\n[ -f /var/lib/webosbrew/init.d/50-tvweb ] && echo GLASSHOUSE_PERSIST\n' \
  | timeout 8 nc "$TV_IP" 23
```

Resultado esperado:

- `uid=0(root)`;
- `GLASSHOUSE_PRESENT`;
- `GLASSHOUSE_PERSIST`;
- resposta HTTP 200 no painel;
- Home Chooser instalado;
- wallpaper selecionado como `own`.

## Reversão

1. Abra o Home Chooser e escolha `LG Home`.
2. No Glasshouse, desative o Glasshouse Home se não quiser mais usá-lo.
3. Remova o wallpaper próprio pelo painel.
4. Para remover o Glasshouse, use o procedimento de uninstall da documentação oficial; não apague arquivos de serviço manualmente.
5. Para retirar o Home Chooser, desinstale-o pelo Homebrew Channel ou pelo gerenciador de apps.

## Privacidade e segurança

- Não publique IPs de rede doméstica, MAC addresses, OTA IDs, tokens, senhas, QR codes, logs crus ou arquivos baixados da TV.
- Use placeholders como `IP_DA_TV`, `IP_DO_COMPUTADOR` e `SEU_TOKEN` em exemplos.
- Nunca encaminhe as portas `23`, `8080`, `50000` ou `9998` para a internet.
- Faça revisão de `git diff --cached` antes de cada commit.
- Se um segredo foi publicado, considere-o comprometido e troque-o; apagar o arquivo em um commit posterior não remove o segredo do histórico.

## Licença

Este guia é distribuído sob a licença MIT. As ferramentas externas permanecem sob as licenças de seus respectivos autores.
