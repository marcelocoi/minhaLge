# Changelog

Todas as alterações relevantes neste projeto são documentadas neste arquivo.

O formato segue as diretrizes de [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## [Unreleased]

### Added

- Standalone AmazOff installation guides in Portuguese and English, covering prerequisites, Homebrew/IPK installation, validation, compatibility, and rollback.
- Banner vetorial principal em `assets/banner.svg` e badges de status/licença no `README.md`.
- Evidências reais sanitizadas (sem EXIF/GPS e com OTA ID ocultado) em `assets/screenshots/manifestbro-root.jpg` e `assets/screenshots/update-blocker.jpg`.
- Diagrama de fluxo técnico em Mermaid e tabelas de ferramentas, scripts e diagnóstico.
- Pipeline de CI em `.github/workflows/ci.yml` validando `bash -n`, ShellCheck, permissões de scripts, padrões sensíveis e ausência de metadados EXIF/GPS.
- Arquivos de saúde da comunidade: `CODE_OF_CONDUCT.md`, `.editorconfig`, formulários YAML de issues em `.github/ISSUE_TEMPLATE/` e `.github/PULL_REQUEST_TEMPLATE.md`.

### Changed

- Reestruturação completa de `README.md`, `docs/DIAGNOSTICO.md`, `CONTRIBUTING.md` e `SECURITY.md` seguindo boas práticas de repositórios open-source.
- Atualização do `.gitignore` para ignorar a pasta local `imagem/` e arquivos `.HEIC`/`.heic` brutos.

## [0.1.0] - 2026-12-21

### Added

- Documentação inicial do procedimento de root com ManifestBro.
- Contorno de firewall na porta TCP `50000` (UFW restrito ao IP da TV).
- Fallback de transporte de SSH do Developer Mode para telnet root do Homebrew Channel.
- Instruções de deploy do Glasshouse e instalação do Home Chooser.
- Wallpaper editável personalizado (`assets/marcelocoi-home.svg`).
- Scripts auxiliares (`serve-manifestbro.sh`, `install-home-chooser.sh` e `verify-tv.sh`).
