# Fotos para Codex (CMD e PowerShell)

Baixa fotos de URLs HTTP/HTTPS, salva em uma pasta local e copia os caminhos completos para colar no Codex.

## Como baixar e começar

1. Abra a página do [repositório no GitHub](https://github.com/Heitorau/exten-ao-).
2. Clique no botão verde **Code** e escolha **Download ZIP**. Você também pode [baixar o ZIP diretamente](https://codeload.github.com/Heitorau/exten-ao-/zip/refs/heads/main).
3. Quando o download terminar, abra o arquivo ZIP e clique em **Extrair tudo**.
4. Abra a pasta extraída no Explorador de Arquivos.
5. Clique na barra de endereço da pasta, digite `cmd` e pressione Enter para abrir o CMD nessa pasta. Para PowerShell, digite `powershell` e pressione Enter.

## Usar no CMD

No CMD aberto dentro da pasta extraída, execute:

```bat
fotos-codex.cmd "https://exemplo.com/foto1.jpg" "https://exemplo.com/foto2.png"
```

## Usar no PowerShell

No PowerShell aberto dentro da pasta extraída, execute:

```powershell
.\baixar-fotos.ps1 "https://exemplo.com/foto1.jpg" "https://exemplo.com/foto2.png"
```

Troque os endereços de exemplo pelos links diretos das imagens. Por padrão, as fotos são salvas em uma pasta `fotos-codex` dentro do diretório atual. Os caminhos ficam copiados no clipboard; cole-os no Codex e anexe os arquivos.

Para escolher onde salvar:

```powershell
.\baixar-fotos.ps1 "https://exemplo.com/foto.jpg" -Pasta "$env:USERPROFILE\Pictures\ParaCodex"
```

Use `-SemClipboard` para não copiar os caminhos. O programa aceita várias URLs e não substitui arquivos já existentes. Alguns sites impedem downloads diretos ou exigem autenticação.

Requisitos: Windows PowerShell 5.1 ou PowerShell 7. Não requer dependências externas.
