
-- papéis (cargos)
create table roles (

	id_role integer GENERATED ALWAYS AS IDENTITY primary key,
	nome text unique not null,
	descricao VARCHAR(255) not null,
	ativo boolean not null default true,
	criado_em TIMESTAMP not null default CURRENT_TIMESTAMP,
	atualizado_em TIMESTAMP

);

-- permissões (ações)
create table permissoes (

	id_permissao integer GENERATED ALWAYS AS IDENTITY primary key,
	nome text unique not null,
	descricao VARCHAR(255) not null,
	ativo boolean not null default true,
	criado_em TIMESTAMP not null default CURRENT_TIMESTAMP,
	atualizado_em TIMESTAMP

);


-- Tabela de junção: quais permissões cada role tem
create table role_permissoes (

	id_role integer references roles(id_role),
	id_permissao integer references permissoes(id_permissao),
	primary key (id_role, id_permissao)

);

create table usuario_roles (
	
	id_usuario integer references usuarios(id),
	id_role integer references roles(id_role),
	primary key (id_usuario, id_role)

);