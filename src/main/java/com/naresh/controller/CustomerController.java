package com.naresh.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.naresh.model.Customer;
import com.naresh.service.ICustomerService;

@Controller
public class CustomerController {
	@Autowired
	private ICustomerService service;
	@GetMapping("/cxinfo")
	public String getAllCxData(Model model) {
		List<Customer> cx = service.getCustomerInfo();
		model.addAttribute("customer", cx);
		return "customerinfo";
	}
	
	@GetMapping("/showForm")
	public String getForm(Model model) {
		model.addAttribute("customer", new Customer());
		return "showform";
	}
	
	@PostMapping("/registerCustomer")
	public String registerCx(Customer customer,Model model) {
		service.registerCustomer(customer);
		return "redirect:/cxinfo";
	}
	@GetMapping("updateForm")
	public String updateCx(@RequestParam("cxid")Integer id,Model model){
		Customer cxCustomer=service.fetchCxById(id);
		model.addAttribute("customer", cxCustomer);
		return "updateform";
	}
	@GetMapping("deleteForm")
	public String deleteCx(@RequestParam("cxid")Integer id,Model model){
		service.deleteCxRecord(id);
		return "redirect:/cxinfo";
	}
	
}
