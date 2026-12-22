# Política de Segurança

## Escopo

O **minhaLge** documenta modificações locais para TVs LG com webOS pertencentes ao próprio usuário. Este projeto **não** é um serviço público e seus componentes (telnet, painel Glasshouse, servidor do ManifestBro) **nunca** devem ser expostos diretamente à internet.

## Regras mínimas de operação

| Área | Recomendação obrigatória |
| :--- | :--- |
| **Rede** | Mantenha as portas `23`, `8080`, `50000` e `9998` acessíveis somente na LAN, sem port-forwarding no roteador. |
| **Firewall** | Restrinja regras temporárias (ex.: UFW porta `50000/tcp`) ao endereço IP específico da TV e remova-as ao concluir. |
| **Segredos** | Nunca versione `.env`, chaves privadas, tokens ou logs crus; considere comprometido qualquer segredo exposto em commit. |
| **Imagens** | Remova sempre metadados EXIF/GPS e oculte identificadores (como OTA ID ou endereços IP) antes de publicar capturas. |
| **Alterações na TV** | Não execute comandos de remoção ampla nem apague serviços manualmente; siga a seção de reversão oficial. |

## Relato responsável

Caso encontre uma vulnerabilidade, dado sensível exposto ou comando inseguro neste repositório:

1. **Não** publique detalhes exploráveis ou credenciais em comentários públicos.
2. Abra uma issue sem dados sensíveis descrevendo o risco em alto nível ou utilize o canal privado configurado no perfil do mantenedor no GitHub.
