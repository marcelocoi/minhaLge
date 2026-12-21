# Contribuindo

1. Abra uma issue descrevendo modelo, versão do webOS e sintoma. Use placeholders para IP, OTA ID e identificadores.
2. Não anexe logs crus, tokens, QR codes, dumps da TV ou arquivos de Developer Mode.
3. Teste mudanças em uma TV própria e informe o que foi verificado após reboot.
4. Prefira comandos reversíveis e documente a forma de retorno ao Home nativo.
5. Rode uma revisão de segredos antes do commit:

```bash
git diff --cached --check
git grep -nE '([0-9]{1,3}\.){3}[0-9]{1,3}|token|password|senha|secret' -- ':!README.md' ':!docs/*'
```

Resultados positivos devem ser revisados manualmente: placeholders e nomes de ferramentas são permitidos; credenciais reais não são.
