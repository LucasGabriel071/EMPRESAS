<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<h1>Lista de Empresas Parceiras</h1>

<%-- Exibe a mensagem de feedback após cadastro/edição/deleção --%>
<c:if test="${not empty mensagem}">
    <div class="alert alert-success">${mensagem}</div>
</c:if>

<a href="cadastrarEmpresa" class="btn btn-primary">Cadastrar Nova Empresa</a>

<table class="table">
    <thead>
        <tr>
            <th>ID</th>
            <th>Nome</th>
            <th>CNPJ</th>
            <th>E-mail</th>
            <th>Telefone</th>
            <th>Responsável</th>
            <th>Ações</th>
        </tr>
    </thead>
    <tbody>
        <%-- c:forEach itera sobre a lista 'empresas' do Model --%>
        <c:forEach items="${empresas}" var="empresa">
            <tr>
                <td>${empresa.id}</td>
                <td>${empresa.nomeEmpresa}</td>
                <td>${empresa.cnpj}</td>
                <td>${empresa.email}</td>
                <td>${empresa.telefone}</td>
                <td>${empresa.responsavel}</td>
                <td>
                    <%-- Link para edição, usando o ID no path --%>
                    <a href="editar-empresa/${empresa.id}" class="btn btn-warning">Editar</a>
                    
                    <%-- Link para deleção, usando o ID como parâmetro de query --%>
                    <a href="deletarEmpresa?id=${empresa.id}" class="btn btn-danger" 
                       onclick="return confirm('Tem certeza que deseja excluir esta empresa?');">Deletar</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>