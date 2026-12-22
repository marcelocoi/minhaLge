# AmazOff — instalação independente

Este é um caminho independente dentro do `minhaLge`: quem quiser instalar somente o AmazOff pode seguir esta página sem instalar Glasshouse, Home Chooser ou o overlay de personalização do Home.

> [!WARNING]
> O AmazOff é descrito pelo projeto oficial como experimental. Ele modifica o comportamento do aplicativo oficial Amazon Prime Video. Use apenas na sua própria TV, mantenha o pacote original disponível para reversão e confirme a compatibilidade da versão do webOS e do aplicativo Amazon.

## O que ele faz

O AmazOff é um aplicativo `.ipk` que aplica patches ao aplicativo Amazon Prime Video original. O projeto declara remoção de anúncios e supressão de telemetria; o botão dedicado da Amazon também pode abrir a versão modificada. Isso não substitui o aplicativo oficial nem fornece uma conta ou conteúdo da Amazon.

Fonte e releases: [azoffshowy/AmazOff](https://github.com/azoffshowy/AmazOff)

## Pré-requisitos

Antes de começar, confirme:

- TV LG com root funcional;
- Homebrew Channel instalado e funcionando;
- aplicativo oficial Amazon Prime Video instalado;
- conexão da TV à rede local, se a instalação for feita pelo computador;
- backup das configurações importantes.

Se a TV ainda não possui root/Homebrew Channel, siga primeiro o [guia principal de root](../README.md). Para instalar somente o AmazOff, pare depois de confirmar esses pré-requisitos e retorne a esta página.

## Instalação pelo Homebrew Channel

Este é o caminho mais simples:

1. Abra o **Homebrew Channel** na TV.
2. Procure por **AmazOff Patcher**.
3. Instale a versão disponível no catálogo.
4. Abra o AmazOff e execute **Start Service**.
5. Ative **Autostart** apenas se quiser reaplicar o patch automaticamente após reiniciar.
6. Abra o aplicativo oficial Amazon Prime Video.

O catálogo oficial do webOS Homebrew mantém a página do pacote em [AmazOff Patcher](https://repo.webosbrew.org/apps/com.amazoff.patcher/).

## Instalação por IPK

Use este caminho se preferir escolher uma release específica:

1. Baixe o `.ipk` exclusivamente na página de [releases do projeto oficial](https://github.com/azoffshowy/AmazOff/releases).
2. Instale-o usando o [webOS Device Manager](https://github.com/webosbrew/dev-manager), conectado à TV com o método de instalação compatível.
3. Abra o AmazOff na TV.
4. Execute **Start Service**.
5. Ative **Autostart** se desejar persistência do serviço.
6. Abra o Amazon Prime Video e observe a confirmação visual do patch, quando disponível na versão do webOS.

Não versione o `.ipk` neste repositório: releases podem mudar e o pacote é um artefato de terceiros. Registre apenas a versão utilizada e o link da release.

## Validação

Considere a instalação funcional quando:

- o AmazOff abre sem erro;
- **Start Service** termina sem falha;
- **Autostart** permanece habilitado, caso tenha sido escolhido;
- o Amazon Prime Video oficial abre normalmente;
- a confirmação do patch aparece ao iniciar o Amazon, quando suportada;
- não há erro na página de detalhes/logs do AmazOff.

Se o serviço não iniciar, abra a página de detalhes do AmazOff, registre somente a mensagem sanitizada e confira se a versão do aplicativo Amazon é compatível com a release instalada.

## Reversão

1. Abra o AmazOff e desative **Autostart**.
2. Execute **Stop Service**, se essa opção estiver disponível.
3. Reinicie a TV e teste o Amazon Prime Video original.
4. Se ainda quiser remover o componente, desinstale o AmazOff pelo Homebrew Channel ou pelo Device Manager.

O root e o Homebrew Channel podem permanecer instalados; eles são pré-requisitos de infraestrutura, não parte do patch do Amazon.

## Compatibilidade e segurança

O README do projeto AmazOff informa estágio inicial/experimental e lista testes em várias versões do webOS e variantes do aplicativo Amazon. A página do catálogo pode apresentar uma lista de compatibilidade mais antiga. Portanto, registre a versão do AmazOff, do webOS e do Amazon antes de relatar sucesso ou falha.

Nunca publique IP, MAC address, OTA ID, número de série, token, senha, log cru ou arquivo baixado da TV. Consulte também a [política de segurança](../SECURITY.md).
