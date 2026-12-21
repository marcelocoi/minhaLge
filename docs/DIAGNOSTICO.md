# Diagnóstico e histórico técnico

## Estado inicial

A TV já tinha o Developer Mode instalado e estava autenticada. O computador e a TV estavam na mesma rede, mas o navegador da TV não conseguia buscar o manifesto hospedado localmente.

## Descobertas

- A compatibilidade precisava ser conferida pelo OTA ID e firmware exibidos na própria TV.
- O RootMy.TV indicou o ManifestBro para o firmware testado.
- O SSH do Developer Mode não deveria ser tratado como permanente: o processo de root pode remover o Developer Mode.
- O Homebrew Channel forneceu o acesso root persistente usado pelo Glasshouse.
- A TV é LCD; recursos exclusivos de OLED foram deixados desativados.

## Evidências de conclusão

Após o reinício, foram validados:

```text
uid=0(root) gid=0(root)
/var/lib/webosbrew existe
/var/lib/webosbrew/init.d/startup.sh existe
Glasshouse responde HTTP 200 na porta 8080
Glasshouse possui hook persistente de boot
Home Chooser possui aplicativo e serviço instalados
```

## Problemas encontrados

### Firewall local

O servidor HTTP temporário respondia no computador, mas o navegador da TV expirava. A regra UFW restrita ao IP da TV resolveu o problema. Essa é uma causa comum quando os dispositivos compartilham o roteador, mas há isolamento de cliente, firewall local ou rede Wi-Fi convidada.

### Troca de transporte

Quando a porta SSH de Developer Mode fechou, o telnet root do Homebrew continuou funcional. O deploy do Glasshouse foi executado com transporte telnet.

### Caminhos temporários

O instalador inicial apontava para arquivos no armazenamento temporário do navegador. A instalação foi repetida usando `/media/internal/downloads`, com limpeza posterior, para que todas as etapas enxergassem os mesmos arquivos.

## Lições para novos relatos

1. Registrar apenas resultados e versões; nunca publicar identificadores únicos.
2. Testar a conectividade antes de alterar a TV.
3. Manter a recuperação do Home nativo documentada.
4. Verificar persistência depois de um reboot real.
5. Não confundir “porta aberta na LAN” com “serviço seguro para a internet”.
