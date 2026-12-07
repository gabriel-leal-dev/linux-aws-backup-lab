
# Linux & AWS — Backup Automation Lab

## 📌 Visão geral

Laboratório prático de administração Linux, infraestrutura em nuvem e automação de backups, desenvolvido em uma instância AWS EC2 com Ubuntu Server.

O projeto simula um ambiente empresarial no qual arquivos de uma aplicação precisam ser armazenados, protegidos, monitorados e recuperados em caso de falhas.

Durante o desenvolvimento, foram aplicados conceitos de administração de servidores, conectividade, segurança, Shell Scripting, automação de tarefas e troubleshooting.

## 🎯 Objetivos

- Configurar um servidor Linux na AWS.
- Realizar conexões remotas seguras utilizando SSH.
- Administrar arquivos, diretórios, usuários e permissões.
- Desenvolver um script de backup utilizando Bash.
- Automatizar tarefas recorrentes utilizando Cron.
- Implementar uma política de retenção de backups.
- Diagnosticar e solucionar falhas.
- Validar a restauração e a integridade dos dados.

## 🛠️ Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| AWS EC2 | Infraestrutura em nuvem |
| Ubuntu Server 24.04 LTS | Sistema operacional |
| Amazon EBS | Armazenamento |
| Security Groups | Controle de acesso à instância |
| SSH | Administração remota |
| SCP | Transferência de arquivos |
| Bash | Desenvolvimento do script |
| Cron | Automação de tarefas |
| Git e GitHub | Versionamento e documentação |
| VS Code | Edição e organização do projeto |

## 🏗️ Arquitetura do laboratório

```mermaid
flowchart TD
    A[Computador local - Windows] -->|SSH - Porta 22| B[AWS EC2 - Ubuntu Server]
    B --> C[Cron - Execução diária]
    C --> D[backup.sh]
    D --> E[Arquivos de origem]
    D --> F[Backups compactados]
    D --> G[Logs de execução]
    F --> H[Retenção de 7 dias]
    F --> I[Teste de restauração]
    I --> J[Validação de integridade]
```

## ☁️ Etapa 1 — Configuração da AWS EC2

A infraestrutura foi provisionada utilizando uma instância Amazon EC2.

| Configuração | Especificação |
|---|---|
| Região | us-east-2 — Ohio |
| Tipo de instância | t3.micro |
| Processamento | 2 vCPUs |
| Memória | 1 GiB |
| Sistema operacional | Ubuntu Server 24.04 LTS |
| Arquitetura | x86_64 |
| Armazenamento | 8 GiB — EBS gp3 |
| Criptografia do volume | AWS KMS |
| Autenticação remota | Chave SSH RSA |

Foram estudados os conceitos de IP público, IP privado, regiões, zonas de disponibilidade, armazenamento e regras de acesso através de Security Groups.

Também foi observada a alteração do IP público após a interrupção e reinicialização da instância.

### Evidência da infraestrutura provisionada

Instância AWS EC2 do tipo t3.micro, provisionada
na zona de disponibilidade us-east-2c, em execução
e com todas as verificações de status aprovadas.

![Instância AWS EC2](evidencias/01-ec2.png)

## 🔐 Etapa 2 — Conexão remota via SSH

O acesso ao servidor foi realizado através do PowerShell, utilizando uma chave privada armazenada na máquina local.

```bash
ssh -i "chave-privada.pem" ubuntu@IP_PUBLICO
```

Foram trabalhados os conceitos de:

- Autenticação por chave pública e privada.
- Identificação do servidor através de fingerprint.
- Comunicação remota utilizando a porta 22.
- Diagnóstico de falhas de conexão e autenticação.
- Transferência de arquivos utilizando SCP.

Chaves privadas e endereços reais de acesso não são disponibilizados neste repositório.

### Evidência da conexão remota

Conexão SSH realizada através do Windows PowerShell,
utilizando autenticação por chave privada.

Os comandos whoami e pwd confirmam o usuário
autenticado e o diretório inicial no servidor Linux.

![Conexão remota via SSH](evidencias/02-ssh.png)

## 🐧 Etapa 3 — Administração Linux

Foi criada uma estrutura de diretórios para simular os arquivos de uma aplicação empresarial.

