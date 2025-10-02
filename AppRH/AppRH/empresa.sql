CREATE TABLE empresa (
    -- Id: Chave primária, gerada automaticamente pelo banco (AUTO_INCREMENT)
    id BIGINT NOT NULL AUTO_INCREMENT,

    -- Nome da empresa: Corresponde ao atributo 'nomeEmpresa'
    nome_empresa VARCHAR(255) NOT NULL,

    -- CNPJ: Corresponde ao atributo 'cnpj'. Definido como UNIQUE
    -- para evitar duplicidade, e com tamanho suficiente para CNPJ formatado.
    cnpj VARCHAR(18) NOT NULL UNIQUE,

    -- E-mail: Corresponde ao atributo 'email'
    email VARCHAR(255) NOT NULL,

    -- Telefone: Corresponde ao atributo 'telefone'
    telefone VARCHAR(20) NOT NULL,

    -- Responsável: Corresponde ao atributo 'responsavel'
    responsavel VARCHAR(255) NOT NULL,

    -- Define a chave primária
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;