# Fotos para Codex (CMD e PowerShell)

Baixa fotos de URLs HTTP/HTTPS, salva em uma pasta local e copia os caminhos completos para colar no Codex.

## CMD

```bat
fotos-codex.cmd "https://exemplo.com/foto1.jpg" "https://exemplo.com/foto2.png"
```

## PowerShell

```powershell
.\baixar-fotos.ps1 "https://exemplo.com/foto1.jpg" "https://exemplo.com/foto2.png"
```

Por padrão, salva na pasta `fotos-codex` dentro do diretório atual. Os caminhos ficam no clipboard; cole-os no Codex e anexe as imagens.

Para escolher onde salvar:

```powershell
.\baixar-fotos.ps1 "https://exemplo.com/foto.jpg" -Pasta "$env:USERPROFILE\Pictures\ParaCodex"
```

Use `-SemClipboard` para não copiar os caminhos. O programa aceita várias URLs e não substitui arquivos já existentes. Alguns sites impedem downloads diretos ou exigem autenticação.

Requisitos: Windows PowerShell 5.1 ou PowerShell 7. Não requer dependências externas.
