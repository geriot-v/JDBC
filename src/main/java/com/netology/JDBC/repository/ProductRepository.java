package com.netology.JDBC.repository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.stereotype.Repository;

import jakarta.annotation.PostConstruct;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.stream.Collectors;

@Repository
public class ProductRepository {

    @Autowired
    private NamedParameterJdbcTemplate namedParameterJdbcTemplate;

    private String getProductsByNameSql;

    @PostConstruct
    public void init() {
        getProductsByNameSql = read("get_products_by_name.sql");
    }

    public List<String> getProductName(String name) {
        var params = new org.springframework.jdbc.core.namedparam.MapSqlParameterSource();
        params.addValue("name", name);
        return namedParameterJdbcTemplate.queryForList(getProductsByNameSql, params, String.class);
    }

    private static String read(String scriptFileName) {
        try (InputStreamReader isr = new InputStreamReader(
                new ClassPathResource(scriptFileName).getInputStream(), StandardCharsets.UTF_8);
             BufferedReader reader = new BufferedReader(isr)) {
            return reader.lines().collect(Collectors.joining("\n"));
        } catch (IOException e) {
            throw new RuntimeException("Could not read SQL script: " + scriptFileName, e);
        }
    }
}