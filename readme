Como o Script Funciona

    #!/bin/bash: A primeira linha, chamada shebang, informa ao sistema que este script deve ser executado com o interpretador bash.

    Variáveis: Usamos variáveis (PASTA_ORIGEM, PASTA_DESTINO_BASE, DATA, etc.) para tornar o script fácil de configurar e ler. Você só precisa alterar os caminhos no início do arquivo.

    $(date +"%Y-%m-%d"): Este comando captura a data atual no formato 2025-08-11 e a armazena na variável DATA.

    mkdir -p "$PASTA_DESTINO_HOJE": Cria a pasta de destino com o nome da data. A opção -p é importante, pois garante que o comando não falhe se a pasta já existir.

    rsync -av --delete "$PASTA_ORIGEM/" "$PASTA_DESTINO_HOJE": Este é o coração do script. O rsync é uma ferramenta poderosa para sincronização de arquivos.

        -av (archive + verbose) garante que os arquivos sejam copiados de forma eficiente e que você veja o que está acontecendo.

        --delete é crucial para backups, pois ele remove do destino os arquivos que já não existem na origem, mantendo uma cópia exata.

        Observação: A barra (/) no final de $PASTA_ORIGEM/ é muito importante! Ela garante que apenas o conteúdo da pasta seja copiado para o destino, e não a pasta em si.

    if [ $? -eq 0 ]: Uma verificação de erro simples. Se o rsync for bem-sucedido, o valor da variável $? será 0. Se houver algum problema, será diferente de 0.

Como Usar o Script

    Edite os caminhos: Abra o arquivo backup.sh em um editor de texto e altere os valores das variáveis PASTA_ORIGEM e PASTA_DESTINO_BASE para as pastas que você deseja usar.

    Torne o arquivo executável: No terminal, navegue até a pasta onde salvou o script e digite o seguinte comando para dar permissão de execução:

Bash
-----------------------
chmod +x backup.sh
-----------------------

    Execute o script: Agora você pode executar o script diretamente do terminal:

Bash
-----------------------
./backup.sh
-----------------------