```text
/opt/lab-app/
├── dados/
│   ├── clientes.txt
│   ├── produtos.txt
│   └── vendas.txt
├── backup/
├── logs/
│   └── backup.log
├── scripts/
│   └── backup.sh
└── restauracao/
```

### Principais comandos utilizados

| Comando | Finalidade |
|---|---|
| pwd | Identificar o diretório atual |
| ls | Listar arquivos e diretórios |
| cd | Navegar entre diretórios |
| mkdir | Criar diretórios |
| touch | Criar arquivos |
| nano | Editar arquivos |
| cat | Visualizar conteúdo |
| echo | Exibir e escrever informações |
| chmod | Alterar permissões |
| chown | Alterar proprietário e grupo |
| sudo | Executar comandos com privilégios administrativos |
| whoami | Identificar o usuário atual |
| groups | Consultar grupos do usuário |
| ps aux | Consultar processos |
| grep | Filtrar informações |
| systemctl | Consultar e administrar serviços |
| df -h | Verificar utilização do disco |
| du -sh | Verificar espaço ocupado por diretórios |

Também foram praticados conceitos de caminhos absolutos e relativos, arquivos ocultos, permissões de leitura, escrita e execução, redirecionamento de saída e pipes.

### Evidência da administração Linux

Estrutura de diretórios do ambiente de laboratório,
demonstrando a organização dos arquivos, proprietários,
grupos e permissões de leitura, escrita e execução.

![Estrutura de diretórios e permissões Linux](evidencias/03-linux.png)

## ⚙️ Etapa 4 — Desenvolvimento do Shell Script

Foi desenvolvido um script Bash responsável por automatizar o processo de backup dos arquivos da aplicação.

O script realiza as seguintes operações:

1. Define os diretórios de origem, destino e logs.
2. Obtém a data e hora da execução.
3. Compacta os arquivos utilizando tar e gzip.
4. Salva o backup com identificação de data e hora.
5. Verifica o resultado da compactação.
6. Registra o sucesso ou a falha no arquivo de log.
7. Remove arquivos incompletos em caso de falha.
8. Exclui backups antigos após uma compactação bem-sucedida.
9. Retorna um código de saída indicando sucesso ou erro.

### Conceitos de Bash aplicados

- Variáveis.
- Substituição de comandos.
- Estruturas condicionais if/else.
- Códigos de retorno.
- Redirecionamento de saída.
- Permissões de execução.
- Tratamento de erros.
- Registro de logs.

O código completo está disponível em:

[scripts/backup.sh](scripts/backup.sh)

### Evidência da execução do script

Execução da versão final do script de backup,
com registro de sucesso da compactação e da
limpeza automática dos backups antigos.

![Execução do script de backup](evidencias/04-backup.png)

## 🕒 Etapa 5 — Automação com Cron

A execução do script foi automatizada utilizando o serviço Cron do Linux.

Configuração utilizada:

```cron
0 2 * * * /opt/lab-app/scripts/backup.sh
```

O backup é executado diariamente às 02:00, considerando o horário configurado no servidor.

### Comandos utilizados

```bash
systemctl status cron
crontab -e
crontab -l
tail -n 10 /opt/lab-app/logs/backup.log
```

A automação foi validada através dos arquivos gerados e dos registros de execução, incluindo backups realizados diariamente durante várias semanas sem intervenção manual.

### Evidência da execução automática

Registro de dez dias consecutivos de execução automática
dos backups, diariamente às 02:00.

![Histórico de execução dos backups](evidencias/05-cron-logs.png)

## 🗄️ Política de retenção

Após um período de execução automática, foi identificado o acúmulo de arquivos de backup.

Para controlar o crescimento do armazenamento, foi implementada uma política de retenção de sete dias.

```bash
find "$DESTINO" -maxdepth 1 -type f \
    -name "backup-*.tar.gz" -mmin +10080 -delete
```

A limpeza é realizada somente após a criação bem-sucedida de um novo backup.

### Evidência do armazenamento antes da limpeza

Antes da implementação da política de retenção,
os backups acumulados ocupavam 280 KB de armazenamento.

![Armazenamento antes da limpeza](evidencias/06-retencao-antes.png)

### Resultado do teste

| Indicador | Resultado |
|---|---:|
| Espaço ocupado antes da limpeza | 280 KB |
| Espaço ocupado após a limpeza | 36 KB |
| Espaço liberado | 244 KB |
| Redução do espaço ocupado | 87,1% |

