-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Дек 16 2025 г., 16:56
-- Версия сервера: 8.0.24
-- Версия PHP: 7.1.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `org_requisites`
--

-- --------------------------------------------------------

--
-- Структура таблицы `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `categories`
--

INSERT INTO `categories` (`id`, `category_name`, `sort_order`) VALUES
(1, 'Основные реквизиты', 1),
(2, 'Руководство', 2),
(3, 'Юридический адрес', 3),
(4, 'Коды статистики', 4),
(5, 'Налоговая информация', 5),
(6, 'Деятельность', 6),
(7, 'Контакты', 7),
(8, 'Прочая информация', 8);

-- --------------------------------------------------------

--
-- Структура таблицы `items`
--

CREATE TABLE `items` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `value` text NOT NULL,
  `description` text,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `items`
--

INSERT INTO `items` (`id`, `category_id`, `title`, `value`, `description`, `sort_order`) VALUES
(1, 1, 'ОГРН', '1020201384092', 'от 31 декабря 2002 г.', 1),
(2, 1, 'ИНН', '0234002797', NULL, 2),
(3, 1, 'КПП', '023401001', NULL, 3),
(4, 1, 'Дата регистрации', '29.07.1994', NULL, 4),
(5, 2, 'Должность руководителя', 'ПРЕДСЕДАТЕЛЬ КОМИТЕТА - НАЧАЛЬНИК ОТДЕЛА', NULL, 1),
(6, 2, 'ФИО руководителя', 'Агапова Елена Ивановна', NULL, 2),
(7, 2, 'Дата назначения', '31 июля 2019 г.', NULL, 3),
(8, 3, 'Адрес', '452230, Республика Башкортостан, Кушнаренковский район, село Кушнаренково, Садовая ул., д. 19', NULL, 1),
(9, 4, 'ОКПО', '39983007', NULL, 1),
(10, 4, 'ОКАТО', '80240835001', NULL, 2),
(11, 4, 'ОКТМО', '80640435101', NULL, 3),
(12, 4, 'ОКФС', '13', 'Собственность субъектов Российской Федерации', 4),
(13, 4, 'ОКОГУ', '2300280', 'Органы исполнительной власти субъектов Российской Федерации, осуществляющие другие функции', 5),
(14, 4, 'ОКОПФ', '75204', 'Государственные казенные учреждения субъектов Российской Федерации', 6),
(15, 5, 'Налоговый орган', 'Межрайонная инспекция ФНС России № 1 по Республике Башкортостан', 'с 22 июня 1995 г.', 1),
(16, 5, 'Специальный налоговый режим', 'не применяется', NULL, 2),
(17, 5, 'Реестр МСП', 'не входит', NULL, 3),
(18, 6, 'Основной вид деятельности', 'Деятельность органов государственной власти субъектов Российской Федерации по осуществлению своих полномочий в городах и районах (84.11.22)', NULL, 1),
(19, 6, 'Дополнительные виды деятельности', 'не указаны', NULL, 2),
(20, 7, 'Телефон 1', '+7 (917) 794-97-42', 'из ЕГРЮЛ', 1),
(21, 7, 'Телефон 2', '+7 (34780) 5-29-97', NULL, 2),
(22, 7, 'Электронная почта 1', 'kus27@ufamts.ru', NULL, 3),
(23, 7, 'Электронная почта 2', 'kus11@mail.ru', NULL, 4),
(24, 7, 'Сайт', 'не указан', NULL, 5),
(25, 8, 'Среднесписочная численность', 'нет данных', NULL, 1),
(26, 8, 'Правопреемник', 'Минземимущество РБ', NULL, 2),
(27, 8, 'Подробнее', 'в выписке из ЕГРЮЛ', NULL, 3),
(28, 8, 'Полное наименование', 'Комитет по управлению собственностью Министерства земельных и имущественных отношений Республики Башкортостан по Кушнаренковскому району', NULL, 4);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблицы `items`
--
ALTER TABLE `items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
