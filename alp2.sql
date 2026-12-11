-- 1. Выбрать все редкие предметы из коллекции стеклянных доспехов.
-- (Предполагается, что редкость указана в столбце rarity, коллекция - collection_name)
SELECT * 
FROM items 
WHERE rarity = 'Rare' 
  AND collection_name = 'Стеклянные доспехи';

-- 2. Выбрать все железные кирасы, вероятность нахождения которых ниже 20%.
-- (Вероятность указана в процентах, столбец probability)
SELECT * 
FROM items 
WHERE item_name = 'Железная кираса' 
  AND probability < 20;

-- 3. Создать таблицу, содержащую данные 1 запроса с указанием коллекций и вероятностей нахождения в игре.
-- (Создаем новую таблицу на основе первого запроса)
SELECT item_name, collection_name, probability
INTO Rare_Glass_Armor
FROM items 
WHERE rarity = 'Rare' 
  AND collection_name = 'Стеклянные доспехи';

-- 4. Добавить в созданную таблицу все предметы, стоимость которых кратна 200 рублям.
-- (Используем оператор остатка от деления % для поиска кратных чисел)
INSERT INTO Rare_Glass_Armor (item_name, collection_name, probability)
SELECT item_name, collection_name, probability
FROM items
WHERE price % 200 = 0;

-- 5. В созданной таблице уменьшить до нуля вероятность нахождения всем предметам, которые можно продать.
-- (Предполагается, что есть столбец is_sellable типа boolean)
UPDATE Rare_Glass_Armor
SET probability = 0
WHERE is_sellable = TRUE; 
-- Если столбец называется иначе (например, can_sell), замените is_sellable

-- 6. Удалить из созданной таблицы все предметы, характеристика которых состоит меньше, чем из 5 слов.
-- (Используем регулярное выражение для разделения текста по пробелам и считаем количество элементов)
DELETE FROM Rare_Glass_Armor
WHERE array_length(regexp_split_to_array(description, '\s+'), 1) < 5;
-- Если столбец с характеристикой называется иначе (например, item_desc), замените description

-- 7. Посчитать среднюю вероятность нахождения в игре для каждого наименования предмета одежды.
-- (Группируем по названию предмета, фильтруем только одежду)
SELECT item_name, AVG(probability) AS avg_probability
FROM items
WHERE item_type = 'Одежда' 
-- Если тип предмета указан в другом столбце (например, category), замените item_type
GROUP BY item_name;