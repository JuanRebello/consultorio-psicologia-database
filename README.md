# Consultório de Psicologia — Database

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-334155?style=for-the-badge&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-EAB308?style=for-the-badge)

## Sobre o projeto

Projeto de modelagem e implementação de um banco de dados relacional para um consultório de psicologia, desenvolvido com PostgreSQL e SQL nativo.

O objetivo é construir uma base de dados consistente, organizada e preparada para a futura integração com uma aplicação web, contemplando gestão de usuários, profissionais, especialidades, pacientes, prontuários e controle de acesso.

O desenvolvimento é incremental, com foco em integridade referencial, manutenção, segurança e versionamento da estrutura do banco de dados.

## Tecnologias utilizadas

| Tecnologia | Finalidade |
| --- | --- |
| PostgreSQL | Sistema gerenciador de banco de dados relacional |
| SQL | Definição da estrutura e das restrições do banco |
| DBeaver | Desenvolvimento e administração do banco de dados |
| Git e GitHub | Controle de versão dos scripts SQL |

## Arquitetura do banco de dados

A estrutura inicial é dividida em dois módulos: gestão de usuários e profissionais, e controle de acesso baseado em papéis (RBAC).

| Tabela | Responsabilidade |
| --- | --- |
| `usuarios` | Identidade, credenciais e situação dos usuários |
| `profissionais` | Cadastro e identificação dos profissionais |
| `especialidades` | Catálogo de especialidades |
| `profissional_especialidade` | Associação entre profissionais e especialidades |
| `roles` | Papéis de acesso do sistema |
| `permissoes` | Catálogo de ações autorizáveis |
| `usuario_roles` | Associação entre usuários e papéis |
| `role_permissoes` | Associação entre papéis e permissões |

### Diagrama entidade-relacionamento

```mermaid
erDiagram
    usuarios ||--o| profissionais : possui
    profissionais ||--o{ profissional_especialidade : possui
    especialidades ||--o{ profissional_especialidade : compoe
    usuarios ||--o{ usuario_roles : recebe
    roles ||--o{ usuario_roles : atribuido
    roles ||--o{ role_permissoes : agrega
    permissoes ||--o{ role_permissoes : integra
```

### Controle de acesso — RBAC

O modelo Role-Based Access Control separa usuários, papéis e permissões, permitindo que um usuário possua múltiplos papéis e que cada papel reúna diferentes permissões.

Essa abordagem evita vincular diretamente as permissões a cada usuário e permite alterar as associações sem modificar a estrutura das tabelas.

O esquema relacional fornece a base para a autorização. A aplicação efetiva das regras de acesso será implementada posteriormente no backend.

## Decisões técnicas

- Uso de `GENERATED ALWAYS AS IDENTITY` para geração de identificadores.
- Chaves primárias e estrangeiras para garantir integridade referencial.
- Chaves primárias compostas nas tabelas associativas para impedir vínculos duplicados.
- Restrições `UNIQUE`, `NOT NULL` e valores `DEFAULT` para consistência dos dados.
- Separação entre identidade de usuário e cadastro profissional.
- Relacionamentos 1:1 (opcional do lado do usuário) e N:N por meio de tabelas associativas.
- Campos de controle de ativação e timestamps de criação e atualização nas entidades principais. O preenchimento de atualização deverá ser tratado pela aplicação ou pelo banco.
- Scripts SQL organizados em ordem de dependência e versionados com Git.

## Como executar localmente

### Pré-requisitos

- PostgreSQL instalado e em execução.
- DBeaver ou outro cliente SQL compatível.
- Git (opcional, para clonar o repositório).

### Configuração

1. Clone ou baixe este repositório.
2. Crie um banco de dados PostgreSQL vazio:

```sql
CREATE DATABASE consultorio_psicologia;
```

3. Conecte-se ao banco `consultorio_psicologia` pelo DBeaver.
4. Execute os scripts SQL na seguinte ordem de dependência:

| Ordem | Script / módulo |
| --- | --- |
| 1 | Criação de `usuarios` |
| 2 | Criação de `profissionais` |
| 3 | Criação de `especialidades` |
| 4 | Criação de `profissional_especialidade` |
| 5 | Módulo RBAC: `roles`, `permissoes`, `role_permissoes` e `usuario_roles` |

> Os scripts de criação devem ser executados em um banco vazio. A integração automatizada com Flyway está prevista para uma etapa futura.

## Segurança e privacidade

Por se tratar de um sistema destinado à área da saúde, o projeto considera a necessidade de proteção de dados pessoais e informações clínicas sensíveis, conforme os princípios da LGPD.

Estão previstos controles de acesso aos prontuários, compartilhamento autorizado de informações e auditoria de operações. O perfil administrativo não deverá receber acesso irrestrito aos registros clínicos apenas por possuir privilégios administrativos.

Este repositório destina-se à estrutura do banco de dados. Dados reais de pacientes, credenciais e registros clínicos não devem ser publicados.

## Roadmap

- [x] Modelagem de usuários e profissionais
- [x] Cadastro e relacionamento de especialidades
- [x] Estrutura relacional de controle de acesso (RBAC)
- [ ] Cadastro de pacientes
- [ ] Prontuários, anamneses e sessões
- [ ] Registros privativos e compartilhamento autorizado
- [ ] Logs de auditoria
- [ ] Dados fictícios e testes de integridade
- [ ] Integração com Java, Spring Boot e Spring Data JPA
- [ ] Autenticação e autorização com Spring Security
- [ ] Migrações automatizadas com Flyway
- [ ] Interface web com React e TypeScript

## Autor

**Juan Phelipe Mota Rebello**

Estudante de Análise e Desenvolvimento de Sistemas, com foco em desenvolvimento backend, Java, Spring Boot e bancos de dados relacionais.

[GitHub — JuanRebello](https://github.com/JuanRebello)

---

Projeto em desenvolvimento contínuo, com foco na aplicação prática de conceitos de engenharia de software e modelagem de dados.
