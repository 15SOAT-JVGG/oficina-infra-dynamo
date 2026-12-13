# Infraestrutura DynamoDB do Execution

Quatro tabelas exclusivas do serviço Execution por ambiente: estoque (`partId`), reservas (`reservationId`), inbox (`eventId`) e outbox (`eventId`). Todas usam cobrança sob demanda e criptografia em repouso com chave gerenciada pela AWS. Em produção, PITR e proteção contra exclusão ficam habilitados. Não há aplicação automática.

As chaves correspondem às leituras pontuais atuais do serviço. Não há sort key ou GSI porque os fluxos atuais não os consultam. O publisher da outbox usa `Scan` para localizar itens pendentes. A retenção e o campo TTL ainda não foram definidos; não habilitar TTL enquanto inbox, outbox e reservas não tiverem política explícita, pois expiração automática poderia apagar estado operacional. Consulte os custos de requisições, armazenamento e PITR antes de aplicar.

## CI e estado

Terraform >= 1.10, AWS provider 5.x. Este repositório é o dono único das quatro tabelas e usa um state S3 com criptografia e lockfile por ambiente: `oficina-infra-dynamo/<ambiente>/terraform.tfstate`. Configure em cada GitHub Environment `TF_STATE_BUCKET`, `AWS_REGION` e secrets `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN` conforme credenciais disponíveis. A role de execução precisa de `GetItem`, `PutItem`, `UpdateItem`, `TransactWriteItems` e `Scan` conforme os fluxos atuais, limitados às ARNs das quatro tabelas. A role e essas policies por tabela ainda dependem de uma identidade exclusiva do workload Execution; o papel do cluster não pode ser tratado como isolamento entre serviços. Não versionar credenciais.

Os deploys devem usar os outputs `stock_table_name`, `reservations_table_name`, `inbox_table_name`, `outbox_table_name` (ou `execution_table_names`) para configurar `DYNAMODB_TABLE`, `DYNAMODB_RESERVATIONS_TABLE`, `DYNAMODB_INBOX_TABLE` e `DYNAMODB_OUTBOX_TABLE` por ambiente. A criação das tabelas não prova que a aplicação já esteja usando os nomes novos.

Pendências relacionadas à issue #9: validar suporte do Learner Lab a IAM roles/policies e PITR; entregar uma role de workload própria e testar negações de acesso; criar seed sintético e ensaiar restore/reconstrução; definir retenção antes de TTL; avaliar a consulta da outbox por volume. Nenhum plano AWS, apply, seed ou restore foi comprovado nesta mudança.

Validação local: `terraform init -backend=false && terraform validate`. Para planejar com credenciais e bucket configurados, inicialize o backend com `terraform init -backend-config="bucket=BUCKET" -backend-config="key=oficina-infra-dynamo/homolog/terraform.tfstate" -backend-config="region=us-east-1" -backend-config="use_lockfile=true"` e rode `terraform plan -var-file=envs/homolog.tfvars`. Troque ambiente e chave de estado juntos. O apply é manual e fora desta entrega; revise plano, custos, permissões e estado antes de aplicá-lo.
