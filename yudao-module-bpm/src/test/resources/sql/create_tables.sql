CREATE TABLE IF NOT EXISTS `bpm_user_group` (
                                                `id` BIGINT NOT NULL AUTO_INCREMENT,
                                                `name` VARCHAR(63) NOT NULL,
    `description` VARCHAR(255) NOT NULL,
    `status` TINYINT NOT NULL,
    `user_ids` VARCHAR(255) NOT NULL,
    `creator` VARCHAR(64) DEFAULT '',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` VARCHAR(64) DEFAULT '',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` BIT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
    ) COMMENT='用户组';

CREATE TABLE IF NOT EXISTS `bpm_category` (
                                              `id` BIGINT NOT NULL AUTO_INCREMENT,
                                              `name` VARCHAR(63) NOT NULL,
    `code` VARCHAR(63) NOT NULL,
    `description` VARCHAR(255) NOT NULL,
    `status` TINYINT NOT NULL,
    `sort` INT NOT NULL,
    `creator` VARCHAR(64) DEFAULT '',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` VARCHAR(64) DEFAULT '',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` BIT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
    ) COMMENT='分类';

CREATE TABLE IF NOT EXISTS `bpm_form` (
                                          `id` BIGINT NOT NULL AUTO_INCREMENT,
                                          `name` VARCHAR(63) NOT NULL,
    `status` TINYINT NOT NULL,
    `fields` VARCHAR(255) NOT NULL,
    `conf` VARCHAR(255) NOT NULL,
    `remark` VARCHAR(255),
    `creator` VARCHAR(64) DEFAULT '',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` VARCHAR(64) DEFAULT '',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` BIT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
    ) COMMENT='动态表单';
