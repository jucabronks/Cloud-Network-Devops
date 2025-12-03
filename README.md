# Automação de Infraestrutura em Nuvem

Este projeto visa desenvolver, automatizar e manter soluções em nuvem, integrando práticas de rede, DevOps e segurança. O foco é criar um ambiente robusto de rede em nuvem usando Infrastructure as Code (IaC) e ferramentas de automação.

## Estrutura do Projeto

O projeto está organizado em vários diretórios principais:

- **infra**: Contém todo o código relacionado à infraestrutura.
  - **terraform**: Configurações Terraform para gerenciar recursos em nuvem.
    - **modules**: Módulos reutilizáveis do Terraform.
    - **environments**: Configurações específicas de ambiente (dev e prod).
    - **versions.tf**: Especifica as versões necessárias do Terraform e providers.
  - **ansible**: Playbooks e roles do Ansible para automação de deployments.
  - **pulumi**: Configurações Pulumi para gerenciar infraestrutura em nuvem usando TypeScript.

- **networking**: Contém templates, configurações e scripts de automação para tarefas de rede.

- **automation**: Scripts e configurações de CI/CD para automatizar processos de deployment e gestão.

- **security**: Políticas IAM, configurações de bastion host e ferramentas de scanning de segurança.

- **monitoring**: Configurações para ferramentas de monitoramento como Prometheus e Grafana.

- **tests**: Contém testes para validar configurações de infraestrutura e testes de integração.

- **docs**: Documentação de arquitetura, design de rede e runbooks.

- **examples**: Configurações de exemplo para deployments de demonstração.

- **tools**: Scripts auxiliares e utilitários.

## Como Começar

Para começar com este projeto, siga estas etapas:

1. **Clonar o repositório**:
   ```
   git clone <url-do-repositorio>
   cd cloud-infra-automation
   ```

2. **Configurar seu ambiente**:
   Certifique-se de ter as ferramentas necessárias instaladas, incluindo Terraform, Ansible, Pulumi e outras dependências especificadas no projeto.

3. **Fazer deploy da infraestrutura**:
   Navegue para o diretório do ambiente desejado (ex: `infra/terraform/environments/dev`) e execute:
   ```
   terraform init
   terraform apply
   ```

4. **Executar playbooks Ansible**:
   Use o playbook Ansible localizado em `infra/ansible/playbooks/site.yml` para configurar seus recursos:
   ```
   ansible-playbook infra/ansible/playbooks/site.yml
   ```

5. **Monitorar e manter**:
   Use as configurações de monitoramento no diretório `monitoring` para configurar o monitoramento de sua infraestrutura.

## Contribuições

Contribuições são bem-vindas! Por favor, envie um pull request ou abra uma issue para melhorias ou correções de bugs.

## Licença

Este projeto está licenciado sob a Licença MIT. Consulte o arquivo LICENSE para mais detalhes.

## Portas de Rede — O que cada uma faz e qual o objetivo

Esta seção descreve as portas TCP/UDP mais comuns usadas neste projeto e em infraestrutura de rede em nuvem, com recomendações sobre exposição e proteção.

### Serviços de Acesso Remoto

- **22/TCP — SSH**  
  Objetivo: Acesso remoto seguro a servidores Linux.  
  Recomendações: Permitir apenas via bastion/jump host, usar chaves SSH, limitar por IP e habilitar MFA onde possível.

- **3389/TCP — RDP**  
  Objetivo: Acesso remoto a servidores Windows.  
  Recomendações: Não expor publicamente; usar VPN ou bastion e credenciais seguras.

### Serviços Web

- **80/TCP — HTTP**  
  Objetivo: Tráfego web não criptografado (geralmente redirecionado para 443).  
  Recomendações: Preferir 443; só expor quando necessário para testes locais.

