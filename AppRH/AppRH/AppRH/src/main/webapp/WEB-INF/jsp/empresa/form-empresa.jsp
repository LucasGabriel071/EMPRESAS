<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<h1>Cadastrar Nova Empresa</h1>

<%-- Exibe a mensagem de feedback do Controller, se houver --%>
<c:if test="${not empty mensagem}">
    <div class="alert alert-info">${mensagem}</div>
</c:if>

<%-- Usa form:form para ligar o formulário ao objeto 'empresa' do Controller --%>
<form:form method="post" action="cadastrarEmpresa" modelAttribute="empresa">

    <div>
        <label for="nomeEmpresa">Nome da Empresa:</label>
        <%-- form:input mapeia para o atributo 'nomeEmpresa' --%>
        <form:input path="nomeEmpresa" />
        <%-- Exibe erros de validação --%>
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

    <button type="submit">Cadastrar Empresa</button>
</form:form>