-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 08-Jun-2026 às 21:18
-- Versão do servidor: 10.4.32-MariaDB
-- versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `2gpsi`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `about`
--

CREATE TABLE `about` (
  `id` int(11) NOT NULL DEFAULT 1,
  `title` varchar(191) NOT NULL,
  `description` text NOT NULL,
  `path_to_image` varchar(191) NOT NULL,
  `path_to_video` varchar(191) NOT NULL,
  `phone` char(9) DEFAULT NULL,
  `adress` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Extraindo dados da tabela `about`
--

INSERT INTO `about` (`id`, `title`, `description`, `path_to_image`, `path_to_video`, `phone`, `adress`) VALUES
(1, 'Sobre mim', 'O meu nome Ã© Filipa Nunes e sou apaixonada pela saÃºde fÃ­sica, mental, emocional e espiritual. A minha jornada comeÃ§ou apÃ³s enfrentar um tumor Ã³sseo, experiÃªncia que despertou em mim uma profunda curiosidade sobre o corpo humano e os seus processos de recuperaÃ§Ã£o. A partir das minhas prÃ³prias dores nasceu o desejo de aprender, evoluir e ajudar outras pessoas. O Reiki foi o primeiro passo nessa descoberta, seguido por um caminho contÃ­nuo de formaÃ§Ã£o em vÃ¡rias Ã¡reas terapÃªuticas, como massagem, fisioterapia, acupuntura, osteopatia, hipnose e outras terapias holÃ­sticas. Hoje, com o meu prÃ³prio espaÃ§o, acolho cada pessoa com gratidÃ£o, procurando compreender a sua dor de forma integrada, ligando o fÃ­sico, o emocional e o espiritual, e tratando cada ser humano como um todo.', 'imagens/1771491098_imagem tiago.png', 'videos/1769598918_1769076006_video_teste.mp4', '910455735', 'terapiasalternativasfn@gmail.com');

-- --------------------------------------------------------

--
-- Estrutura da tabela `banners`
--

CREATE TABLE `banners` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(30) NOT NULL,
  `phone` char(9) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `password` varchar(255) NOT NULL,
  `verification_code` varchar(10) DEFAULT NULL,
  `verified` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `consults`
--

CREATE TABLE `consults` (
  `id` int(11) NOT NULL,
  `clients_id` int(11) NOT NULL,
  `services_id` int(11) NOT NULL,
  `doctors_id` int(11) NOT NULL,
  `time_date` datetime NOT NULL,
  `description` varchar(191) NOT NULL,
  `State` int(11) DEFAULT NULL,
  `reason_reject` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `despesas`
--

CREATE TABLE `despesas` (
  `id` int(11) NOT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Extraindo dados da tabela `despesas`
--

INSERT INTO `despesas` (`id`, `descricao`, `valor`, `data`, `created_at`) VALUES
(9, 'luz', 10.00, '2026-03-12', '2026-03-12 09:02:12');

-- --------------------------------------------------------

--
-- Estrutura da tabela `doctors`
--

CREATE TABLE `doctors` (
  `id` int(11) NOT NULL,
  `description` text NOT NULL,
  `name` varchar(191) NOT NULL,
  `birth_date` date NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Extraindo dados da tabela `doctors`
--

INSERT INTO `doctors` (`id`, `description`, `name`, `birth_date`, `email`, `password`) VALUES
(5, 'uma profissional altamente experiente e dedicada, com muita compaixÃ£o, especializada em diversas Ã¡reas, como Osteopatia, Hipnose, Mesoterapia HomeopÃ¡tica e Reiki.', 'Filipa Nunes', '1985-12-25', 'terapiasalternativasfn@gmail.com', '$2y$10$cv5WWVbGq7sbpN0/5podaeAFxG437ODA2nRhH9Q534mTTHzssaYKu');

-- --------------------------------------------------------

--
-- Estrutura da tabela `image_banners`
--

CREATE TABLE `image_banners` (
  `id` int(11) NOT NULL,
  `banner_id` int(11) NOT NULL,
  `path_to_image` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `subtitle` varchar(191) NOT NULL,
  `text_button` varchar(191) NOT NULL,
  `url_button` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `image_service`
--

CREATE TABLE `image_service` (
  `id` int(11) NOT NULL,
  `path_to_image` varchar(191) NOT NULL,
  `service_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `politics`
--

CREATE TABLE `politics` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `title` varchar(191) NOT NULL,
  `description` text NOT NULL,
  `price` double DEFAULT NULL,
  `type` enum('online','presencial','','') NOT NULL DEFAULT 'presencial',
  `path_to_banner` varchar(191) DEFAULT NULL,
  `url_friendly` varchar(191) DEFAULT NULL,
  `color` enum('#FF0000','#FF00FF','#00FF00','#FFD700','#0000FF','','') DEFAULT NULL,
  `duration` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Extraindo dados da tabela `services`
--

INSERT INTO `services` (`id`, `parent_id`, `title`, `description`, `price`, `type`, `path_to_banner`, `url_friendly`, `color`, `duration`) VALUES
(45, 0, 'Osteopatia', 'A osteopatia Ã© uma abordagem terapÃªutica que vÃª o corpo como um sistema integrado, onde ossos, mÃºsculos, articulaÃ§Ãµes, nervos e Ã³rgÃ£os trabalham em conjunto.', 40, 'presencial', 'imagens/servico_69a817e228a101.79652361.png', NULL, '#FF00FF', 60),
(46, 0, 'Hipnose ', 'A hipnose Ã© uma tÃ©cnica que utiliza um estado alterado de consciÃªncia, semelhante a um relaxamento profundo para facilitar o acesso a memÃ³rias que estÃ£o guardadas no subconsciente e que possam estar ligadas a dificuldades emocionais atuais.', 0, 'presencial', 'imagens/servico_69a817ffeca131.95141325.png', NULL, '#0000FF', 0),
(47, 0, 'Reiki', 'Reiki Ã© uma terapia de origem japonesa que utiliza a imposiÃ§Ã£o das mÃ£os para transmiÃ§Ã£o da energia universal, para promover relaxamento, bem estar e equilÃ­brio energÃ©tico do corpo. ', 30, 'presencial', 'imagens/servico_69a81af9e5a608.55883227.png', NULL, '#FF0000', 60),
(60, 0, 'Mesa radiÃ³nica', 'A mesa radiÃ³nica Ã© uma terapia energÃ©tica que utiliza sÃ­mbolos, grÃ¡ficos e um pÃªndulo para identificar e harmonizar desequilÃ­brios no campo vibracional de uma pessoa, espaÃ§o ou situaÃ§Ã£o. O objetivo Ã© promover alinhamento, clareza e desbloqueio de padrÃµes que possam estar a interferir no bem estar.', 0, 'presencial', 'imagens/servico_69a81a0ab85251.93247910.png', NULL, '#FFD700', 90),
(61, 0, 'Mesoterapia HomeopÃ¡tica ', 'A mesoterapia homeopÃ¡tica consiste na administraÃ§Ã£o de pequenas doses de medicaÃ§Ã£o homeopÃ¡tica, diretamente nos tecidos a serem tratados atravÃ©s de microinjeÃ§Ãµes.', 20, 'presencial', 'imagens/servico_69a8173c3ae922.22923887.png', NULL, '#00FF00', 15),
(62, 0, 'Massagem', 'A massagem Ã© um serviÃ§o terapÃªutico e relaxante que ajuda a aliviar tensÃµes musculares, reduzir o stress e promover o bem-estar fÃ­sico e mental. AtravÃ©s de tÃ©cnicas manuais especÃ­ficas, melhora a circulaÃ§Ã£o, aumenta a flexibilidade e proporciona uma sensaÃ§Ã£o profunda de relaxamento. ', 0, 'presencial', 'imagens/servico_69a81af0a5dc68.41759981.png', NULL, '#0000FF', 0),
(71, 62, 'Massagem Pernas', '...', 25, 'presencial', '', NULL, '#0000FF', 30),
(73, 62, 'Massagem Relaxante', '...', 40, 'presencial', '', NULL, '#0000FF', 60),
(74, 46, 'Hipnose Hipnoterapia', '...', 50, 'presencial', '', NULL, '#0000FF', 120),
(75, 46, 'Hipnose Banda GÃ¡strica', '...', 85, 'presencial', '', NULL, '#0000FF', 120),
(76, 46, 'Hipnose Deixar de Fumar', '...', 250, 'presencial', '', NULL, '#0000FF', 120);

-- --------------------------------------------------------

--
-- Estrutura da tabela `witnesses`
--

CREATE TABLE `witnesses` (
  `id` int(11) NOT NULL,
  `path_to_image` varchar(191) NOT NULL,
  `coment` text NOT NULL,
  `name` varchar(191) NOT NULL,
  `age` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Extraindo dados da tabela `witnesses`
--

INSERT INTO `witnesses` (`id`, `path_to_image`, `coment`, `name`, `age`) VALUES
(11, '../imagens/651b1f01e15317e8a1c80f7842e9c5c8-removebg-preview.png', 'wqeq', 'para ricardo', 222);

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `about`
--
ALTER TABLE `about`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `consults`
--
ALTER TABLE `consults`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_service_consult` (`services_id`),
  ADD KEY `fk_doctor_consult` (`doctors_id`),
  ADD KEY `fk_client_consult` (`clients_id`);

--
-- Índices para tabela `despesas`
--
ALTER TABLE `despesas`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `image_banners`
--
ALTER TABLE `image_banners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_banners` (`banner_id`);

--
-- Índices para tabela `image_service`
--
ALTER TABLE `image_service`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_service` (`service_id`);

--
-- Índices para tabela `politics`
--
ALTER TABLE `politics`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `witnesses`
--
ALTER TABLE `witnesses`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de tabela `consults`
--
ALTER TABLE `consults`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT de tabela `despesas`
--
ALTER TABLE `despesas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `image_banners`
--
ALTER TABLE `image_banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `image_service`
--
ALTER TABLE `image_service`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `politics`
--
ALTER TABLE `politics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT de tabela `witnesses`
--
ALTER TABLE `witnesses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `consults`
--
ALTER TABLE `consults`
  ADD CONSTRAINT `fk_client_consult` FOREIGN KEY (`clients_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doctor_consult` FOREIGN KEY (`doctors_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_service_consult` FOREIGN KEY (`services_id`) REFERENCES `services` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `image_banners`
--
ALTER TABLE `image_banners`
  ADD CONSTRAINT `fk_banners` FOREIGN KEY (`banner_id`) REFERENCES `banners` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `image_service`
--
ALTER TABLE `image_service`
  ADD CONSTRAINT `fk_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