- **443/TCP — HTTPS**  
  Objetivo: Tráfego web criptografado (TLS).  
  Recomendações: Expor à internet quando serviço público; usar certificados gerenciados (ACM/Let's Encrypt).

### Serviços de Infraestrutura

- **53/UDP e 53/TCP — DNS**  
  Objetivo: Resolução de nomes. UDP para consultas; TCP para transferências de zona.  
  Recomendações: Servidores DNS públicos somente se necessário; prefira serviços gerenciados.

- **123/UDP — NTP**  
  Objetivo: Sincronização de tempo.  
  Recomendações: Usar pools NTP confiáveis; limitar fontes e permitir apenas internamente quando possível.

- **179/TCP — BGP**  
  Objetivo: Sessão BGP (usada em Direct Connect, Transit Gateway, peering).  
  Recomendações: Proteger e monitorar; abrir apenas entre peers autorizados.

### Serviços de VPN

- **1194/UDP — OpenVPN**  
  Objetivo: Túnel VPN (exemplo de porta).  
  Recomendações: Se usar VPN, preferir protocolos modernos (WireGuard) e restringir acesso.

- **51820/UDP — WireGuard**  
  Objetivo: Túnel VPN moderno e performático.  
  Recomendações: Abrir apenas entre pares confiáveis; usar chaves e ACLs.

- **500/UDP e 4500/UDP — IPsec (IKE / NAT-T)**  
  Objetivo: VPNs IPsec para site-to-site.  
  Recomendações: Obrigatório para conexões seguras entre datacenters; restringir por peer/BGP.

### Bancos de Dados

- **3306/TCP — MySQL / MariaDB**  
  Objetivo: Banco de dados relacional.  
  Recomendações: Nunca expor ao público; permitir somente de aplicações ou subnets privadas; usar TLS e autenticação forte.

- **5432/TCP — PostgreSQL**  
  Objetivo: Banco de dados relacional.  
  Recomendações: Mesmas do MySQL — acesso restrito, preferir endpoints privados.

- **6379/TCP — Redis**  
  Objetivo: Cache/in-memory store.  
  Recomendações: Não expor publicamente; habilitar autenticação/TLS quando disponível.

- **27017/TCP — MongoDB**  
  Objetivo: Banco de dados NoSQL.  
  Recomendações: Acesso privado somente; usar autenticação e backups.

### Serviços Kubernetes

- **6443/TCP — Kubernetes API Server**  
  Objetivo: Endpoint de controle do cluster k8s.  
  Recomendações: Restringir acesso a IPs administrativos, usar RBAC e logs.

- **2379–2380/TCP — etcd**  
  Objetivo: Armazenamento chave-valor do control plane (k8s).  
  Recomendações: Rede privada somente; TLS obrigatório.

- **10250/TCP — kubelet API**  
  Objetivo: Comunicação com agentes kubelet.  
  Recomendações: Restringir e usar TLS.

### Serviços de Container e Registry

- **5000/TCP — Docker Registry**  
  Objetivo: Repositório de imagens container privado.  
  Recomendações: Proteger com auth e TLS; ou usar registries gerenciadas (ECR/GCR/ACR).

### Serviços de Observabilidade

- **9090/TCP — Prometheus**  
  Objetivo: Servidor de coleta de métricas.  
  Recomendações: Endpoints de métricas internamente; exponha dashboards via Grafana com autenticação.

- **3000/TCP — Grafana**  
  Objetivo: Dashboards e visualização.  
  Recomendações: Proteger com auth, VPN ou WAF; não deixar sem autenticação.

- **9100/TCP — Node Exporter**  
  Objetivo: Métricas de host para Prometheus.  
  Recomendações: Acesso interno apenas.

- **9200/TCP — Elasticsearch**  
  Objetivo: Busca/indexação de logs e eventos.  
  Recomendações: Não expor publicamente; usar auth/LDAP/TLS e filtros.

### Diagnóstico

- **ICMP (protocolo, não porta) — ping/traceroute**  
  Objetivo: Diagnóstico de conectividade (latência, perda de pacotes).  
  Recomendações: Permitir internamente; limitar/monitorar exposição pública.

## Boas Práticas Aplicadas ao Projeto

- **Princípio do menor privilégio**: Abrir somente portas necessárias.  
- **Isolamento**: Serviços sensíveis em subnets privadas e somente acessíveis por aplicações autorizadas ou via bastion/VPN.  
- **Criptografia**: Usar TLS para serviços expostos (HTTPS, DB TLS).  
- **Auditoria**: Registrar regras de firewall/SG e mudanças (IaC + logs).  
- **Automação**: Gerenciar regras de portas com Terraform/Ansible (versionamento e revisão em PR).  
- **Monitoramento**: Alertas para alterações inesperadas em regras de rede ou tráfego anômalo.  
- **Documentação**: Registrar no README/inventory quais serviços e portas estão ativas em cada ambiente.