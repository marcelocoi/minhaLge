# Diagnóstico e histórico técnico

<p>
  <strong>🇧🇷 Português</strong> •
  <a href="DIAGNOSTICO.en.md">🇺🇸 English</a>
</p>

Este documento registra as descobertas, causas raiz e evidências sanitizadas obtidas durante a execução real do procedimento descrito no [README.md](../README.md).

## Estado inicial

A TV já possuía o **Developer Mode** instalado e autenticado. O computador e a TV compartilhavam a mesma rede local, porém o navegador da TV não conseguia alcançar o manifesto hospedado localmente no computador.

## Resumo técnico das descobertas

| Etapa | Observação | Decisão aplicada |
| :--- | :--- | :--- |
| Compatibilidade | Verificação exige OTA ID e versão de firmware exibidos na TV | Consulta no RootMy.TV indicou **ManifestBro** para o firmware testado |
| Conectividade LAN | Navegador da TV expirava ao buscar manifesto na porta `50000` | Regra UFW liberando TCP `50000` restrita ao IP da TV |
| Transporte pós-root | Developer Mode (e SSH associado) pode ser removido pelo root | Deploy do Glasshouse executado via `--telnet` (porta `23` do Homebrew) |
| Área temporária | Caminho temporário do navegador era limpo entre etapas | Uso de `/media/internal/downloads` com limpeza ao final |
| Tipo de painel | TV equipada com painel LCD | Recursos exclusivos de OLED mantidos desativados |
| Home Flutter (webOS 10.3.2) | `i18n` é symlink para `/mnt/lg/wee/ui_l10n/.../i18n` | Overlay completo de `assets` em `/tmp/weboshome-merged` via `/var/lib/webosbrew/init.d/10-home-pt` |

## Evidências de validação pós-reinício

Após reboot real da TV, todos os itens abaixo foram confirmados:

```text
uid=0(root) gid=0(root)
/var/lib/webosbrew existe
/var/lib/webosbrew/init.d/startup.sh existe
Glasshouse responde HTTP 200 na porta 8080
Glasshouse possui hook persistente de boot
Home Chooser possui aplicativo e serviço instalados
```

Capturas sanitizadas (sem metadados EXIF/GPS e com OTA ID ocultado):

- [Evidência do root via ManifestBro](../assets/screenshots/manifestbro-root.jpg)
- [Evidência do painel LG App Update Blocker](../assets/screenshots/update-blocker.jpg)
- [Evidência do texto personalizado no Home Flutter](../assets/screenshots/novo-texto-home.jpg)
- [Evidência do screensaver personalizado](../assets/screenshots/screensaver-custom.jpg)

## Problemas encontrados e resolução

### 1. Firewall local bloqueando a TV

- **Sintoma**: o servidor HTTP temporário respondia normalmente no computador, mas o navegador da TV expirava ao baixar o manifesto.
- **Causa**: o firewall local (UFW) bloqueava conexões de entrada na porta TCP `50000`.
- **Solução**: liberação específica da porta `50000/tcp` apenas para o endereço local da TV. Essa é uma causa recorrente quando ambos os dispositivos estão no mesmo roteador, mas há firewall local, isolamento de clientes (AP isolation) ou rede Wi-Fi de visitantes.

### 2. Troca de transporte (SSH → Telnet root)

- **Sintoma**: após o root, a porta SSH do Developer Mode parou de responder.
- **Causa**: o processo de instalação do Homebrew pode remover o aplicativo Developer Mode.
- **Solução**: utilização do transporte `--telnet` do Homebrew Channel (porta `23` na LAN) para implantar o Glasshouse e instalar o Home Chooser.

### 3. Caminhos temporários voláteis

- **Sintoma**: o instalador inicial do Homebrew falhava antes de completar todas as etapas.
- **Causa**: arquivos gravados na área temporária do navegador podiam ser removidos antes da etapa seguinte.
- **Solução**: execução a partir de `/media/internal/downloads`, com remoção dos artefatos temporários ao concluir.

## Lições para novos relatos

1. Registre apenas resultados, versões e contornos — nunca publique identificadores únicos, IPs reais ou metadados EXIF/GPS.
2. Valide a conectividade bidirecional na LAN antes de alterar a TV.
3. Mantenha o retorno ao **LG Home** sempre documentado e testado.
4. Confirme a persistência somente após um reinício completo da TV.
5. Nunca confunda "porta acessível na LAN" com "serviço seguro para exposição na internet".
