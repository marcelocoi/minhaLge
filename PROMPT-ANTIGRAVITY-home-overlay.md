# Prompt para o Antigravity — overlay persistente do Home Flutter

Você está trabalhando no repositório `/home/marcelocoi/minhaLge`.

## Objetivo

Atualizar a documentação do repositório para registrar a personalização persistente da interface Home original de uma TV LG com webOS 10.3.2, mantendo o root e a interface oficial da LG.

Não instalar launcher alternativo, Glasshouse Home, Home Chooser ou qualquer substituto do aplicativo Home original.

## Descoberta técnica

- O Home é o aplicativo Flutter `com.webos.app.home`.
- Os assets originais ficam em:

  `/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/`

- A pasta `i18n` é um symlink para a partição de idiomas da LG:

  `/mnt/lg/wee/ui_l10n/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n`

- Montar apenas `pt.json` ou `pt_PT.json` não é confiável, pois o Flutter continua resolvendo o symlink original.
- O método funcional é criar um overlay completo da pasta `assets`, substituir `i18n` por um diretório real, copiar todos os idiomas originais e sobrescrever somente `pt.json` e `pt_PT.json`.
- O Home precisa ser encerrado e relançado depois da montagem para recarregar os assets.
- A montagem é volátil e precisa ser reaplicada pelo `webosbrew` em todo boot.

## Alteração realizada

A chave alterada foi:

```json
"Start a new experience with webOS.": "Bem vindo a TV de Marcelocoi"
```

As duas variantes usadas pelo Home devem conter o mesmo valor:

- `pt.json`
- `pt_PT.json`

## Procedimento a documentar

1. Confirmar root com `id` e confirmar que `/var/lib/webosbrew` existe.
2. Armazenar as traduções modificadas em uma área persistente, por exemplo:

   `/var/lib/webosbrew/custom/tv-home-pt.json`

   `/var/lib/webosbrew/custom/tv-home-pt_PT.json`

3. Criar um script persistente que:

   - aguarde o webOS concluir o boot;
   - desmonte overlays anteriores da pasta de assets, se existirem;
   - copie os assets originais para `/tmp/weboshome-merged` usando `cp -R --no-dereference`;
   - remova o symlink `i18n` da cópia;
   - crie uma pasta `i18n` real;
   - copie todos os JSONs originais de `/mnt/lg/wee/ui_l10n/.../i18n/`;
   - substitua `pt.json` e `pt_PT.json` pelas versões personalizadas;
   - faça `mount --bind /tmp/weboshome-merged "$ASSETS_DIR"`;
   - reinicie somente o processo Flutter `com.webos.app.home`;
   - abra novamente `com.webos.app.home` pelo Luna bus.

4. Registrar esse script em:

   `/var/lib/webosbrew/init.d/10-home-pt`

   O arquivo precisa ser executável e não pode ter extensão `.sh`, pois o `run-parts` do Homebrew pode ignorar nomes com ponto.

5. Validar após reinicialização:

```sh
id
mount | grep '/usr/palm/applications/com.webos.app.home/data/flutter_assets/assets'
grep -i -m1 'Start a new experience' \
  /usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n/pt.json
grep -i -m1 'Start a new experience' \
  /usr/palm/applications/com.webos.app.home/data/flutter_assets/assets/i18n/pt_PT.json
```

O resultado deve conter `uid=0(root)` e o texto personalizado nas duas traduções.

## Requisitos de segurança e reversão

- Não alterar a partição somente leitura original da LG.
- Não publicar IPs, MAC addresses, OTA IDs, chaves SSH, tokens ou credenciais.
- Não incluir arquivos privados da TV no repositório.
- A reversão deve remover o hook `10-home-pt`, desmontar o overlay e reiniciar o Home original.
- Preservar o Homebrew Channel apenas como mecanismo de persistência do root; não trocar a interface padrão da LG.

## Tarefa do Antigravity

1. Adicionar esta descoberta à documentação técnica do repositório.
2. Criar ou atualizar um script sanitizado e reversível para aplicar o overlay.
3. Adicionar uma seção de troubleshooting explicando por que montar arquivos individuais não funciona quando `i18n` é symlink.
4. Validar sintaxe dos scripts com `bash -n` ou `sh -n`.
5. Executar `git diff --check`.
6. Não fazer `git push`.
7. Antes de qualquer commit, mostrar os arquivos alterados e verificar novamente se não existem identificadores reais da TV.

## Referências técnicas

- https://github.com/mareklarek/webos10-homescreen-customization
- https://rorygallagher2024.github.io/glasshouse/IMPLEMENTATION/
- https://github.com/webosbrew/webos-homebrew-channel
