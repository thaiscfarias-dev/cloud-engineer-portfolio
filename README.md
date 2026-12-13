# Portfólio Cloud | AWS, Terraform, S3 e CloudFront

Portfólio profissional desenvolvido para apresentar minha trajetória e meus projetos práticos em Cloud Computing e infraestrutura.

**Acesse o site:** https://d2zfke16hg8ea4.cloudfront.net

## Arquitetura

A infraestrutura é provisionada com Terraform e utiliza:

- **Amazon S3:** armazenamento dos arquivos estáticos em bucket privado.
- **Amazon CloudFront:** distribuição do conteúdo via HTTPS.
- **Origin Access Control (OAC):** permite que a distribuição CloudFront autorizada leia os objetos do bucket, sem habilitar acesso público direto ao S3.
- **S3 Block Public Access:** bloqueio das configurações de acesso público.
- **S3 Object Ownership:** configuração `BucketOwnerEnforced`.
- **SSE-S3:** criptografia dos objetos em repouso com chaves gerenciadas pelo S3.
- **Terraform:** provisionamento e gerenciamento da infraestrutura como código.

### Fluxo de acesso

```text
Visitante
   |
   | HTTPS
   v
Amazon CloudFront
   |
   | OAC / SigV4
   v
Amazon S3 (bucket privado)
   |
   v
Arquivos estáticos (HTML, CSS)
```

## Estrutura do repositório

```text
.
├── css/
│   └── styles.css
├── terraform/
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   ├── versions.tf
│   └── terraform.tfvars.example
├── .gitignore
├── index.html
└── README.md
```

## Tecnologias

- AWS
- Amazon S3
- Amazon CloudFront
- CloudFront Origin Access Control
- IAM / Bucket Policy
- Terraform
- HTML5
- CSS3
- AWS CLI

## Executar a infraestrutura

### Pré-requisitos

- Conta AWS com permissões necessárias para criar e administrar os recursos definidos no Terraform.
- AWS CLI configurada com um perfil IAM.
- Terraform instalado.

### 1. Clonar o repositório

```bash
git clone https://github.com/thaiscfarias-dev/cloud-engineer-portfolio.git
cd cloud-engineer-portfolio
```

### 2. Configurar as credenciais AWS

Configure um perfil local com a AWS CLI. Não coloque access keys, secret keys ou arquivos de credenciais no repositório.

Exemplo:

```bash
aws configure --profile portfolio
```

### 3. Configurar variáveis

Entre na pasta `terraform` e crie seu arquivo local de variáveis a partir do exemplo:

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
```

Ajuste os valores se necessário. O arquivo `terraform.tfvars` é ignorado pelo Git.

### 4. Inicializar e validar

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Revise o plano e os custos estimados antes de continuar.

### 5. Provisionar

```bash
terraform apply
```

Confirme a operação somente depois de revisar o plano. Os outputs exibem o nome do bucket, o ID da distribuição e a URL do site.

## Publicar atualizações do site

Após editar `index.html` ou os arquivos em `css/`, execute na raiz do repositório:

```bash
aws s3 sync . s3://NOME_DO_BUCKET \
  --exclude ".git/*" \
  --exclude ".terraform/*" \
  --exclude "terraform/*" \
  --exclude "*.tfstate*" \
  --exclude "tfplan" \
  --exclude ".gitignore" \
  --profile portfolio
```

Substitua `NOME_DO_BUCKET` pelo valor do output `bucket_name`.

Para que o CloudFront entregue imediatamente a versão atualizada, crie uma invalidação na distribuição:

1. Acesse **CloudFront → Distributions → sua distribuição**.
2. Abra **Invalidations → Create invalidation**.
3. Informe `/*` em Object paths e confirme.

A invalidação atualiza o cache da distribuição. A cobrança e as franquias aplicáveis devem ser verificadas na página oficial de preços do CloudFront.

## Custos e cuidados

Este projeto utiliza serviços AWS que podem gerar cobrança. O valor depende da região, armazenamento, requisições, transferência de dados, tráfego e condições de elegibilidade de ofertas gratuitas.

- Consulte os preços vigentes de [Amazon S3](https://aws.amazon.com/s3/pricing/) e [Amazon CloudFront](https://aws.amazon.com/cloudfront/pricing/).
- Configure alertas no AWS Budgets e acompanhe o Cost Explorer.
- Um budget é um mecanismo de monitoramento e alerta, não um limite rígido de gastos.
- Revise os recursos ativos e a fatura mesmo quando o tráfego for baixo.

## Segurança

- O bucket S3 permanece privado e com bloqueio de acesso público.
- A política do bucket autoriza leitura apenas ao principal de serviço do CloudFront, condicionada ao ARN da distribuição deste projeto.
- Não versionar credenciais AWS, arquivos `*.tfstate`, `*.tfvars` locais, planos do Terraform ou diretórios `.terraform/`.
- O arquivo `terraform.tfvars.example` contém somente valores de exemplo, não credenciais.
- O estado do Terraform deste projeto é local. Faça backup seguro dele; não o publique no GitHub.

## Remover a infraestrutura

Para remover os recursos provisionados:

```bash
terraform destroy
```

**Atenção:** o bucket S3 precisa estar vazio antes de ser removido. Faça backup de qualquer conteúdo necessário antes da destruição. A exclusão da infraestrutura não apaga automaticamente cobranças já incorridas.

## Outros projetos práticos

Confira também os laboratórios de AWS disponíveis no meu GitHub:
- [AWS VPC Web Server](https://github.com/thaiscfarias-dev/aws-vpc-web-server)
- [IAM Security Policies Lab](https://github.com/thaiscfarias-dev/aws-iam-security-policies-lab)
- [EC2 Apache Web Server](https://github.com/thaiscfarias-dev/aws-ec2-apache-webserver)
- [RDS Multi-AZ Architecture](https://github.com/thaiscfarias-dev/aws-rds-multi-az-architecture)
- [Auto Scaling & Load Balancer](https://github.com/thaiscfarias-dev/aws-auto-scaling-load-balancer)

---

Desenvolvido por **Thaís Farias**.
