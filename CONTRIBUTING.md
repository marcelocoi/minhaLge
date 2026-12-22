# Contribuindo com o minhaLge

Obrigado pelo interesse em melhorar este guia! Antes de abrir uma issue ou enviar um Pull Request, leia as diretrizes abaixo e o nosso [Código de Conduta](CODE_OF_CONDUCT.md).

## Como contribuir

- **Relatos de compatibilidade**: use o formulário de *Relato de compatibilidade* nas Issues para documentar gerações de TV, versões de webOS e contornos testados após reboot real.
- **Correções de documentação ou scripts**: abra um Pull Request com mudanças focadas, claras e reversíveis.
- **Evidências visuais**: converta fotos para JPEG/WebP otimizado e **remova todos os metadados EXIF/GPS** antes de commitar (`exiftool -all= arquivo.jpg` ou ImageMagick `-strip`).

## Regras obrigatórias de privacidade

1. Use placeholders (`IP_DA_TV`, `IP_DO_COMPUTADOR`, `SEU_TOKEN`) em qualquer exemplo ou relato.
2. Nunca envie IPs reais, MAC addresses, OTA IDs, números de série, senhas, tokens, QR codes, logs crus, dumps da TV ou arquivos `.env`.
3. Prefira sempre comandos reversíveis e mantenha o retorno ao **LG Home** documentado.

## Validação local antes do commit

Execute os comandos abaixo antes de abrir um Pull Request (o CI em [.github/workflows/ci.yml](.github/workflows/ci.yml) executa verificações equivalentes automaticamente):

```bash
# 1. Sintaxe dos scripts
bash -n scripts/*.sh

# 2. Higiene de espaços em branco e fim de linha
git diff --cached --check

# 3. Verificação rápida de padrões sensíveis
git grep -nE '([0-9]{1,3}\.){3}[0-9]{1,3}|token|password|senha|secret' -- ':!README.md' ':!docs/*' ':!.github/*'

# 4. Verificação de metadados EXIF/GPS em imagens (se alterou assets/)
exiftool -GPSLatitude -GPSLongitude -Make -Model assets/
```

Resultados positivos do `git grep` devem ser revisados manualmente: placeholders, bind `0.0.0.0` e nomes de ferramentas são permitidos; credenciais e dados reais não são.

## Padrão de mensagens de commit

Preferimos mensagens no formato [Conventional Commits](https://www.conventionalcommits.org/):

- `docs: ...` — documentação, README, guias e evidências visuais
- `feat: ...` — novos scripts ou automações
- `fix: ...` — correções em scripts ou instruções
- `chore: ...` — CI, templates e manutenção geral
