-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: localhost    Database: simple25
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `accion`
--

DROP TABLE IF EXISTS `accion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accion` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `extra` text COLLATE utf8mb4_unicode_ci,
  `proceso_id` int unsigned NOT NULL,
  `exponer_variable` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_trigger_proceso1` (`proceso_id`),
  CONSTRAINT `fk_trigger_proceso1` FOREIGN KEY (`proceso_id`) REFERENCES `proceso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accion`
--

LOCK TABLES `accion` WRITE;
/*!40000 ALTER TABLE `accion` DISABLE KEYS */;
INSERT INTO `accion` VALUES (1,'asd','rest','{\"var_response\":\"asdasd\",\"url\":\"asd\",\"uri\":\"asd\",\"tipoMetodo\":\"POST\",\"timeout\":\"12\",\"timeout_reintentos\":\"3\",\"paramType\":\"json\",\"request\":\"[asdas]\",\"header\":null,\"idSeguridad\":null}',1,0),(2,'citizenPending','rest','{\"var_response\":\"respuesta_citizenPending\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/citizenPending\\/@!rut\",\"tipoMetodo\":\"GET\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"json\",\"request\":null,\"header\":null,\"idSeguridad\":null}',1,0),(3,'getProcedure','rest','{\"var_response\":\"respuesta_getProcedure\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/getProcedure\",\"tipoMetodo\":\"GET\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"json\",\"request\":null,\"header\":null,\"idSeguridad\":null}',1,0),(4,'getSignature','rest','{\"var_response\":\"respuesta_getSignature\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/getSignature\",\"tipoMetodo\":\"GET\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"json\",\"request\":null,\"header\":null,\"idSeguridad\":null}',1,0),(5,'messageStatus','rest','{\"var_response\":\"respuesta_messageStatus\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/messageStatus\\/@@message_data_id\",\"tipoMetodo\":\"GET\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"json\",\"request\":null,\"header\":null,\"idSeguridad\":null}',1,0),(6,'sendMessage','rest','{\"var_response\":\"respuesta_sendMessage\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/sendMessage\",\"tipoMetodo\":\"POST\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"form_params\",\"request\":\"{\\r\\n  \\\"recipients\\\": [\\r\\n    {\\\"rol_unico\\\": 33333333}\\r\\n  ],\\r\\n  \\\"message_type\\\": \\\"NT\\\",\\r\\n  \\\"procedure_code\\\": \\\"PA-MUN00459-00071\\\", \\r\\n  \\\"procedure_stage\\\": 2,\\r\\n  \\\"signature_uid\\\": \\\"bd9b9acd-67b2-4b23-8e8b-40ae9018d346\\\",\\r\\n  \\\"subject\\\": \\\"Mensaje Prueba - SIMPLE-PISEE2-Notificador DEMO\\\",\\r\\n  \\\"content\\\": \\\"Prueba del paso a producci\\u00f3n de equipo de Notificador enviando un mensaje desde Simple y el nodo, ejecutado en abril de 2025 Importante: este es un mensaje de prueba y no tienen validez.\\\",\\r\\n  \\\"content_type\\\": \\\"text\\/html\\\",\\r\\n\\\"webhook_url\\\": null\\r\\n}\",\"header\":null,\"idSeguridad\":null}',1,0);
/*!40000 ALTER TABLE `accion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acontecimiento`
--

DROP TABLE IF EXISTS `acontecimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acontecimiento` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `estado` tinyint NOT NULL,
  `evento_externo_id` int unsigned NOT NULL,
  `etapa_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ac_etapa_foreign_key` (`etapa_id`),
  KEY `ac_evento_externo_foreign_key` (`evento_externo_id`),
  CONSTRAINT `ac_etapa_foreign_key` FOREIGN KEY (`etapa_id`) REFERENCES `etapa` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ac_evento_externo_foreign_key` FOREIGN KEY (`evento_externo_id`) REFERENCES `evento_externo` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acontecimiento`
--

LOCK TABLES `acontecimiento` WRITE;
/*!40000 ALTER TABLE `acontecimiento` DISABLE KEYS */;
/*!40000 ALTER TABLE `acontecimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `anuncio`
--

DROP TABLE IF EXISTS `anuncio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `anuncio` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `texto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('critica','informativa','warning') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `active_on_front` tinyint(1) NOT NULL DEFAULT '0',
  `active_on_backend` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `anuncio`
--