Os valores representam o resultado obtido neste ambiente de laboratório, utilizando arquivos de teste.
### Evidência do armazenamento após a limpeza

Após a implementação da política de retenção de sete dias,
o espaço ocupado pelos backups foi reduzido de 280 KB
para 36 KB, representando uma redução de 87,1%.

![Armazenamento após a limpeza](evidencias/07-retencao-depois.png)

## 🔎 Etapa 6 — Troubleshooting

Durante o laboratório, foram simuladas e investigadas falhas para desenvolver habilidades de diagnóstico e resolução de problemas.

| Problema | Solução aplicada |
|---|---|
| Falta de permissão para criar diretórios | Análise das permissões e utilização de sudo |
| Proprietário incorreto do diretório | Alteração utilizando chown |
| Script sem permissão de execução | Utilização de chmod +x |
| Diretório de origem inexistente | Análise do erro e correção do caminho |
| Backup incompleto após falha | Remoção do arquivo incompleto |
| Acúmulo de backups antigos | Implementação da política de retenção |
| Chave SSH não localizada | Correção do caminho da chave privada |
| Arquivo não encontrado na restauração | Correção do diretório de execução |

## ♻️ Teste de restauração e integridade

Para validar a recuperação dos dados, foi realizada a extração de um backup em um diretório separado, preservando os arquivos originais.

```bash
tar -xzf backup-exemplo.tar.gz -C /opt/lab-app/restauracao
```

Os arquivos restaurados foram comparados com os arquivos originais utilizando:

```bash
diff -r /opt/lab-app/dados \
    /opt/lab-app/restauracao/opt/lab-app/dados

echo $?
```

Resultado obtido:

```text
0
```

O código de retorno confirmou que não foram encontradas diferenças no conteúdo dos arquivos comparados.

Dessa forma, foi validado o ciclo de criação, automação, retenção e recuperação dos backups.

### Evidência da validação de integridade

A comparação entre os arquivos originais e os
restaurados retornou o código 0, confirmando
que não foram encontradas diferenças no conteúdo.

![Validação da integridade dos dados](evidencias/08-integridade.png)

## 📊 Resultados obtidos

- Servidor Linux provisionado na AWS.
- Administração remota utilizando SSH.
- Estrutura de diretórios organizada.
- Script de backup funcional.
- Automação diária utilizando Cron.
- Registro de sucesso e falha em logs.
- Retenção automática de sete dias.
- Redução de 87,1% do espaço ocupado pelos backups no teste.
- Restauração dos arquivos realizada com sucesso.
- Integridade do conteúdo restaurado validada.

## 🚧 Limitações e melhorias futuras

Este projeto foi desenvolvido para fins de aprendizado e não representa uma solução de backup pronta para produção.

Atualmente, os backups são armazenados no mesmo volume dos arquivos originais, o que não protege os dados contra a perda desse volume.

O script também pressupõe que os diretórios necessários existem e possui tratamento limitado de falhas de gravação dos logs.

Possíveis evoluções:

- Armazenamento externo utilizando Amazon S3.
- Monitoramento utilizando Amazon CloudWatch.
- Notificações automáticas em caso de falhas.
- Verificação automática de integridade.
- Prevenção de execuções simultâneas.
- Validação dos diretórios antes da execução.
- Aprimoramento do tratamento de erros.
- Implementação de políticas adicionais de segurança.

## 📚 Conhecimentos adquiridos

O desenvolvimento deste laboratório permitiu consolidar conhecimentos em:

- Fundamentos de Cloud Computing.
- Administração de servidores Linux.
- Redes e conectividade.
- Segurança e controle de acesso.
- Shell Scripting.
- Automação de processos.
- Gerenciamento de armazenamento.
- Backup e recuperação de dados.
- Análise de logs.
- Troubleshooting.
- Versionamento e documentação técnica.

## 👨‍💻 Autor

**Gabriel Voinarski Leal**

Profissional de Tecnologia da Informação, com experiência em suporte técnico, sistemas ERP e infraestrutura, em constante desenvolvimento de conhecimentos em Linux, Cloud Computing e automação.

GitHub: [gabriel-leal-dev](https://github.com/gabriel-leal-dev)
