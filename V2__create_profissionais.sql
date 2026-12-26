create table profissionais (

	id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

	id_usuario INTEGER not null unique,

	constraint fk_usuario 

		foreign key (id_usuario)

		references usuarios(id),

	nome_completo VARCHAR(255) not null,

	data_nascimento DATE not null,

	registro_profissional VARCHAR(50) not null unique,

	tipo_registro VARCHAR(50) not null,

	telefone VARCHAR(20) not null,

	ativo BOOLEAN not null default true,

	criado_em TIMESTAMP not null default CURRENT_TIMESTAMP,

	atualizado_em TIMESTAMP

	)