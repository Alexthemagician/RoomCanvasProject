CREATE DATABASE room_canvas;

USE room_canvas;

CREATE TABLE IF NOT EXISTS users (
	`id` BIGINT NOT NULL AUTO_INCREMENT,
    `username` VARCHAR(255) DEFAULT NULL,
    `email` VARCHAR(255) DEFAULT NULL,
    `password_hash` VARCHAR(255) DEFAULT NULL,
    `project_id` BIGINT DEFAULT NULL,
    `created_at` datetime(6) DEFAULT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1;

CREATE TABLE IF NOT EXISTS projects (
	`id` BIGINT NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT NOT NULL,
    `name` VARCHAR(255) DEFAULT NULL,
    `thumbnail_url` VARCHAR(255) DEFAULT NULL,
    `created_at` datetime(6) DEFAULT NULL,
    `updated_at` datetime(6) DEFAULT NULL,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1;

CREATE TABLE IF NOT EXISTS rooms (
	 `id` BIGINT NOT NULL AUTO_INCREMENT,
      `project_id` BIGINT NOT NULL,
      `width` INT NOT NULL,
      `length` INT NOT NULL,
      `height` INT NOT NULL,
      `measurement_unit` VARCHAR(20),
      `wall_material_id` BIGINT NOT NULL,
      `floor_material_id` BIGINT NOT NULL,
      PRIMARY KEY (`id`),
      FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1;

CREATE TABLE IF NOT EXISTS furniture_items (
	`id` BIGINT NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(255) NOT NULL,
    `category` VARCHAR(255) NOT NULL,
    `description` VARCHAR(255) NOT NULL,
    `model_url` VARCHAR(255) NOT NULL,
    `thumbnail_url` VARCHAR(255) NOT NULL,
    `width` INT NOT NULL,
    `depth` INT NOT NULL,
    `height` INT NOT NULL,
    `price` VARCHAR(255) NOT NULL,
    `retailer` VARCHAR(255) NOT NULL,
    `product_url` VARCHAR(255) NOT NULL,
    `hsl_value` VARCHAR(6) NOT NULL,
    `material_id` BIGINT NOT NULL,
    PRIMARY KEY (`id`)    
) ENGINE=InnoDB AUTO_INCREMENT=1;

CREATE TABLE IF NOT EXISTS placed_items (
	`id` BIGINT NOT NULL AUTO_INCREMENT,
    `room_id` BIGINT NOT NULL,
    `furniture_item_id` BIGINT NOT NULL,
    `position_x` DOUBLE NOT NULL,
    `position_y` DOUBLE NOT NULL,
    `position_z` DOUBLE NOT NULL,
    `rotation_x` DOUBLE NOT NULL,
    `rotation_y` DOUBLE NOT NULL,
    `rotation_z` DOUBLE NOT NULL,
    `scale_x` DOUBLE NOT NULL,
    `scale_y` DOUBLE NOT NULL,
    `scale_z` DOUBLE NOT NULL,
    `hsl_value` VARCHAR(6) NOT NULL,
    `material_id` BIGINT NOT NULL,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`),
    FOREIGN KEY (`furniture_item_id`) REFERENCES `furniture_items` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1;

CREATE TABLE IF NOT EXISTS materials (
	`id` BIGINT NOT NULL AUTO_INCREMENT,
    `rgba_map_url` VARCHAR(255) NOT NULL,
    `arm_map_url` VARCHAR(255) NOT NULL,
    `emissive_map_url` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1;

ALTER TABLE placed_items
ADD FOREIGN KEY (`material_id`) REFERENCES `materials` (`id`);





