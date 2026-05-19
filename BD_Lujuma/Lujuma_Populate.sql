rem NAME
rem   Lujuma_Populate.sql - Populate the Lujuma tables with data.
rem DESCRIPTION
rem   This script populates the tables with rows of data. It only requires 4 tables.
rem SCHEMA VERSION
rem   1
rem
rem RELEASE DATE
rem   18-MAY-2026

REM *************************** insert data into the ETIQUETA table

INSERT INTO ETIQUETA (Nombre) VALUES ('High protein');
INSERT INTO ETIQUETA (Nombre) VALUES ('Gluten-Free');
INSERT INTO ETIQUETA (Nombre) VALUES ('Meal Prep');
INSERT INTO ETIQUETA (Nombre) VALUES ('Low Sugar');
INSERT INTO ETIQUETA (Nombre) VALUES ('Vegan');
INSERT INTO ETIQUETA (Nombre) VALUES ('High Fiber');
INSERT INTO ETIQUETA (Nombre) VALUES ('Dairy-Free');
INSERT INTO ETIQUETA (Nombre) VALUES ('Vegetarian');
INSERT INTO ETIQUETA (Nombre) VALUES ('Low Fat');
INSERT INTO ETIQUETA (Nombre) VALUES ('Omega-3');
INSERT INTO ETIQUETA (Nombre) VALUES ('Low Carb');
INSERT INTO ETIQUETA (Nombre) VALUES ('Quick Recipe');

REM *************************** insert data into the ETIQUETA table

INSERT INTO INGREDIENTE (Nombre) VALUES ('Salt');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Pepper');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Paprika');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Chicken breast');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Cooked quinoa');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Spinach');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Olive oil');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Chickpeas');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Cherry tomatoes');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Cucumber');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Red onion');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Lemon juice');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Greek yogurt');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Mixed berries');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Granola');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Honey');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Salmon fillet');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Sweet potato');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Brocoli');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Tofu');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Bell peppers');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Soy sauce');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Garlic');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Ground turkey');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Lettuce leaves');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Onion');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Low-sodium soy sauce');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Oat');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Almond milk');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Chia seeds');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Banana');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Cinnamon');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Egg whites');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Mushrooms');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Tomato');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Cooking spray');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Shrimp');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Brown rice');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Carrots');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Zucchini');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Protein powder');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Peanut butter');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Ice cubes');
INSERT INTO INGREDIENTE (Nombre) VALUES ('Avocado');

REM *************************** insert data into the LIBRO_RECETA table
INSERT INTO LIBRO_RECETA (Nombre) VALUES ('First Book');

REM *************************** insert data into the RECETA_PREDETERMINADA table
INSERT INTO RECETA_PREDETERMINADA (Nombre, Proteina, Carbohidrato, Grasa, Caloria, Azucar, Preparacion, MinutoPreparacion) 
VALUES ('Grilled Chicken Quinoa Bowl', 38, 32, 12, 390, 4, 'Season the chicken with salt, pepper, and paprika, then grill it for about 6–7 minutes on each side until fully cooked. Prepare the quinoa according to package instructions and place it in a bowl with fresh spinach. Slice the avocado and grilled chicken, add them on top, and drizzle everything with olive oil before serving.', 25, 1);

INSERT INTO RECETA_PREDETERMINADA (Nombre, Proteina, Carbohidrato, Grasa, Caloria, Azucar, Preparacion, MinutoPreparacion) 
VALUES ('Vegan Chickpea Salad', 16, 35, 10, 310, 6, 'Chop the tomatoes, cucumber, and red onion into small pieces and place them in a large bowl with the chickpeas. Add lemon juice and olive oil, then mix everything together until well combined. Serve fresh or chilled.', 15, 1);

REM *************************** insert data into the RECCRE_ETI table
INSERT INTO RECPRE_ETI (RECETA_PREDETERMINADA_IdReceta, ETIQUETA_IdEtiqueta) VALUES (1, 1);
INSERT INTO RECPRE_ETI (RECETA_PREDETERMINADA_IdReceta, ETIQUETA_IdEtiqueta) VALUES (1, 2);
INSERT INTO RECPRE_ETI (RECETA_PREDETERMINADA_IdReceta, ETIQUETA_IdEtiqueta) VALUES (1, 3);
INSERT INTO RECPRE_ETI (RECETA_PREDETERMINADA_IdReceta, ETIQUETA_IdEtiqueta) VALUES (1, 4);

INSERT INTO RECPRE_ETI (RECETA_PREDETERMINADA_IdReceta, ETIQUETA_IdEtiqueta) VALUES (2, 5);
INSERT INTO RECPRE_ETI (RECETA_PREDETERMINADA_IdReceta, ETIQUETA_IdEtiqueta) VALUES (2, 6);
INSERT INTO RECPRE_ETI (RECETA_PREDETERMINADA_IdReceta, ETIQUETA_IdEtiqueta) VALUES (2, 7);
INSERT INTO RECPRE_ETI (RECETA_PREDETERMINADA_IdReceta, ETIQUETA_IdEtiqueta) VALUES (2, 2);


REM *************************** insert data into the RECCRE_ING table
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (1, 4, '150 g');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (1, 5, '1/2 cup');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (1, 6, '1 cup');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (1, 44, '1/4');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (1, 1, '1 tsp');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (1, 1, 'As you want');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (1, 2, 'As you want');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (1, 3, 'As you want');

INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (2, 8, '1 cup');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (2, 9, 'As you want');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (2, 10, 'As you want');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (2, 11, 'As you want');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (2, 12, 'As you want');
INSERT INTO RECPRE_ING (RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente, PorcionIngrediente) VALUES (2, 7, '1 tbsp');