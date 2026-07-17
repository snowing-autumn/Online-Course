package com.snowinguniverse.onlinecourse.config;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * 数据库连接测试类
 * 用于验证数据库连接是否正常
 */
@Slf4j
@Component
public class DatabaseConnectionTest implements CommandLineRunner {

    @Autowired
    private DataSource dataSource;

    @Override
    public void run(String... args) throws Exception {
        try (Connection connection = dataSource.getConnection()) {
            log.info("✅ 数据库连接成功！");
            log.info("数据库URL: {}", connection.getMetaData().getURL());
            log.info("数据库驱动: {}", connection.getMetaData().getDriverName());
            log.info("数据库版本: {}", connection.getMetaData().getDatabaseProductVersion());
            
            // 测试查询
            try (Statement statement = connection.createStatement();
                 ResultSet resultSet = statement.executeQuery("SELECT DATABASE() as current_db, VERSION() as version")) {
                if (resultSet.next()) {
                    log.info("当前数据库: {}", resultSet.getString("current_db"));
                    log.info("MySQL版本: {}", resultSet.getString("version"));
                }
            }
            
            // 测试表是否存在
            try (Statement statement = connection.createStatement();
                 ResultSet resultSet = statement.executeQuery("SHOW TABLES")) {
                log.info("数据库中的表：");
                while (resultSet.next()) {
                    log.info("  - {}", resultSet.getString(1));
                }
            }
            
        } catch (Exception e) {
            log.error("❌ 数据库连接失败: {}", e.getMessage());
            throw e;
        }
    }
}