LOCK TABLES `anuncio` WRITE;
/*!40000 ALTER TABLE `anuncio` DISABLE KEYS */;
/*!40000 ALTER TABLE `anuncio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auditoria_operaciones`
--

DROP TABLE IF EXISTS `auditoria_operaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria_operaciones` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `fecha` datetime NOT NULL,
  `motivo` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `detalles` mediumtext COLLATE utf8mb4_unicode_ci,
  `operacion` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario` varchar(390) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proceso` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cuenta_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_cuenta` (`cuenta_id`),
  CONSTRAINT `fk_cuenta` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_operaciones`
--

LOCK TABLES `auditoria_operaciones` WRITE;
/*!40000 ALTER TABLE `auditoria_operaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `auditoria_operaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `avanzar_tramites`
--

DROP TABLE IF EXISTS `avanzar_tramites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avanzar_tramites` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cuenta_id` int unsigned NOT NULL,
  `cuenta_nombre_largo` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proceso_id` int unsigned NOT NULL,
  `proceso_nombre` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tramite_id` int unsigned NOT NULL,
  `etapa_id` int unsigned NOT NULL,
  `error` tinyint NOT NULL DEFAULT '0',
  `tipo_error` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_avanzar_tramites_cuenta1` (`cuenta_id`),
  KEY `fk_avanzar_tramites_proceso1` (`proceso_id`),
  KEY `fk_avanzar_tramites_tramite1` (`tramite_id`),
  CONSTRAINT `fk_avanzar_tramites_cuenta1` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_avanzar_tramites_proceso1` FOREIGN KEY (`proceso_id`) REFERENCES `proceso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_avanzar_tramites_tramite1` FOREIGN KEY (`tramite_id`) REFERENCES `tramite` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avanzar_tramites`
--

LOCK TABLES `avanzar_tramites` WRITE;
/*!40000 ALTER TABLE `avanzar_tramites` DISABLE KEYS */;
/*!40000 ALTER TABLE `avanzar_tramites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campo`
--

DROP TABLE IF EXISTS `campo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campo` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `readonly` tinyint NOT NULL DEFAULT '0',
  `valor_default` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `posicion` int unsigned NOT NULL,
  `tipo` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `formulario_id` int unsigned NOT NULL,
  `etiqueta` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `ayuda` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `validacion` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dependiente_tipo` enum('string','regex','numeric') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'string',
  `dependiente_campo` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dependiente_valor` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `datos` mediumtext COLLATE utf8mb4_unicode_ci,
  `documento_id` int unsigned DEFAULT NULL,
  `extra` text COLLATE utf8mb4_unicode_ci,
  `dependiente_relacion` enum('==','!=','>','<','>=','<=') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '==',
  `condiciones_extra_visible` text COLLATE utf8mb4_unicode_ci,
  `agenda_campo` bigint DEFAULT NULL,
  `exponer_campo` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_campo_formulario1` (`formulario_id`),
  KEY `fk_campo_documento1` (`documento_id`),
  CONSTRAINT `campo_ibfk_1` FOREIGN KEY (`formulario_id`) REFERENCES `formulario` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `campo_ibfk_2` FOREIGN KEY (`documento_id`) REFERENCES `documento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campo`
--

LOCK TABLES `campo` WRITE;
/*!40000 ALTER TABLE `campo` DISABLE KEYS */;
INSERT INTO `campo` VALUES (1,'67f52cd5afa13',1,'',0,'paragraph',1,'<b>id prueba: @!tramite_id</b><br><b>RESPUESTAS DEL NODO</b><br><br>\r\n<b>RESPUESTA GET PROCEDURE: </b>@@respuesta_getProcedure\r\n<br><hr>\r\n<b>RESPUESTA GET SIGNATURE: </b>@@respuesta_getSignature\r\n<br><hr>\r\n<b>RESPUESTA SEND MESSAGE: </b>@@respuesta_sendMessage','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(2,'68123442eadfd',1,'',1,'paragraph',1,'<br><hr>','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(3,'resolucion',1,'',2,'documento',1,'RESOLUCIÓN GENERADA DE EJEMPLO','','','string',NULL,NULL,NULL,NULL,'{\"regenerar\":\"0\"}','==',NULL,NULL,0),(4,'68123471c170b',1,'',3,'paragraph',1,'<br><hr>','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(5,'file_adjunto',0,'',4,'file',1,'ESTE ES UN FILE ADJUNTO','','required','string',NULL,NULL,NULL,NULL,'{\"maxfilesize\":\"15\",\"filetypes\":[\"jpg\",\"jpeg\",\"png\",\"gif\",\"pdf\",\"doc\",\"docx\",\"xls\",\"xlsx\",\"mpp\",\"vsd\",\"ppt\",\"pptx\",\"zip\",\"rar\",\"odt\",\"odp\",\"ods\",\"odg\",\"kmz\"]}','==',NULL,NULL,0),(6,'6812345545c07',1,'',5,'paragraph',1,'<br><hr>','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(7,'file_transfer',0,'',6,'file_s3',1,'ESTE ES UN FILE TRANSFER DE ADJUNTO','','required','string',NULL,NULL,NULL,NULL,'{\"block_size\":\"5242880\",\"filetypes\":[\"jpg\",\"jpeg\",\"png\",\"gif\",\"pdf\",\"doc\",\"docx\",\"xls\",\"xlsx\",\"mpp\",\"vsd\",\"ppt\",\"pptx\",\"zip\",\"rar\",\"odt\",\"odp\",\"ods\",\"odg\"],\"max_size\":\"5\"}','==',NULL,NULL,0),(8,'6812345bb6c07',1,'',7,'paragraph',1,'<br><hr>','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(9,'prueba',0,'',8,'text',1,'prueba','','required','string',NULL,NULL,NULL,NULL,NULL,'==',NULL,NULL,0);
/*!40000 ALTER TABLE `campo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon_ref` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuenta_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_categoria_cuenta1` (`cuenta_id`),
  CONSTRAINT `fk_categoria_cuenta1` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cola_continuar_tramite`
--

DROP TABLE IF EXISTS `cola_continuar_tramite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cola_continuar_tramite` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tramite_id` int DEFAULT NULL,
  `tarea_id` int DEFAULT NULL,
  `request` text COLLATE utf8mb4_unicode_ci,
  `procesado` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cola_continuar_tramite`
--

LOCK TABLES `cola_continuar_tramite` WRITE;
/*!40000 ALTER TABLE `cola_continuar_tramite` DISABLE KEYS */;
/*!40000 ALTER TABLE `cola_continuar_tramite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conexion`
--

DROP TABLE IF EXISTS `conexion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conexion` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tarea_id_origen` int unsigned NOT NULL,
  `tarea_id_destino` int unsigned DEFAULT NULL,
  `tipo` enum('secuencial','evaluacion','paralelo','paralelo_evaluacion','union') COLLATE utf8mb4_unicode_ci NOT NULL,
  `regla` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tarea_origen_destino` (`tarea_id_origen`,`tarea_id_destino`),
  KEY `fk_ruta_tarea` (`tarea_id_origen`),
  KEY `fk_ruta_tarea1` (`tarea_id_destino`),
  CONSTRAINT `conexion_ibfk_1` FOREIGN KEY (`tarea_id_origen`) REFERENCES `tarea` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `conexion_ibfk_2` FOREIGN KEY (`tarea_id_destino`) REFERENCES `tarea` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conexion`
--

LOCK TABLES `conexion` WRITE;
/*!40000 ALTER TABLE `conexion` DISABLE KEYS */;
INSERT INTO `conexion` VALUES (1,1,NULL,'secuencial',NULL);
/*!40000 ALTER TABLE `conexion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `config` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `idpar` int unsigned NOT NULL,
  `endpoint` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_visible` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuenta_id` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,2,'Connectors','Bezier','Curvo',0),(2,2,'Connectors','Straight','Recto',0),(3,2,'Connectors','Flowchart','Diagrama de flujo',0),(4,2,'Connectors','StateMachine','Curvo Ligero',0);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config_general`
--

DROP TABLE IF EXISTS `config_general`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `config_general` (
  `componente` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cuenta` int NOT NULL,
  `llave` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`componente`,`cuenta`,`llave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config_general`
--

LOCK TABLES `config_general` WRITE;
/*!40000 ALTER TABLE `config_general` DISABLE KEYS */;
/*!40000 ALTER TABLE `config_general` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cuenta`
--

DROP TABLE IF EXISTS `cuenta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cuenta` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_largo` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadata` text COLLATE utf8mb4_unicode_ci,
  `mensaje` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logof` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `favicon` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `api_token` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descarga_masiva` tinyint NOT NULL DEFAULT '1',
  `client_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_secret` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ambiente` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'prod',
  `vinculo_produccion` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `entidad` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proposito` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estilo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'app.css',
  `header` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'layouts.header',
  `footer` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'layouts.footer',
  `personalizacion` text COLLATE utf8mb4_unicode_ci,
  `personalizacion_estado` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `seo_tags` varchar(4096) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `analytics` text COLLATE utf8mb4_unicode_ci,
  `ocultar_bandejas` tinyint(1) NOT NULL DEFAULT '0',
  `restriccion_reporteria` tinyint(1) NOT NULL DEFAULT '0',
  `habilitar_usuarios_backend` tinyint(1) NOT NULL DEFAULT '1',
  `dominio_personalizado` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `casilla_unica` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`),
  KEY `vinculo_produccion_idx` (`vinculo_produccion`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cuenta`
--

LOCK TABLES `cuenta` WRITE;
/*!40000 ALTER TABLE `cuenta` DISABLE KEYS */;
INSERT INTO `cuenta` VALUES (1,'Admin','Gobierno Digital',NULL,'mensaje de prueba',NULL,NULL,NULL,'',1,NULL,NULL,'prod',NULL,'2025-09-02 12:24:27','2025-09-02 12:24:27',NULL,NULL,'app.css','layouts.header','layouts.footer',NULL,'0',NULL,NULL,0,0,1,NULL,0,NULL);
/*!40000 ALTER TABLE `cuenta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cuenta_has_config`
--

DROP TABLE IF EXISTS `cuenta_has_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cuenta_has_config` (
  `idpar` int unsigned NOT NULL,
  `config_id` int unsigned NOT NULL,
  `cuenta_id` int unsigned NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cuenta_has_config`
--

LOCK TABLES `cuenta_has_config` WRITE;
/*!40000 ALTER TABLE `cuenta_has_config` DISABLE KEYS */;
/*!40000 ALTER TABLE `cuenta_has_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dato_seguimiento`
--

DROP TABLE IF EXISTS `dato_seguimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dato_seguimiento` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `etapa_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre_etapa` (`nombre`,`etapa_id`),
  KEY `fk_dato_seguimiento_etapa1` (`etapa_id`),
  CONSTRAINT `fk_dato_seguimiento_etapa1` FOREIGN KEY (`etapa_id`) REFERENCES `etapa` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dato_seguimiento`
--

LOCK TABLES `dato_seguimiento` WRITE;
/*!40000 ALTER TABLE `dato_seguimiento` DISABLE KEYS */;
/*!40000 ALTER TABLE `dato_seguimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documento`
--

DROP TABLE IF EXISTS `documento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tipo` enum('blanco','certificado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'blanco',
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contenido` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `servicio` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `servicio_url` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `timbre` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sello_agua` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `firmador_nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `firmador_cargo` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `firmador_servicio` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `firmador_imagen` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `validez` int unsigned DEFAULT NULL,
  `hsm_configuracion_id` int unsigned DEFAULT NULL,
  `proceso_id` int unsigned NOT NULL,
  `subtitulo` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `titulo` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `validez_habiles` tinyint DEFAULT NULL,
  `tamano` enum('letter','legal') COLLATE utf8mb4_unicode_ci DEFAULT 'letter',
  PRIMARY KEY (`id`),
  KEY `hsm_configuracion_id` (`hsm_configuracion_id`),
  KEY `fk_documento_proceso1` (`proceso_id`),
  CONSTRAINT `documento_ibfk_1` FOREIGN KEY (`hsm_configuracion_id`) REFERENCES `hsm_configuracion` (`id`),
  CONSTRAINT `fk_documento_proceso1` FOREIGN KEY (`proceso_id`) REFERENCES `proceso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documento`
--

LOCK TABLES `documento` WRITE;
/*!40000 ALTER TABLE `documento` DISABLE KEYS */;
INSERT INTO `documento` VALUES (1,'certificado','resolución generada','ESTA ES UNA RESOLUCIÓN DE EJEMPLO','EJEMPLO','http://EJEMPLO','','','','','','','',NULL,NULL,1,'EJEMPLO','EJEMPLO',NULL,'legal');
/*!40000 ALTER TABLE `documento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etapa`
--

DROP TABLE IF EXISTS `etapa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `etapa` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tarea_id` int unsigned NOT NULL,
  `usuario_id` int unsigned DEFAULT NULL,
  `pendiente` tinyint NOT NULL,
  `etapa_ancestro_split_id` int unsigned DEFAULT NULL,
  `vencimiento_at` date DEFAULT NULL,
  `vencimiento_avance` enum('pendiente','error','corregido','avanzado') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `ended_at` datetime DEFAULT NULL,
  `tramite_id` int unsigned NOT NULL,
  `extra` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `fk_etapa_tramite1` (`tramite_id`),
  KEY `etapa_ancestro_split_id` (`etapa_ancestro_split_id`),
  KEY `fk_etapa_tarea1` (`tarea_id`),
  KEY `fk_etapa_usuario1` (`usuario_id`),
  CONSTRAINT `etapa_ibfk_1` FOREIGN KEY (`tramite_id`) REFERENCES `tramite` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `etapa_ibfk_2` FOREIGN KEY (`etapa_ancestro_split_id`) REFERENCES `etapa` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_etapa_tarea1` FOREIGN KEY (`tarea_id`) REFERENCES `tarea` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_etapa_usuario1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etapa`
--

LOCK TABLES `etapa` WRITE;
/*!40000 ALTER TABLE `etapa` DISABLE KEYS */;
/*!40000 ALTER TABLE `etapa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento`
--

DROP TABLE IF EXISTS `evento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `regla` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instante` enum('antes','despues','durante') COLLATE utf8mb4_unicode_ci NOT NULL,
  `tarea_id` int unsigned NOT NULL,
  `accion_id` int unsigned NOT NULL,
  `paso_id` int unsigned DEFAULT NULL,
  `evento_externo_id` int unsigned DEFAULT NULL,
  `campo_asociado` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_evento_accion1` (`accion_id`),
  KEY `paso_id` (`paso_id`),
  KEY `fk_evento_tarea1` (`tarea_id`),
  KEY `fke_evento_externo_foreign_key` (`evento_externo_id`),
  CONSTRAINT `evento_ibfk_1` FOREIGN KEY (`accion_id`) REFERENCES `accion` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `evento_ibfk_2` FOREIGN KEY (`paso_id`) REFERENCES `paso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_evento_tarea1` FOREIGN KEY (`tarea_id`) REFERENCES `tarea` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fke_evento_externo_foreign_key` FOREIGN KEY (`evento_externo_id`) REFERENCES `evento_externo` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento`
--

LOCK TABLES `evento` WRITE;
/*!40000 ALTER TABLE `evento` DISABLE KEYS */;
INSERT INTO `evento` VALUES (1,NULL,'antes',1,6,1,NULL,''),(2,NULL,'antes',1,3,1,NULL,''),(3,NULL,'antes',1,4,1,NULL,'');
/*!40000 ALTER TABLE `evento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento_externo`
--

DROP TABLE IF EXISTS `evento_externo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento_externo` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `metodo` enum('GET','POST','PUT') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mensaje` text COLLATE utf8mb4_unicode_ci,
  `regla` text COLLATE utf8mb4_unicode_ci,
  `tarea_id` int unsigned NOT NULL,
  `opciones` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `eetarea_foreign_key` (`tarea_id`),
  CONSTRAINT `eetarea_foreign_key` FOREIGN KEY (`tarea_id`) REFERENCES `tarea` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento_externo`
--

LOCK TABLES `evento_externo` WRITE;
/*!40000 ALTER TABLE `evento_externo` DISABLE KEYS */;
/*!40000 ALTER TABLE `evento_externo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feriado`
--

DROP TABLE IF EXISTS `feriado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feriado` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `fecha_UNIQUE` (`fecha`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feriado`
--

LOCK TABLES `feriado` WRITE;
/*!40000 ALTER TABLE `feriado` DISABLE KEYS */;
/*!40000 ALTER TABLE `feriado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file`
--

DROP TABLE IF EXISTS `file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `file` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('dato','documento','s3') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `llave` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `llave_copia` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `llave_firma` varchar(12) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `validez` int unsigned DEFAULT NULL,
  `tramite_id` int unsigned NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `validez_habiles` tinyint DEFAULT NULL,
  `extra` text COLLATE utf8mb4_unicode_ci,
  `campo_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tipo_tramiteid_filename` (`tipo`,`tramite_id`,`filename`),
  KEY `fk_file_tramite1` (`tramite_id`),
  CONSTRAINT `fk_file_tramite1` FOREIGN KEY (`tramite_id`) REFERENCES `tramite` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file`
--

LOCK TABLES `file` WRITE;
/*!40000 ALTER TABLE `file` DISABLE KEYS */;
/*!40000 ALTER TABLE `file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_download_zip`
--

DROP TABLE IF EXISTS `file_download_zip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `file_download_zip` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cuenta_id_fk` int unsigned NOT NULL,
  `proceso_id_fk` int unsigned NOT NULL,
  `usuario_id_fk` int unsigned NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` int unsigned NOT NULL,
  `month` int unsigned NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `estado` int NOT NULL DEFAULT '1',
  `notificado` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_download_zip`
--

LOCK TABLES `file_download_zip` WRITE;
/*!40000 ALTER TABLE `file_download_zip` DISABLE KEYS */;
/*!40000 ALTER TABLE `file_download_zip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `formulario`
--

DROP TABLE IF EXISTS `formulario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `formulario` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `proceso_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_formulario_proceso1` (`proceso_id`),
  CONSTRAINT `fk_formulario_proceso1` FOREIGN KEY (`proceso_id`) REFERENCES `proceso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `formulario`
--

LOCK TABLES `formulario` WRITE;
/*!40000 ALTER TABLE `formulario` DISABLE KEYS */;
INSERT INTO `formulario` VALUES (1,'Formulario',NULL,1);
/*!40000 ALTER TABLE `formulario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grupo_usuarios`
--

DROP TABLE IF EXISTS `grupo_usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grupo_usuarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cuenta_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `grupo_usuarios_UNIQUE` (`cuenta_id`,`nombre`),
  KEY `fk_grupo_usuarios_cuenta1` (`cuenta_id`),
  CONSTRAINT `grupo_usuarios_ibfk_1` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupo_usuarios`
--

LOCK TABLES `grupo_usuarios` WRITE;
/*!40000 ALTER TABLE `grupo_usuarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `grupo_usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grupo_usuarios_has_usuario`
--

DROP TABLE IF EXISTS `grupo_usuarios_has_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grupo_usuarios_has_usuario` (
  `grupo_usuarios_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  PRIMARY KEY (`grupo_usuarios_id`,`usuario_id`),
  KEY `fk_grupo_usuarios_has_usuario_usuario1` (`usuario_id`),
  KEY `fk_grupo_usuarios_has_usuario_grupo_usuarios1` (`grupo_usuarios_id`),
  CONSTRAINT `grupo_usuarios_has_usuario_ibfk_1` FOREIGN KEY (`grupo_usuarios_id`) REFERENCES `grupo_usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `grupo_usuarios_has_usuario_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupo_usuarios_has_usuario`
--

LOCK TABLES `grupo_usuarios_has_usuario` WRITE;
/*!40000 ALTER TABLE `grupo_usuarios_has_usuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `grupo_usuarios_has_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial_consulta`
--

DROP TABLE IF EXISTS `historial_consulta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_consulta` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_id` int unsigned NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `historial_consulta_file_id_foreign` (`file_id`),
  CONSTRAINT `historial_consulta_file_id_foreign` FOREIGN KEY (`file_id`) REFERENCES `file` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_consulta`
--

LOCK TABLES `historial_consulta` WRITE;
/*!40000 ALTER TABLE `historial_consulta` DISABLE KEYS */;
/*!40000 ALTER TABLE `historial_consulta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial_modificacion`
--

DROP TABLE IF EXISTS `historial_modificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_modificacion` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proceso_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `historial_modificacion_proceso_id_foreign` (`proceso_id`),
  KEY `historial_modificacion_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `historial_modificacion_proceso_id_foreign` FOREIGN KEY (`proceso_id`) REFERENCES `proceso` (`id`),
  CONSTRAINT `historial_modificacion_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuario_backend` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_modificacion`
--

LOCK TABLES `historial_modificacion` WRITE;
/*!40000 ALTER TABLE `historial_modificacion` DISABLE KEYS */;
INSERT INTO `historial_modificacion` VALUES (1,'Se importó el proceso',1,1,'2025-09-08 07:13:05');
/*!40000 ALTER TABLE `historial_modificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hsm_configuracion`
--

DROP TABLE IF EXISTS `hsm_configuracion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hsm_configuracion` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `rut` int unsigned NOT NULL,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cuenta_id` int unsigned NOT NULL,
  `entidad` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proposito` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `estado` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `hsm_configuracion_rut_cuenta_id_proposito_unique` (`rut`,`cuenta_id`,`proposito`),
  KEY `fk_hsm_configuracion_cuenta1` (`cuenta_id`),
  CONSTRAINT `fk_hsm_configuracion_cuenta1` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hsm_configuracion`
--

LOCK TABLES `hsm_configuracion` WRITE;
/*!40000 ALTER TABLE `hsm_configuracion` DISABLE KEYS */;
/*!40000 ALTER TABLE `hsm_configuracion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `user_id` int NOT NULL,
  `user_type` enum('frontend','backend') COLLATE utf8mb4_unicode_ci NOT NULL,
  `extra` text COLLATE utf8mb4_unicode_ci,
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `filepath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `arguments` mediumtext COLLATE utf8mb4_unicode_ci,
  `status` enum('created','running','error','finished') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `downloads` int NOT NULL DEFAULT '0',
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_erroneo`
--

DROP TABLE IF EXISTS `login_erroneo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_erroneo` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `usuario` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `horario` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_erroneo`
--

LOCK TABLES `login_erroneo` WRITE;
/*!40000 ALTER TABLE `login_erroneo` DISABLE KEYS */;
/*!40000 ALTER TABLE `login_erroneo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mensaje_backend`
--

DROP TABLE IF EXISTS `mensaje_backend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mensaje_backend` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `titulo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mensaje_backend`
--

LOCK TABLES `mensaje_backend` WRITE;
/*!40000 ALTER TABLE `mensaje_backend` DISABLE KEYS */;
/*!40000 ALTER TABLE `mensaje_backend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=120 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2018_02_02_170310_create_cuenta_table',1),(2,'2018_02_02_170310_create_usuario_table',1),(3,'2018_02_02_170311_create_hsm_configuracion_table',1),(4,'2018_02_02_170311_create_proceso_table',1),(5,'2018_02_02_170312_create_tramite_table',1),(6,'2018_02_02_170314_create_tarea_table',1),(7,'2018_02_02_170315_create_accion_table',1),(8,'2018_02_02_170316_create_etapa_table',1),(9,'2018_02_02_170317_create_evento_externo_table',1),(10,'2018_02_02_170325_create_acontecimiento_table',1),(11,'2018_02_02_170334_create_auditoria_operaciones_table',1),(12,'2018_02_02_170340_create_formulario_table',1),(13,'2018_02_02_170341_create_documento_table',1),(14,'2018_02_02_170344_create_campo_table',1),(15,'2018_02_02_170354_create_categoria_table',1),(16,'2018_02_02_170403_create_cola_continuar_tramite_table',1),(17,'2018_02_02_170413_create_conexion_table',1),(18,'2018_02_02_170424_create_config_table',1),(19,'2018_02_02_170436_create_config_general_table',1),(20,'2018_02_02_170455_create_cuenta_has_config_table',1),(21,'2018_02_02_170505_create_dato_seguimiento_table',1),(22,'2018_02_02_170530_create_paso_table',1),(23,'2018_02_02_170533_create_evento_table',1),(24,'2018_02_02_170553_create_feriado_table',1),(25,'2018_02_02_170602_create_file_table',1),(26,'2018_02_02_170621_create_grupo_usuarios_table',1),(27,'2018_02_02_170631_create_grupo_usuarios_has_usuario_table',1),(28,'2018_02_02_170650_create_login_erroneo_table',1),(29,'2018_02_02_170729_create_proceso_cuenta_table',1),(30,'2018_02_02_170739_create_reporte_table',1),(31,'2018_02_02_170749_create_seguridad_table',1),(32,'2018_02_02_170758_create_suscriptor_table',1),(33,'2018_02_02_170817_create_tarea_has_grupo_usuarios_table',1),(34,'2018_02_02_170845_create_usuario_backend_table',1),(35,'2018_02_02_170855_create_usuario_manager_table',1),(36,'2018_02_02_170905_create_widget_table',1),(37,'2018_03_21_160123_create_password_resets_table',1),(38,'2018_09_26_181150_update_evento_table',1),(39,'2018_09_26_181909_update_evento_externo_table',1),(40,'2018_10_30_172557_update_proceso_table',1),(41,'2018_11_26_160350_alter_usuario_drop_unique_email',1),(42,'2018_11_26_160455_alter_usuario_backend_cuenta_email_unique',1),(43,'2018_11_28_124201_alter_hsm_configuracion_add_columns',1),(44,'2018_12_03_093812_alter_cuenta_add_column_entidad',1),(45,'2018_12_03_180747_alter_table_hsm_configuracion_add_column_rut',1),(46,'2018_12_03_194056_alter_hsm_configuracion_drop_unique_nombre',1),(47,'2018_12_03_194711_alter_hsm_configuracion_add_column_estado',1),(48,'2018_12_04_100345_alter_hsm_configuracion_add_unique__rut_ent_pro',1),(49,'2018_12_05_131157_update_file_types',1),(50,'2018_12_06_204758_file_add_extra',1),(51,'2018_12_09_122734_alter_cuenta_add_column_style',1),(52,'2018_12_10_143822_alter_table_cuenta_add_column_header_footer',1),(53,'2018_12_12_190810_alter_table_cuenta_add_column_personalizacion',1),(54,'2018_12_13_132620_update_file_add_campo_id',1),(55,'2018_12_14_142836_alter_cuenta_add_column_logof',1),(56,'2018_12_27_115809_update_file_unique_constraint',1),(57,'2019_01_07_175052_add_seo_tags_cuenta',1),(58,'2019_01_08_143724_create_jobs_table',1),(59,'2019_01_23_205024_update_campo_table',1),(60,'2019_01_28_183414_alter_campo_add_column_condiciones_extra',1),(61,'2019_02_05_201148_update_jobs',1),(62,'2019_02_12_155115_create_failed_jobs_table',1),(63,'2019_02_18_190123_add_instante_durante_evento',1),(64,'2019_02_18_213401_add_elemento_async_evento',1),(65,'2019_02_27_134742_update_tarea',1),(66,'2019_03_01_192157_alter_proceso_add_column_url_informativa',1),(67,'2019_03_19_144222_alter_proceso_add_columns_usuariobackend_timestamp',1),(68,'2019_03_25_192143_update_proceso_add_column_concurrente',1),(69,'2019_04_01_174851_update_tarea_update_vencimiento_dias',1),(70,'2019_05_06_204806_update_formulario_add_column_descripcion',1),(71,'2019_06_05_131117_update_cuenta_add_analytics',1),(72,'2019_06_06_130313_update_table_campo_add_depentente_rel_and_tipo',1),(73,'2019_06_18_184921_add_soft_delete_tramite',1),(74,'2019_06_18_190419_alter_proceso_add_column_eliminar_tramites',1),(75,'2019_07_09_200404_update_proceso_add_idrnt',1),(76,'2019_07_10_163359_update_eventos_externos',1),(77,'2019_07_10_211424_update_proceso_add_idcha',1),(78,'2019_07_17_160605_update_table_proceso_add_column_ocultar_front',1),(79,'2019_07_23_191352_drop_column_idrnt_idcha',1),(80,'2019_07_26_144509_update_table_cuenta_add_column_metadata_params',1),(81,'2019_08_05_184909_update_table_cuenta_add_favicon_field',1),(82,'2019_08_07_142526_add_column_extra_on_table_etapa',1),(83,'2019_08_27_231715_add_enum_anonimo_to_acceso_modo_on_tarea',1),(84,'2019_11_05_153530_create_anuncio_table',1),(85,'2020_01_15_124524_add_columns_to_terms_and_condition_on_usuario_backend',1),(86,'2020_02_03_125147_create_historial_modificacion_table',1),(87,'2020_02_13_143731_add_columns_for_ficha_informativa_on_proceso_table',1),(88,'2020_04_22_181707_update_usuario_manager',1),(89,'2020_05_06_170144_alter_documento_add_sello_agua',1),(90,'2020_05_06_193807_create_historial_consulta_table',1),(91,'2020_08_24_195811_alter_table_categorias_add_cuenta_id',1),(92,'2020_09_23_154311_add_codrnt_proceso_table',1),(93,'2020_09_29_180755_create_mensaje_backend_table',1),(94,'2020_10_05_143815_update_description_on_categoria_table',1),(95,'2020_10_09_135403_alter_table_proceso_add_permitir_descarga',1),(96,'2020_11_24_114006_add_column_last_login_on_usuario',1),(97,'2020_11_24_114348_add_column_last_login_on_usuario_backend',1),(98,'2020_11_24_114400_add_column_last_login_on_usuario_manager',1),(99,'2020_11_27_151613_update_usuario_all_add_last_login_now',1),(100,'2020_12_16_201057_alter_table_etapa_add_avance_vencimiento',1),(101,'2021_03_26_140112_alter_table_cuenta_add_softdelete',1),(102,'2021_04_05_192251_create_table_procesos_permiso',1),(103,'2021_04_16_151627_alter_table_usuario_backend_modificar_roles',1),(104,'2021_09_29_124342_add_columns_on_anuncio_table',1),(105,'2021_10_09_163372_create_file_download_zip_table',1),(106,'2021_11_10_201440_create_avanzar_tramites_table',1),(107,'2023_03_09_152640_alter_table_cuenta_add_proposito',1),(108,'2023_03_09_161927_alter_table_cuenta_update_proposito',1),(109,'2023_05_18_091053_truncate_historial_consulta_table',1),(110,'2023_07_11_092821_alter_table_cuenta_add_ocultar_bandejas',1),(111,'2023_08_01_160543_alter_table_cuenta_add_restriccion_reporteria',1),(112,'2023_08_11_110120_add_custom_domain_colum_on_table_cuenta',1),(113,'2023_10_12_105651_update_detalles_column_on_auditoria_operaciones_table',1),(114,'2023_10_12_145501_update2_column_detalles_on_auditoria_operaciones_table',1),(115,'2023_10_18_160230_final_update_column_detalles_on_auditoria_operaciones_table',1),(116,'2023_12_05_161120_add_column_habilitar_usuarios_backend_on_cuenta_table',1),(117,'2023_12_07_112622_add_created_by_column_on_usuario_backend_table',1),(118,'2024_10_01_152047_remove_exponer_tramite_tarea_table',1),(119,'2025_05_07_164942_alter_table_cuenta_add_integracion_casilla_unica',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paso`
--

DROP TABLE IF EXISTS `paso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paso` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `orden` int unsigned NOT NULL,
  `modo` enum('edicion','visualizacion') COLLATE utf8mb4_unicode_ci NOT NULL,
  `regla` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `formulario_id` int unsigned NOT NULL,
  `tarea_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_paso_formulario1` (`formulario_id`),
  KEY `fk_paso_tarea1` (`tarea_id`),
  CONSTRAINT `fk_paso_tarea1` FOREIGN KEY (`tarea_id`) REFERENCES `tarea` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `paso_ibfk_1` FOREIGN KEY (`formulario_id`) REFERENCES `formulario` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paso`
--

LOCK TABLES `paso` WRITE;
/*!40000 ALTER TABLE `paso` DISABLE KEYS */;
INSERT INTO `paso` VALUES (1,1,'edicion',NULL,1,1);
/*!40000 ALTER TABLE `paso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proceso`
--

DROP TABLE IF EXISTS `proceso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proceso` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre_frontend` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_rnt` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `url_informativa` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario_id` int unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `width` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '100%',
  `height` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '800px',
  `cuenta_id` int unsigned NOT NULL,
  `proc_cont` int DEFAULT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `categoria_id` int unsigned DEFAULT NULL,
  `destacado` int DEFAULT NULL,
  `icon_ref` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` int DEFAULT NULL,
  `root` int DEFAULT NULL,
  `estado` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public',
  `concurrente` tinyint(1) DEFAULT NULL,
  `eliminar_tramites` tinyint(1) DEFAULT NULL,
  `ocultar_front` tinyint(1) DEFAULT NULL,
  `ficha_informativa` tinyint(1) NOT NULL DEFAULT '0',
  `ficha_titulo` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ficha_contenido` text COLLATE utf8mb4_unicode_ci,
  `descarga_documentos` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `fk_proceso_cuenta1` (`cuenta_id`),
  KEY `fk_categoria` (`categoria_id`),
  KEY `fk_proceso_usuario1` (`usuario_id`),
  CONSTRAINT `fk_proceso_usuario1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario_backend` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `proceso_ibfk_1` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proceso`
--

LOCK TABLES `proceso` WRITE;
/*!40000 ALTER TABLE `proceso` DISABLE KEYS */;
INSERT INTO `proceso` VALUES (1,'Prueba para notificador 08-09-2025 07:13:05',NULL,NULL,NULL,NULL,1,'2025-09-08 07:13:05','2025-09-08 07:13:05','100%','800px',1,NULL,1,0,0,NULL,1,NULL,'public',0,0,0,0,NULL,NULL,1);
/*!40000 ALTER TABLE `proceso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proceso_cuenta`
--

DROP TABLE IF EXISTS `proceso_cuenta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proceso_cuenta` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `id_cuenta_origen` int DEFAULT NULL,
  `id_cuenta_destino` int DEFAULT NULL,
  `id_proceso` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proceso_cuenta`
--

LOCK TABLES `proceso_cuenta` WRITE;
/*!40000 ALTER TABLE `proceso_cuenta` DISABLE KEYS */;
/*!40000 ALTER TABLE `proceso_cuenta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proceso_permiso`
--

DROP TABLE IF EXISTS `proceso_permiso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proceso_permiso` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `proceso_id` int unsigned NOT NULL,
  `usuario_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `proceso_permiso_proceso_id_foreign` (`proceso_id`),
  KEY `proceso_permiso_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `proceso_permiso_proceso_id_foreign` FOREIGN KEY (`proceso_id`) REFERENCES `proceso` (`id`),
  CONSTRAINT `proceso_permiso_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuario_backend` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proceso_permiso`
--

LOCK TABLES `proceso_permiso` WRITE;
/*!40000 ALTER TABLE `proceso_permiso` DISABLE KEYS */;
/*!40000 ALTER TABLE `proceso_permiso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reporte`
--

DROP TABLE IF EXISTS `reporte`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reporte` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `campos` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `proceso_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_reporte_proceso1` (`proceso_id`),
  CONSTRAINT `reporte_ibfk_1` FOREIGN KEY (`proceso_id`) REFERENCES `proceso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reporte`
--

LOCK TABLES `reporte` WRITE;
/*!40000 ALTER TABLE `reporte` DISABLE KEYS */;
/*!40000 ALTER TABLE `reporte` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seguridad`
--

DROP TABLE IF EXISTS `seguridad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguridad` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `institucion` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `servicio` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extra` text COLLATE utf8mb4_unicode_ci,
  `proceso_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguridad`
--

LOCK TABLES `seguridad` WRITE;
/*!40000 ALTER TABLE `seguridad` DISABLE KEYS */;
/*!40000 ALTER TABLE `seguridad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suscriptor`
--

DROP TABLE IF EXISTS `suscriptor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suscriptor` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `institucion` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extra` text COLLATE utf8mb4_unicode_ci,
  `proceso_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suscriptor`
--

LOCK TABLES `suscriptor` WRITE;
/*!40000 ALTER TABLE `suscriptor` DISABLE KEYS */;
/*!40000 ALTER TABLE `suscriptor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tarea`
--

DROP TABLE IF EXISTS `tarea`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarea` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `identificador` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `inicial` tinyint NOT NULL DEFAULT '0',
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `posx` int unsigned NOT NULL DEFAULT '0',
  `posy` int unsigned NOT NULL DEFAULT '0',
  `asignacion` enum('ciclica','manual','autoservicio','usuario') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ciclica',
  `asignacion_usuario` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `asignacion_notificar` tinyint NOT NULL DEFAULT '0',
  `proceso_id` int unsigned NOT NULL,
  `almacenar_usuario` tinyint NOT NULL DEFAULT '0',
  `almacenar_usuario_variable` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `acceso_modo` enum('grupos_usuarios','publico','registrados','claveunica','anonimo') COLLATE utf8mb4_unicode_ci NOT NULL,
  `activacion` enum('si','no','entre_fechas') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'si',
  `activacion_inicio` date DEFAULT NULL,
  `activacion_fin` date DEFAULT NULL,
  `vencimiento` tinyint NOT NULL DEFAULT '0',
  `vencimiento_valor` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vencimiento_unidad` enum('D','W','M','Y') COLLATE utf8mb4_unicode_ci NOT NULL,
  `vencimiento_habiles` tinyint NOT NULL DEFAULT '0',
  `vencimiento_notificar` tinyint NOT NULL DEFAULT '0',
  `vencimiento_notificar_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vencimiento_notificar_dias` int unsigned NOT NULL DEFAULT '1',
  `grupos_usuarios` text COLLATE utf8mb4_unicode_ci,
  `paso_confirmacion` tinyint NOT NULL DEFAULT '1',
  `paso_confirmacion_titulo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paso_confirmacion_contenido` text COLLATE utf8mb4_unicode_ci,
  `paso_confirmacion_texto_boton_final` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `previsualizacion` text COLLATE utf8mb4_unicode_ci,
  `externa` tinyint NOT NULL DEFAULT '0',
  `es_final` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `identificador_proceso` (`identificador`,`proceso_id`),
  KEY `fk_tarea_proceso1` (`proceso_id`),
  CONSTRAINT `tarea_ibfk_1` FOREIGN KEY (`proceso_id`) REFERENCES `proceso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tarea`
--

LOCK TABLES `tarea` WRITE;
/*!40000 ALTER TABLE `tarea` DISABLE KEYS */;
INSERT INTO `tarea` VALUES (1,'box_1',1,'Tarea',96,72,'ciclica',NULL,0,1,0,NULL,'publico','si',NULL,NULL,0,'5','D',0,0,NULL,1,'',1,NULL,NULL,NULL,NULL,0,1);
/*!40000 ALTER TABLE `tarea` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tarea_has_grupo_usuarios`
--

DROP TABLE IF EXISTS `tarea_has_grupo_usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarea_has_grupo_usuarios` (
  `tarea_id` int unsigned NOT NULL,
  `grupo_usuarios_id` int unsigned NOT NULL,
  PRIMARY KEY (`tarea_id`,`grupo_usuarios_id`),
  KEY `fk_tarea_has_grupo_usuarios_grupo_usuarios1` (`grupo_usuarios_id`),
  CONSTRAINT `fk_tarea_has_grupo_usuarios_grupo_usuarios1` FOREIGN KEY (`grupo_usuarios_id`) REFERENCES `grupo_usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_tarea_has_grupo_usuarios_tarea1` FOREIGN KEY (`tarea_id`) REFERENCES `tarea` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tarea_has_grupo_usuarios`
--

LOCK TABLES `tarea_has_grupo_usuarios` WRITE;
/*!40000 ALTER TABLE `tarea_has_grupo_usuarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `tarea_has_grupo_usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tramite`
--

DROP TABLE IF EXISTS `tramite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tramite` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `proceso_id` int unsigned NOT NULL,
  `pendiente` tinyint NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `ended_at` datetime DEFAULT NULL,
  `tramite_proc_cont` int NOT NULL DEFAULT '1',
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_tramite_proceso1` (`proceso_id`),
  CONSTRAINT `fk_tramite_proceso1` FOREIGN KEY (`proceso_id`) REFERENCES `proceso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tramite`
--

LOCK TABLES `tramite` WRITE;
/*!40000 ALTER TABLE `tramite` DISABLE KEYS */;
/*!40000 ALTER TABLE `tramite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `usuario` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(256) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rut` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombres` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `apellido_paterno` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `apellido_materno` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `registrado` tinyint NOT NULL DEFAULT '1',
  `vacaciones` tinyint NOT NULL DEFAULT '0',
  `cuenta_id` int unsigned DEFAULT NULL,
  `salt` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `open_id` tinyint NOT NULL DEFAULT '0',
  `reset_token` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_disabled` tinyint(1) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_UNIQUE` (`usuario`,`open_id`),
  KEY `fk_usuario_cuenta1` (`cuenta_id`),
  KEY `email_idx` (`email`,`open_id`),
  KEY `rut_idx` (`rut`),
  CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'68beabce69199','$2y$10$AK.Lj9nc9cUYbOzxL.oWv.31EQQemKy046lwvVZ0sorOpEGt.tw5C',NULL,NULL,NULL,NULL,NULL,0,0,NULL,'68beabce77661',0,NULL,NULL,'2025-09-08 07:11:26','2025-09-08 07:11:26',NULL,NULL);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_backend`
--

DROP TABLE IF EXISTS `usuario_backend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_backend` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `salt` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reset_token` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuenta_id` int unsigned NOT NULL,
  `procesos` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `acepta_terminos` tinyint(1) DEFAULT '0',
  `fecha_aceptacion_terminos` timestamp NULL DEFAULT NULL,
  `created_by` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_disabled` tinyint(1) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_backend_cuenta_id_email_unique` (`cuenta_id`,`email`),
  KEY `fk_usuario_backend_cuenta1` (`cuenta_id`),
  CONSTRAINT `usuario_backend_ibfk_1` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_backend`
--

LOCK TABLES `usuario_backend` WRITE;
/*!40000 ALTER TABLE `usuario_backend` DISABLE KEYS */;
INSERT INTO `usuario_backend` VALUES (1,'admin@simple.cl','$2y$10$zAVSeNq0uDKnq6YfBLV.UuT0eiXL8DKqrR36t2jODdwu/SHqjxeA.','Manuel','Muñoz','super',NULL,NULL,1,NULL,'NaTePAZ2lhyDYzm8Gry06SGzYk2AHN8NiRlQRdCQghvByIU4qyRRt3nnexIL',0,NULL,'admin@simple.cl','2025-09-08 07:11:22','2025-09-08 07:11:35',0,'2025-09-08 07:11:35');
/*!40000 ALTER TABLE `usuario_backend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_manager`
--

DROP TABLE IF EXISTS `usuario_manager`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_manager` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `usuario` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` text COLLATE utf8mb4_unicode_ci,
  `salt` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_disabled` tinyint(1) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_manager_usuario_unique` (`usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_manager`
--

LOCK TABLES `usuario_manager` WRITE;
/*!40000 ALTER TABLE `usuario_manager` DISABLE KEYS */;
INSERT INTO `usuario_manager` VALUES (1,'admin@simple.cl','$2y$10$kvlWFSFz7rry3Uw49Wks1OAz8CE5PYDinthnKpYxKrFJ/33KJo0U.','','','admin@simple.cl',NULL,'NzWPJcm6L7qLkHIciLFwoihNl4KVCGonh3eDLiBJPqBhhw6pEwv6s2Srgwu8',NULL,'2025-09-08 07:10:48',NULL,'2025-09-08 07:10:48');
/*!40000 ALTER TABLE `usuario_manager` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `widget`
--

DROP TABLE IF EXISTS `widget`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `widget` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tipo` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `posicion` int unsigned NOT NULL,
  `config` text COLLATE utf8mb4_unicode_ci,
  `cuenta_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_widget_cuenta1` (`cuenta_id`),
  CONSTRAINT `widget_ibfk_1` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `widget`
--

LOCK TABLES `widget` WRITE;
/*!40000 ALTER TABLE `widget` DISABLE KEYS */;
/*!40000 ALTER TABLE `widget` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-15 13:44:28
