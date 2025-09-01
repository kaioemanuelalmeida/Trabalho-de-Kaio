-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 01/09/2025 às 15:34
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `associacao_kaioeester`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `associados`
--

CREATE TABLE `associados` (
  `id_associados` int(11) NOT NULL,
  `nome_associado` varchar(250) NOT NULL,
  `cpf` varchar(15) NOT NULL,
  `cidade` varchar(150) NOT NULL,
  `telefone` varchar(15) NOT NULL,
  `comunidade` varchar(150) NOT NULL,
  `cep_cidade` varchar(10) NOT NULL,
  `email` varchar(100) NOT NULL,
  `profissao` varchar(100) NOT NULL,
  `data` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `associados`
--

INSERT INTO `associados` (`id_associados`, `nome_associado`, `cpf`, `cidade`, `telefone`, `comunidade`, `cep_cidade`, `email`, `profissao`, `data`) VALUES
(1, 'Luiz', '133.233.490-32', 'Luizlandia', '32971784211', 'Taboado', '39336000', 'luizteste@gmail.com', 'Professor', '2003-03-03'),
(2, 'Monalisa', '996.210.690-76', 'São Francisco', '31999695462', 'Lagoa Seca', '39300-000', 'monalisateste@gmail.com', 'Empregada domestica', '2007-07-07'),
(3, 'Wendy', '060.544.900-79', 'São Francisco', '37971289428', 'Itasa', '39336000', 'wendyteste@gmail.com', 'Pedreiro', '2005-05-05'),
(4, 'Yasmin', '456.994.880-49', 'São Francisco', '55981601205', 'João Aguiar', '39300-000', 'yasminteste@gmail.com', 'medica', '2004-04-04'),
(5, 'Kaio', '351.070.690-02', 'São Francisco', '67985381359', 'Centro', '39300-000', 'kaioteste@gmail.com', 'policial', '2006-06-06');

-- --------------------------------------------------------

--
-- Estrutura para tabela `contribuicao`
--

CREATE TABLE `contribuicao` (
  `id_contribuicao` int(11) NOT NULL,
  `data_vencimento` date NOT NULL,
  `data_pagamento` date NOT NULL,
  `valor_pago` float NOT NULL,
  `mes_referencia` varchar(50) NOT NULL,
  `ano_referencia` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL,
  `pendencia` varchar(50) NOT NULL,
  `id_associados` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `associados`
--
ALTER TABLE `associados`
  ADD PRIMARY KEY (`id_associados`);

--
-- Índices de tabela `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD PRIMARY KEY (`id_contribuicao`),
  ADD KEY `id_associados` (`id_associados`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD CONSTRAINT `contribuicao_ibfk_1` FOREIGN KEY (`id_associados`) REFERENCES `associados` (`id_associados`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
