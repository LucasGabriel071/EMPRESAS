package com.app.rh.controllers;

import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.app.rh.models.Empresa;
import com.app.rh.repository.EmpresaRepository;

@Controller
public class EmpresaControllers {

    @Autowired
    private EmpresaRepository er; // Injeção de dependência do Repository

    // --- CADASTRO/INSERÇÃO DE EMPRESA ---

    // Exibe o formulário de cadastro (GET)
    @RequestMapping(value = "/cadastrarEmpresa", method = RequestMethod.GET)
    public String form(Empresa empresa) { // Adicionado 'Empresa empresa' para o Thymeleaf
        return "empresa/form-empresa";
    }

    // Processa o cadastro (POST)
    @RequestMapping(value = "/cadastrarEmpresa", method = RequestMethod.POST)
    public String form(@Valid Empresa empresa, BindingResult result, RedirectAttributes attributes) {
        if (result.hasErrors()) {
            attributes.addFlashAttribute("mensagem", "Verifique os campos!");
            return "redirect:/cadastrarEmpresa";
        }
        
        er.save(empresa);
        attributes.addFlashAttribute("mensagem", "Empresa cadastrada com sucesso!");
        return "redirect:/empresas"; // Redireciona para a listagem
    }

    // --- LISTAGEM DE EMPRESAS ---

    @RequestMapping("/empresas")
    public ModelAndView listaEmpresas() {
        ModelAndView mv = new ModelAndView("empresa/lista-empresa");
        Iterable<Empresa> empresas = er.findAll();
        mv.addObject("empresas", empresas);
        return mv;
    }

    // --- DELEÇÃO DE EMPRESA ---

    @RequestMapping("/deletarEmpresa")
    public String deletarEmpresa(long id) {
        Empresa empresa = er.findById(id);
        er.delete(empresa);
        return "redirect:/empresas";
    }

    // --- EDIÇÃO/UPDATE DE EMPRESA ---

    // 1. Exibe o formulário de edição pré-preenchido (GET)
    @RequestMapping(value = "/editar-empresa/{id}", method = RequestMethod.GET)
    public ModelAndView editarEmpresa(@PathVariable("id") long id) {
        Empresa empresa = er.findById(id);
        ModelAndView mv = new ModelAndView("empresa/update-empresa");
        mv.addObject("empresa", empresa);
        return mv;
    }

    // 2. Processa a atualização (POST)
    @RequestMapping(value = "/editar-empresa/{id}", method = RequestMethod.POST)
    public String updateEmpresa(@Valid Empresa empresa, BindingResult result, RedirectAttributes attributes) {
        if (result.hasErrors()) {
            attributes.addFlashAttribute("mensagem", "Verifique os campos!");
            // Retorna ao formulário de edição em caso de erro
            return "redirect:/editar-empresa/" + empresa.getId();
        }
        
        // O método save() do CrudRepository é usado para inserção e atualização.
        // Se a entidade tiver um 'id', ele atualiza; caso contrário, insere.
        er.save(empresa);
        attributes.addFlashAttribute("mensagem", "Empresa alterada com sucesso!");
        return "redirect:/empresas"; // Redireciona para a listagem
    }
}