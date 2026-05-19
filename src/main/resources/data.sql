-- Migrate utilisateur_role from ordinal to string, remove admins
ALTER TABLE utilisateurs MODIFY COLUMN utilisateur_role VARCHAR(50);
UPDATE utilisateurs SET utilisateur_role = 'Client' WHERE utilisateur_role = '1';
DELETE FROM utilisateurs WHERE utilisateur_role != 'Client';

INSERT IGNORE INTO categories (id, nom, description) VALUES (1, 'Skincare', 'Produits de soin de la peau');
INSERT IGNORE INTO categories (id, nom, description) VALUES (2, 'Makeup', 'Produits de maquillage');
INSERT IGNORE INTO categories (id, nom, description) VALUES (3, 'Haircare', 'Produits de soin des cheveux');

INSERT IGNORE INTO produits (id, nom, description, prix, quantite, image, categorie_id) VALUES
(1, 'Crème Hydratante Luxe', 'Crème de jour ultra nourrissante', 120.00, 50, '1.jpg', 1),
(2, 'Sérum Vitamine C Premium', 'Éclat et anti-taches avancé', 145.00, 30, '2.jpg', 1),
(7, 'Nettoyant Visage Doux Luxe', 'Nettoyage profond sans irritation', 110.00, 60, '7.jpg', 1),
(8, 'Masque Hydratant Intense', 'Hydratation professionnelle', 135.00, 45, '8.jpg', 1),
(9, 'Contour des Yeux Anti-Âge', 'Réduction rides et poches', 160.00, 35, '9.jpg', 1),
(16, 'Eau Micellaire Premium', 'Démaquillage haute efficacité', 105.00, 90, '16.jpg', 1),
(17, 'Crème Anti-Âge Absolue', 'Raffermit et lisse la peau', 220.00, 40, '17.jpg', 1),
(18, 'Gommage Visage Luxe', 'Exfoliation douce professionnelle', 125.00, 55, '18.jpg', 1),
(19, 'Brume Hydratante Glow', 'Hydratation instantanée', 115.00, 80, '19.jpg', 1),
(28, 'Lait Démaquillant Luxe', 'Nettoyage doux et efficace', 108.00, 85, '28.jpg', 1),
(29, 'Crème Solaire SPF50+ Premium', 'Protection maximale UV', 130.00, 120, '29.jpg', 1),
(30, 'Masque Argile Détox Luxe', 'Purifie et resserre les pores', 118.00, 65, '30.jpg', 1),
(31, 'Sérum Acide Hyaluronique Premium', 'Hydratation intense', 180.00, 50, '31.jpg', 1);

INSERT IGNORE INTO produits (id, nom, description, prix, quantite, image, categorie_id) VALUES
(3, 'Fond de Teint Luxe', 'Fini parfait haute couvrance', 150.00, 100, '3.jpg', 2),
(4, 'Mascara Volume Xtreme', 'Volume professionnel longue tenue', 110.00, 200, '4.jpg', 2),
(10, 'Rouge à Lèvres Mat Luxe', 'Couleur intense et durable', 115.00, 120, '10.jpg', 2),
(11, 'Palette Fards Luxe', 'Pigments professionnels haut de gamme', 250.00, 70, '11.jpg', 2),
(12, 'Blush Poudre Glow', 'Effet bonne mine naturel', 105.00, 90, '12.jpg', 2),
(20, 'Fond de Teint Liquide Premium', 'Couverture naturelle parfaite', 170.00, 95, '20.jpg', 2),
(21, 'Correcteur Anti-Cernes Pro', 'Camouflage haute précision', 120.00, 110, '21.jpg', 2),
(22, 'Poudre Compacte Luxe', 'Matifie et fixe le maquillage', 130.00, 130, '22.jpg', 2),
(23, 'Eyeliner Waterproof Pro', 'Trait ultra précis longue tenue', 110.00, 150, '23.jpg', 2),
(32, 'Gloss Lèvres Luxe', 'Brillance et hydratation', 108.00, 140, '32.jpg', 2),
(33, 'Bronzer Soleil Premium', 'Effet bronzage naturel', 125.00, 90, '33.jpg', 2),
(34, 'Palette Contouring Pro', 'Sculpte le visage professionnellement', 210.00, 60, '34.jpg', 2),
(35, 'Base de Maquillage Luxe', 'Prépare la peau parfaitement', 140.00, 75, '35.jpg', 2);

INSERT IGNORE INTO produits (id, nom, description, prix, quantite, image, categorie_id) VALUES
(5, 'Shampooing Réparateur Luxe', 'Réparation profonde capillaire', 120.00, 80, '5.jpg', 3),
(6, 'Huile Cheveux Premium', 'Nutrition intense et brillance', 140.00, 40, '6.jpg', 3),
(13, 'Après-Shampooing Luxe', 'Soin démêlant professionnel', 115.00, 75, '13.jpg', 3),
(14, 'Sérum Capillaire Brillance Pro', 'Cheveux soyeux et brillants', 130.00, 50, '14.jpg', 3),
(15, 'Masque Cheveux Intense', 'Réparation profonde kératine', 160.00, 40, '15.jpg', 3),
(24, 'Gel Coiffant Pro', 'Fixation forte professionnelle', 110.00, 100, '24.jpg', 3),
(25, 'Spray Thermo-Protecteur Luxe', 'Protection chaleur avancée', 125.00, 70, '25.jpg', 3),
(26, 'Shampooing Anti-Chute Premium', 'Renforce les racines', 135.00, 60, '26.jpg', 3),
(27, 'Huile d''Argan Luxe', 'Soin marocain premium', 150.00, 45, '27.jpg', 3),
(36, 'Shampooing Sec Luxe', 'Fraîcheur instantanée', 110.00, 110, '36.jpg', 3),
(37, 'Sérum Anti-Frisottis Pro', 'Lissage parfait', 120.00, 55, '37.jpg', 3),
(38, 'Masque Kératine Luxe', 'Réparation intense cheveux abîmés', 180.00, 40, '38.jpg', 3),
(39, 'Brosse Lissante Pro', 'Coiffage rapide professionnel', 200.00, 30, '39.jpg', 3);
