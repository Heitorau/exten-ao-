# Fotos para Codex (CMD e PowerShell)

Baixa fotos de URLs HTTP/HTTPS, abre a pasta das imagens e facilita arrastá-las para a conversa do Codex.

## Como baixar e começar

1. Abra a página do [repositório no GitHub](https://github.com/Heitorau/exten-ao-).
2. Clique no botão verde **Code** e escolha **Download ZIP**. Também pode [baixar o ZIP diretamente](https://codeload.github.com/Heitorau/exten-ao-/zip/refs/heads/main).
3. Quando terminar, abra o ZIP e clique em **Extrair tudo**.
4. Abra a pasta extraída. Na barra de endereço do Explorador, digite `cmd` e pressione Enter para abrir o CMD nessa pasta. Para usar PowerShell, digite `powershell` e pressione Enter.

## Baixar as fotos

Use o link direto da imagem, e não o endereço da página que contém a imagem. No navegador, clique com o botão direito na foto e escolha **Copiar endereço da imagem**.

### CMD

```bat
fotos-codex.cmd "https://exemplo.com/foto.jpg"
```

### PowerShell

```powershell
.\baixar-fotos.ps1 "https://exemplo.com/foto.jpg"
```

Troque o endereço de exemplo pelo link direto da foto. Para baixar várias, passe mais endereços entre aspas no mesmo comando.

## Arrastar a foto para o Codex

1. Depois do download, o programa abre a pasta `fotos-codex` com as imagens.
2. Deixe essa janela aberta e abra a conversa do Codex.
3. Arraste o arquivo da foto da pasta para a caixa de mensagem do Codex.

Por padrão, as fotos ficam em `fotos-codex` dentro do diretório atual. O programa também copia os caminhos dos arquivos para a área de transferência.

Para escolher outra pasta no PowerShell:

```powershell
.\baixar-fotos.ps1 "https://exemplo.com/foto.jpg" -Pasta "$env:USERPROFILE\Pictures\ParaCodex"
```

Use `-SemClipboard` para não copiar os caminhos ou `-NaoAbrirPasta` para não abrir a pasta automaticamente. Alguns sites bloqueiam downloads diretos ou exigem autenticação.

Requisitos: Windows PowerShell 5.1 ou PowerShell 7. Não requer dependências externas.
