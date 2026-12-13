# Infraestrutura do portfólio com Terraform

Este diretório provisiona a infraestrutura de hospedagem estática do portfólio na AWS.

## Arquitetura

- **Amazon S3:** armazena os arquivos do site em um bucket privado.
- **Amazon CloudFront:** distribui o conteúdo por HTTPS.
- **Origin Access Control (OAC):** permite que somente a distribuição CloudFront configurada leia os objetos do bucket.
- **Terraform:** cria e gerencia os recursos como infraestrutura como código.

O bucket não habilita hospedagem de site estático nem acesso público. O acesso é feito pelo CloudFront usando OAC.

## Pré-requisitos

1. Conta AWS ativa.
2. Terraform instalado.
3. AWS CLI instalado.
4. Credenciais AWS configuradas localmente com um perfil IAM autorizado. Não coloque access keys neste repositório.
5. Git instalado.

Confira as instalações:

```powershell
terraform -version
aws --version
aws sts get-caller-identity
```

O último comando deve retornar a identidade da conta AWS configurada. Confira se é a conta correta antes de criar recursos.

## Provisionamento

Execute os comandos a partir da raiz do repositório:

```powershell
terraform -chdir=terraform init
terraform -chdir=terraform fmt -recursive
terraform -chdir=terraform validate
terraform -chdir=terraform plan
```

Leia o plano e confirme os recursos e a região antes de aplicar:

```powershell
terraform -chdir=terraform apply
```

O Terraform solicitará confirmação antes de criar os recursos.

## Publicar os arquivos do site

Depois da criação da infraestrutura, envie os arquivos a partir da raiz do repositório:

```powershell
$bucket = terraform -chdir=terraform output -raw bucket_name
aws s3 sync . "s3://$bucket" --delete --exclude "terraform/*" --exclude ".git/*" --exclude "README.md"
```

Consulte a URL publicada:

```powershell
terraform -chdir=terraform output -raw portfolio_url
```

A primeira publicação da distribuição CloudFront pode levar alguns minutos até ficar disponível.

## Limpeza

Para remover a infraestrutura quando não precisar mais dela:

```powershell
terraform -chdir=terraform destroy
```

O bucket precisa estar vazio antes da exclusão. O comando de sincronização acima usa `--delete`, mas confira o conteúdo do bucket antes de destruir os recursos.

## Segurança e custos

- O bucket S3 permanece privado.
- O acesso público é bloqueado no S3.
- O CloudFront acessa o bucket usando OAC e assinatura SigV4.
- O tráfego dos visitantes usa HTTPS pelo certificado padrão do CloudFront.
- Não há domínio próprio nem certificado ACM nesta primeira versão.
- S3 e CloudFront podem gerar cobranças por armazenamento, requisições e transferência de dados. Verifique os preços vigentes na AWS e monitore o Billing.
- O estado do Terraform ficará local neste primeiro laboratório. Não versione arquivos `*.tfstate`, `*.tfstate.backup` ou credenciais.

## Próximas melhorias

- Automatizar o deploy com GitHub Actions e OIDC.
- Configurar domínio próprio e certificado ACM, se necessário.
- Implementar invalidação de cache após atualizações.
