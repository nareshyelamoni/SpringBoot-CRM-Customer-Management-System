package com.naresh.repo;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.naresh.model.Customer;
@Repository
public interface ICustomerRepo extends CrudRepository<Customer, Integer> {

}
