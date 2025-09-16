SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS; SET FOREIGN_KEY_CHECKS=0;
-- MySQL dump 10.13  Distrib 5.7.41, for Linux (x86_64)
--
-- Host: localhost    Database: local_simple
-- ------------------------------------------------------
-- Server version	5.7.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping data for table `accion`
--

LOCK TABLES `accion` WRITE;
/*!40000 ALTER TABLE `accion` DISABLE KEYS */;
INSERT INTO `accion` VALUES (1,'asd','rest','{\"var_response\":\"asdasd\",\"url\":\"asd\",\"uri\":\"asd\",\"tipoMetodo\":\"POST\",\"timeout\":\"12\",\"timeout_reintentos\":\"3\",\"paramType\":\"json\",\"request\":\"[asdas]\",\"header\":null,\"idSeguridad\":null}',1,0),(2,'citizenPending','rest','{\"var_response\":\"respuesta_citizenPending\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/citizenPending\\/@!rut\",\"tipoMetodo\":\"GET\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"json\",\"request\":null,\"header\":null,\"idSeguridad\":null}',1,0),(3,'getProcedure','rest','{\"var_response\":\"respuesta_getProcedure\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/getProcedure\",\"tipoMetodo\":\"GET\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"json\",\"request\":null,\"header\":null,\"idSeguridad\":null}',1,0),(4,'getSignature','rest','{\"var_response\":\"respuesta_getSignature\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/getSignature\",\"tipoMetodo\":\"GET\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"json\",\"request\":null,\"header\":null,\"idSeguridad\":null}',1,0),(5,'messageStatus','rest','{\"var_response\":\"respuesta_messageStatus\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/messageStatus\\/@@message_data_id\",\"tipoMetodo\":\"GET\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"json\",\"request\":null,\"header\":null,\"idSeguridad\":null}',1,0),(6,'sendMessage','rest','{\"var_response\":\"respuesta_sendMessage\",\"url\":\"http:\\/\\/nodo-interop-renca.municipios.svc.cluster.local\",\"uri\":\"\\/notificador\\/sendMessage\",\"tipoMetodo\":\"POST\",\"timeout\":\"30\",\"timeout_reintentos\":\"1\",\"paramType\":\"form_params\",\"request\":\"{\\r\\n  \\\"recipients\\\": [\\r\\n    {\\\"rol_unico\\\": 33333333}\\r\\n  ],\\r\\n  \\\"message_type\\\": \\\"NT\\\",\\r\\n  \\\"procedure_code\\\": \\\"PA-MUN00459-00071\\\", \\r\\n  \\\"procedure_stage\\\": 2,\\r\\n  \\\"signature_uid\\\": \\\"bd9b9acd-67b2-4b23-8e8b-40ae9018d346\\\",\\r\\n  \\\"subject\\\": \\\"Mensaje Prueba - SIMPLE-PISEE2-Notificador DEMO\\\",\\r\\n  \\\"content\\\": \\\"Prueba del paso a producci\\u00f3n de equipo de Notificador enviando un mensaje desde Simple y el nodo, ejecutado en abril de 2025 Importante: este es un mensaje de prueba y no tienen validez.\\\",\\r\\n  \\\"content_type\\\": \\\"text\\/html\\\",\\r\\n\\\"webhook_url\\\": null\\r\\n}\",\"header\":null,\"idSeguridad\":null}',1,0);
/*!40000 ALTER TABLE `accion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `acontecimiento`
--

LOCK TABLES `acontecimiento` WRITE;
/*!40000 ALTER TABLE `acontecimiento` DISABLE KEYS */;
/*!40000 ALTER TABLE `acontecimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `anuncio`
--

LOCK TABLES `anuncio` WRITE;
/*!40000 ALTER TABLE `anuncio` DISABLE KEYS */;
/*!40000 ALTER TABLE `anuncio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `auditoria_operaciones`
--

LOCK TABLES `auditoria_operaciones` WRITE;
/*!40000 ALTER TABLE `auditoria_operaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `auditoria_operaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `avanzar_tramites`
--

LOCK TABLES `avanzar_tramites` WRITE;
/*!40000 ALTER TABLE `avanzar_tramites` DISABLE KEYS */;
/*!40000 ALTER TABLE `avanzar_tramites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `campo`
--

LOCK TABLES `campo` WRITE;
/*!40000 ALTER TABLE `campo` DISABLE KEYS */;
INSERT INTO `campo` VALUES (1,'67f52cd5afa13',1,'',0,'paragraph',1,'<b>id prueba: @!tramite_id</b><br><b>RESPUESTAS DEL NODO</b><br><br>\r\n<b>RESPUESTA GET PROCEDURE: </b>@@respuesta_getProcedure\r\n<br><hr>\r\n<b>RESPUESTA GET SIGNATURE: </b>@@respuesta_getSignature\r\n<br><hr>\r\n<b>RESPUESTA SEND MESSAGE: </b>@@respuesta_sendMessage','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(2,'68123442eadfd',1,'',1,'paragraph',1,'<br><hr>','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(3,'resolucion',1,'',2,'documento',1,'RESOLUCIÓN GENERADA DE EJEMPLO','','','string',NULL,NULL,NULL,NULL,'{\"regenerar\":\"0\"}','==',NULL,NULL,0),(4,'68123471c170b',1,'',3,'paragraph',1,'<br><hr>','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(5,'file_adjunto',0,'',4,'file',1,'ESTE ES UN FILE ADJUNTO','','required','string',NULL,NULL,NULL,NULL,'{\"maxfilesize\":\"15\",\"filetypes\":[\"jpg\",\"jpeg\",\"png\",\"gif\",\"pdf\",\"doc\",\"docx\",\"xls\",\"xlsx\",\"mpp\",\"vsd\",\"ppt\",\"pptx\",\"zip\",\"rar\",\"odt\",\"odp\",\"ods\",\"odg\",\"kmz\"]}','==',NULL,NULL,0),(6,'6812345545c07',1,'',5,'paragraph',1,'<br><hr>','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(7,'file_transfer',0,'',6,'file_s3',1,'ESTE ES UN FILE TRANSFER DE ADJUNTO','','required','string',NULL,NULL,NULL,NULL,'{\"block_size\":\"5242880\",\"filetypes\":[\"jpg\",\"jpeg\",\"png\",\"gif\",\"pdf\",\"doc\",\"docx\",\"xls\",\"xlsx\",\"mpp\",\"vsd\",\"ppt\",\"pptx\",\"zip\",\"rar\",\"odt\",\"odp\",\"ods\",\"odg\"],\"max_size\":\"5\"}','==',NULL,NULL,0),(8,'6812345bb6c07',1,'',7,'paragraph',1,'<br><hr>','','','string',NULL,NULL,NULL,NULL,'{\"nombre\":null}','==',NULL,NULL,0),(9,'prueba',0,'',8,'text',1,'prueba','','required','string',NULL,NULL,NULL,NULL,NULL,'==',NULL,NULL,0);
/*!40000 ALTER TABLE `campo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `cola_continuar_tramite`
--

LOCK TABLES `cola_continuar_tramite` WRITE;
/*!40000 ALTER TABLE `cola_continuar_tramite` DISABLE KEYS */;
/*!40000 ALTER TABLE `cola_continuar_tramite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `conexion`
--

LOCK TABLES `conexion` WRITE;
/*!40000 ALTER TABLE `conexion` DISABLE KEYS */;
INSERT INTO `conexion` VALUES (1,1,NULL,'secuencial',NULL);
/*!40000 ALTER TABLE `conexion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,2,'Connectors','Bezier','Curvo',0),(2,2,'Connectors','Straight','Recto',0),(3,2,'Connectors','Flowchart','Diagrama de flujo',0),(4,2,'Connectors','StateMachine','Curvo Ligero',0);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `config_general`
--

LOCK TABLES `config_general` WRITE;
/*!40000 ALTER TABLE `config_general` DISABLE KEYS */;
/*!40000 ALTER TABLE `config_general` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `cuenta`
--

LOCK TABLES `cuenta` WRITE;
/*!40000 ALTER TABLE `cuenta` DISABLE KEYS */;
INSERT INTO `cuenta` VALUES (1,'Admin','Gobierno Digital',NULL,'mensaje de prueba',NULL,NULL,NULL,'',1,NULL,NULL,'prod',NULL,'2025-09-02 12:24:27','2025-09-02 12:24:27',NULL,NULL,'app.css','layouts.header','layouts.footer',NULL,'0',NULL,NULL,0,0,1,NULL,0,NULL);
/*!40000 ALTER TABLE `cuenta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `cuenta_has_config`
--

LOCK TABLES `cuenta_has_config` WRITE;
/*!40000 ALTER TABLE `cuenta_has_config` DISABLE KEYS */;
/*!40000 ALTER TABLE `cuenta_has_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `dato_seguimiento`
--

LOCK TABLES `dato_seguimiento` WRITE;
/*!40000 ALTER TABLE `dato_seguimiento` DISABLE KEYS */;
/*!40000 ALTER TABLE `dato_seguimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `documento`
--

LOCK TABLES `documento` WRITE;
/*!40000 ALTER TABLE `documento` DISABLE KEYS */;
INSERT INTO `documento` VALUES (1,'certificado','resolución generada','ESTA ES UNA RESOLUCIÓN DE EJEMPLO','EJEMPLO','http://EJEMPLO','','','','','','','',NULL,NULL,1,'EJEMPLO','EJEMPLO',NULL,'legal');
/*!40000 ALTER TABLE `documento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `etapa`
--

LOCK TABLES `etapa` WRITE;
/*!40000 ALTER TABLE `etapa` DISABLE KEYS */;
/*!40000 ALTER TABLE `etapa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `evento`
--

LOCK TABLES `evento` WRITE;
/*!40000 ALTER TABLE `evento` DISABLE KEYS */;
INSERT INTO `evento` VALUES (1,NULL,'antes',1,6,1,NULL,''),(2,NULL,'antes',1,3,1,NULL,''),(3,NULL,'antes',1,4,1,NULL,'');
/*!40000 ALTER TABLE `evento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `evento_externo`
--

LOCK TABLES `evento_externo` WRITE;
/*!40000 ALTER TABLE `evento_externo` DISABLE KEYS */;
/*!40000 ALTER TABLE `evento_externo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `feriado`
--

LOCK TABLES `feriado` WRITE;
/*!40000 ALTER TABLE `feriado` DISABLE KEYS */;
/*!40000 ALTER TABLE `feriado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `file`
--

LOCK TABLES `file` WRITE;
/*!40000 ALTER TABLE `file` DISABLE KEYS */;
/*!40000 ALTER TABLE `file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `file_download_zip`
--

LOCK TABLES `file_download_zip` WRITE;
/*!40000 ALTER TABLE `file_download_zip` DISABLE KEYS */;
/*!40000 ALTER TABLE `file_download_zip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `formulario`
--

LOCK TABLES `formulario` WRITE;
/*!40000 ALTER TABLE `formulario` DISABLE KEYS */;
INSERT INTO `formulario` VALUES (1,'Formulario',NULL,1);
/*!40000 ALTER TABLE `formulario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `grupo_usuarios`
--

LOCK TABLES `grupo_usuarios` WRITE;
/*!40000 ALTER TABLE `grupo_usuarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `grupo_usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `grupo_usuarios_has_usuario`
--

LOCK TABLES `grupo_usuarios_has_usuario` WRITE;
/*!40000 ALTER TABLE `grupo_usuarios_has_usuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `grupo_usuarios_has_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `historial_consulta`
--

LOCK TABLES `historial_consulta` WRITE;
/*!40000 ALTER TABLE `historial_consulta` DISABLE KEYS */;
/*!40000 ALTER TABLE `historial_consulta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `historial_modificacion`
--

LOCK TABLES `historial_modificacion` WRITE;
/*!40000 ALTER TABLE `historial_modificacion` DISABLE KEYS */;
INSERT INTO `historial_modificacion` VALUES (1,'Se importó el proceso',1,1,'2025-09-08 07:13:05');
/*!40000 ALTER TABLE `historial_modificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `hsm_configuracion`
--

LOCK TABLES `hsm_configuracion` WRITE;
/*!40000 ALTER TABLE `hsm_configuracion` DISABLE KEYS */;
/*!40000 ALTER TABLE `hsm_configuracion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `login_erroneo`
--

LOCK TABLES `login_erroneo` WRITE;
/*!40000 ALTER TABLE `login_erroneo` DISABLE KEYS */;
/*!40000 ALTER TABLE `login_erroneo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `mensaje_backend`
--

LOCK TABLES `mensaje_backend` WRITE;
/*!40000 ALTER TABLE `mensaje_backend` DISABLE KEYS */;
/*!40000 ALTER TABLE `mensaje_backend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `paso`
--

LOCK TABLES `paso` WRITE;
/*!40000 ALTER TABLE `paso` DISABLE KEYS */;
INSERT INTO `paso` VALUES (1,1,'edicion',NULL,1,1);
/*!40000 ALTER TABLE `paso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `proceso`
--

LOCK TABLES `proceso` WRITE;
/*!40000 ALTER TABLE `proceso` DISABLE KEYS */;
INSERT INTO `proceso` VALUES (1,'Prueba para notificador 08-09-2025 07:13:05',NULL,NULL,NULL,NULL,1,'2025-09-08 07:13:05','2025-09-08 07:13:05','100%','800px',1,NULL,1,0,0,NULL,1,NULL,'public',0,0,0,0,NULL,NULL,1);
/*!40000 ALTER TABLE `proceso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `proceso_cuenta`
--

LOCK TABLES `proceso_cuenta` WRITE;
/*!40000 ALTER TABLE `proceso_cuenta` DISABLE KEYS */;
/*!40000 ALTER TABLE `proceso_cuenta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `proceso_permiso`
--

LOCK TABLES `proceso_permiso` WRITE;
/*!40000 ALTER TABLE `proceso_permiso` DISABLE KEYS */;
/*!40000 ALTER TABLE `proceso_permiso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `reporte`
--

LOCK TABLES `reporte` WRITE;
/*!40000 ALTER TABLE `reporte` DISABLE KEYS */;
/*!40000 ALTER TABLE `reporte` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `seguridad`
--

LOCK TABLES `seguridad` WRITE;
/*!40000 ALTER TABLE `seguridad` DISABLE KEYS */;
/*!40000 ALTER TABLE `seguridad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `suscriptor`
--

LOCK TABLES `suscriptor` WRITE;
/*!40000 ALTER TABLE `suscriptor` DISABLE KEYS */;
/*!40000 ALTER TABLE `suscriptor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `tarea`
--

LOCK TABLES `tarea` WRITE;
/*!40000 ALTER TABLE `tarea` DISABLE KEYS */;
INSERT INTO `tarea` VALUES (1,'box_1',1,'Tarea',96,72,'ciclica',NULL,0,1,0,NULL,'publico','si',NULL,NULL,0,'5','D',0,0,NULL,1,'',1,NULL,NULL,NULL,NULL,0,1);
/*!40000 ALTER TABLE `tarea` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `tarea_has_grupo_usuarios`
--

LOCK TABLES `tarea_has_grupo_usuarios` WRITE;
/*!40000 ALTER TABLE `tarea_has_grupo_usuarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `tarea_has_grupo_usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `tramite`
--

LOCK TABLES `tramite` WRITE;
/*!40000 ALTER TABLE `tramite` DISABLE KEYS */;
/*!40000 ALTER TABLE `tramite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'68beabce69199','$2y$10$AK.Lj9nc9cUYbOzxL.oWv.31EQQemKy046lwvVZ0sorOpEGt.tw5C',NULL,NULL,NULL,NULL,NULL,0,0,NULL,'68beabce77661',0,NULL,NULL,'2025-09-08 07:11:26','2025-09-08 07:11:26',NULL,NULL);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `usuario_backend`
--

LOCK TABLES `usuario_backend` WRITE;
/*!40000 ALTER TABLE `usuario_backend` DISABLE KEYS */;
INSERT INTO `usuario_backend` VALUES (1,'admin@simple.cl','$2y$10$zAVSeNq0uDKnq6YfBLV.UuT0eiXL8DKqrR36t2jODdwu/SHqjxeA.','Manuel','Muñoz','super',NULL,NULL,1,NULL,'NaTePAZ2lhyDYzm8Gry06SGzYk2AHN8NiRlQRdCQghvByIU4qyRRt3nnexIL',0,NULL,'admin@simple.cl','2025-09-08 07:11:22','2025-09-08 07:11:35',0,'2025-09-08 07:11:35');
/*!40000 ALTER TABLE `usuario_backend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `usuario_manager`
--

LOCK TABLES `usuario_manager` WRITE;
/*!40000 ALTER TABLE `usuario_manager` DISABLE KEYS */;
INSERT INTO `usuario_manager` VALUES (1,'admin@simple.cl','$2y$10$kvlWFSFz7rry3Uw49Wks1OAz8CE5PYDinthnKpYxKrFJ/33KJo0U.','','','admin@simple.cl',NULL,'NzWPJcm6L7qLkHIciLFwoihNl4KVCGonh3eDLiBJPqBhhw6pEwv6s2Srgwu8',NULL,'2025-09-08 07:10:48',NULL,'2025-09-08 07:10:48');
/*!40000 ALTER TABLE `usuario_manager` ENABLE KEYS */;
UNLOCK TABLES;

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

-- Dump completed on 2025-09-08 10:32:02

SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
