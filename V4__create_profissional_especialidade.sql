create table profissional_especialidade (

id_profissional integer references profissionais(id),

id_especialidade integer references especialidades(id),

primary key (id_profissional, id_especialidade)

)