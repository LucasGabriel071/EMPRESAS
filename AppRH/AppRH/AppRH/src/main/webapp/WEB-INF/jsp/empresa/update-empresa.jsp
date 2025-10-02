<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<h1>Atualizar Dados da Empresa</h1>

<%-- Exibe a mensagem de feedback --%>
<c:if test="${not empty mensagem}">
    <div class="alert alert-info">${mensagem}</div>
</c:if>

<%-- O action usa o ID da empresa. modelAttribute 'empresa' é o objeto pré-preenchido --%>
<form:form method="post" action="editar-empresa/${empresa.id}" modelAttribute="empresa">

    <%-- Campo ID Oculto (MUITO IMPORTANTE para o update) --%>
    <form:hidden path="id" />

    <div>
        <label for="nomeEmpresa">Nome da Empresa:</label>
        <%-- O form:input preenche o campo com o valor atual --%>
        <form:input path="nomeEmpresa" />
        <form:errors path="nomeEmpresa" cssClass="text-danger" />
    </div>

    <div>
        <label for="cnpj">CNPJ:</label>
        <form:input path="cnpj" />
        <form:errors path="cnpj" cssClass="text-danger" />
    </div>

    <div>
        <label for="email">E-mail:</label>
        <form:input path="email" type="email" />
        <form:errors path="email" cssClass="text-danger" />
    </div>

    <div>
        <label for="telefone">Telefone:</label>
        <form:input path="telefone" />
        <form:errors path="telefone" cssClass="text-danger" />
    </div>

    <div>
        <label for="responsavel">Responsável:</label>
        <form:input path="responsavel" />
        <form:errors path="responsavel" cssClass="text-danger" />
    </div>

    <button type="submit">Atualizar Empresa</button>
</form:form>