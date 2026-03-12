-- ============================================================
-- PointsWallet Seed Data — Comprehensive Canadian Programs & Cards
-- ============================================================

-- Program Categories
INSERT INTO program_categories (id, name, display_order) VALUES
(1, 'Airline', 1),
(2, 'Hotel', 2),
(3, 'Coalition', 3),
(4, 'Retail', 4),
(5, 'Bank', 5),
(6, 'Other', 6);

SELECT setval('program_categories_id_seq', 6);

-- ============================================================
-- LOYALTY PROGRAMS
-- ============================================================

INSERT INTO loyalty_programs (id, name, category_id, currency_name, estimated_cpp, website, display_order) VALUES
-- Airlines
(1,  'Aeroplan (Air Canada)',            1, 'Aeroplan points',       1.50, 'https://www.aircanada.com/aeroplan', 1),
(2,  'WestJet Rewards',                  1, 'WestJet dollars',     100.00, 'https://www.westjet.com/rewards', 2),
(3,  'Alaska Airlines Mileage Plan',     1, 'Alaska miles',          1.50, 'https://www.alaskaair.com/mileageplan', 3),
(4,  'Delta SkyMiles',                   1, 'SkyMiles',              1.20, 'https://www.delta.com/skymiles', 4),
(5,  'United MileagePlus',               1, 'MileagePlus miles',     1.20, 'https://www.united.com/mileageplus', 5),
(6,  'British Airways Executive Club',   1, 'Avios',                 1.30, 'https://www.britishairways.com/executive-club', 6),
(7,  'American Airlines AAdvantage',     1, 'AAdvantage miles',      1.20, 'https://www.aa.com/aadvantage', 7),
(8,  'Air France/KLM Flying Blue',       1, 'Flying Blue miles',     1.20, 'https://www.flyingblue.com', 8),
(9,  'Cathay Pacific Asia Miles',        1, 'Asia Miles',            1.00, 'https://www.asiamiles.com', 9),
(10, 'Emirates Skywards',                1, 'Skywards miles',        1.00, 'https://www.emirates.com/skywards', 10),
(11, 'Singapore Airlines KrisFlyer',     1, 'KrisFlyer miles',       1.40, 'https://www.singaporeair.com/krisflyer', 11),
(12, 'Turkish Airlines Miles&Smiles',    1, 'Miles&Smiles miles',    1.20, 'https://www.turkishairlines.com/miles-and-smiles', 12),
(13, 'Qantas Frequent Flyer',            1, 'Qantas points',         1.10, 'https://www.qantas.com/frequentflyer', 13),
(14, 'Porter Airlines VIPorter',         1, 'VIPorter points',       1.00, 'https://www.flyporter.com/viporter', 14),
(15, 'Korean Air SKYPASS',               1, 'SKYPASS miles',          1.20, 'https://www.koreanair.com/skypass', 15),
(16, 'ANA Mileage Club',                 1, 'ANA miles',             1.30, 'https://www.ana.co.jp/en/us/amc', 16),
(17, 'Japan Airlines Mileage Bank',      1, 'JAL miles',             1.20, 'https://www.jal.co.jp/en/jmb', 17),
(18, 'Etihad Guest',                     1, 'Etihad Guest miles',    1.00, 'https://www.etihadguest.com', 18),
(19, 'Flair Airlines',                   1, 'Flair dollars',       100.00, 'https://flyflair.com', 19),
(20, 'Lynx Air (defunct)',               1, 'Lynx points',           0.00, NULL, 20),

-- Hotels
(21, 'Marriott Bonvoy',                  2, 'Bonvoy points',         0.70, 'https://www.marriott.com/loyalty', 1),
(22, 'Hilton Honors',                    2, 'Hilton points',         0.50, 'https://www.hilton.com/hilton-honors', 2),
(23, 'IHG One Rewards',                  2, 'IHG points',            0.50, 'https://www.ihg.com/one-rewards', 3),
(24, 'World of Hyatt',                   2, 'Hyatt points',          1.70, 'https://world.hyatt.com', 4),
(25, 'Wyndham Rewards',                  2, 'Wyndham points',        0.70, 'https://www.wyndhamrewards.com', 5),
(26, 'Choice Privileges',                2, 'Choice points',         0.60, 'https://www.choicehotels.com/choice-privileges', 6),
(27, 'Best Western Rewards',             2, 'BW Rewards points',     0.60, 'https://www.bestwestern.com/rewards', 7),
(28, 'Radisson Rewards',                 2, 'Radisson points',       0.40, 'https://www.radissonhotels.com/rewards', 8),
(29, 'Accor Live Limitless (ALL)',        2, 'ALL points',            2.00, 'https://all.accor.com', 9),
(30, 'Sonesta Travel Pass',              2, 'Sonesta points',        0.50, 'https://www.sonesta.com/travelpass', 10),

-- Coalition
(31, 'Air Miles',                         3, 'Air Miles',            10.00, 'https://www.airmiles.ca', 1),
(32, 'Scene+',                            3, 'Scene+ points',         1.00, 'https://www.scene.ca', 2),
(33, 'PC Optimum',                        3, 'PC Optimum points',     0.10, 'https://www.pcoptimum.ca', 3),

-- Retail
(34, 'Triangle Rewards',                  4, 'CT Money',              0.40, 'https://www.triangle.com', 1),
(35, 'Journie Rewards',                   4, 'Journie points',       0.10, 'https://www.journierewards.com', 2),
(36, 'More Rewards',                      4, 'More Rewards points',   0.10, 'https://www.morerewards.ca', 3),
(37, 'Starbucks Rewards',                 4, 'Starbucks Stars',       4.00, 'https://www.starbucks.ca/rewards', 4),
(38, 'Tim Hortons Rewards',               4, 'Tims points',           0.10, 'https://www.timhortons.ca/tims-rewards', 5),
(39, 'McDonald''s MyMcD''s Rewards',      4, 'MyMcD''s points',       0.10, 'https://www.mcdonalds.com/ca/en-ca/mymcds.html', 6),
(40, 'Subway MVP Rewards',                4, 'Subway tokens',         0.10, 'https://www.subway.com/en-CA', 7),
(41, 'Circle K Inner Circle',             4, 'Inner Circle points',   0.10, 'https://www.circlek.com/innercircle', 8),
(42, 'Shell Go+',                          4, 'Shell points',          0.10, 'https://www.shell.ca/motorist/shell-go-plus', 9),
(43, 'Costco Executive Cashback',          4, 'Cashback (2%)',       100.00, 'https://www.costco.ca', 10),
(44, 'IKEA Family',                        4, 'IKEA offers',           0.00, 'https://www.ikea.com/ca/en/ikea-family', 11),
(45, 'Sephora Beauty Insider',             4, 'Beauty Insider points', 0.10, 'https://www.sephora.com/beauty-insider', 12),
(46, 'Sport Chek / Atmosphere',            4, 'Triangle CT Money',     0.40, 'https://www.sportchek.ca', 13),
(47, 'Petro-Canada',                       4, 'Petro-Points',          0.10, 'https://www.petro-canada.ca', 14),
(48, 'Esso (Journie)',                     4, 'Journie points',        0.10, 'https://www.esso.ca', 15),
(49, 'Shoppers Drug Mart (PC Optimum)',    4, 'PC Optimum points',     0.10, 'https://www.shoppersdrugmart.ca', 16),
(50, 'Great Canadian Rewards',             4, 'GCR points',            0.50, 'https://www.greatcanadianrewards.ca', 17),

-- Bank Reward Programs
(51, 'Amex Membership Rewards',            5, 'MR points',             2.00, 'https://www.americanexpress.com/ca', 1),
(52, 'RBC Avion Rewards',                  5, 'Avion points',          1.00, 'https://www.rbcrewards.com', 2),
(53, 'CIBC Aventura Rewards',              5, 'Aventura points',       1.00, 'https://www.cibc.com/aventura', 3),
(54, 'TD Rewards',                          5, 'TD points',             0.50, 'https://www.td.com/tdrewards', 4),
(55, 'BMO Rewards',                         5, 'BMO points',            0.70, 'https://www.bmo.com/bmorewards', 5),
(56, 'Scotia Rewards',                      5, 'Scotia points',         1.00, 'https://www.scotiarewards.com', 6),
(57, 'HSBC Rewards',                        5, 'HSBC points',           0.50, 'https://www.hsbc.ca/rewards', 7),
(58, 'National Bank Rewards',              5, 'NB points',              0.50, 'https://www.nbc.ca', 8),
(59, 'Desjardins Bonidollars',             5, 'Bonidollars',          100.00, 'https://www.desjardins.com', 9),
(60, 'Tangerine Cashback',                 5, 'Cashback (%)',        100.00, 'https://www.tangerine.ca', 10),
(61, 'Simplii Financial Cashback',         5, 'Cashback (%)',        100.00, 'https://www.simplii.com', 11),
(62, 'Neo Financial',                       5, 'Cashback (%)',        100.00, 'https://www.neofinancial.com', 12),
(63, 'KOHO',                                5, 'Cashback (%)',        100.00, 'https://www.koho.ca', 13),
(64, 'STACK',                               5, 'Cashback (%)',        100.00, 'https://www.getstack.ca', 14),
(65, 'Wealthsimple Cash',                   5, 'Cashback (%)',        100.00, 'https://www.wealthsimple.com', 15),
(66, 'Brim Financial Rewards',              5, 'Brim points',           1.00, 'https://bfrrewards.com', 16),

-- Other
(67, 'Rakuten Canada',                      6, 'Cashback ($)',        100.00, 'https://www.rakuten.ca', 1),
(68, 'Drop',                                6, 'Drop points',           0.10, 'https://www.earnwithdrop.com', 2),
(69, 'Ampli (defunct)',                      6, 'Cashback ($)',          0.00, NULL, 3),
(70, 'Paymi (defunct)',                      6, 'Cashback ($)',          0.00, NULL, 4),
(71, 'Presto (transit)',                     6, 'Presto dollars',     100.00, 'https://www.prestocard.ca', 5),
(72, 'Compass Card (transit)',               6, 'Compass dollars',    100.00, 'https://www.compasscard.ca', 6);

SELECT setval('loyalty_programs_id_seq', 72);

-- ============================================================
-- CARD ISSUERS
-- ============================================================

INSERT INTO card_issuers (id, name, website, display_order) VALUES
(1,  'American Express Canada',     'https://www.americanexpress.com/ca', 1),
(2,  'BMO (Bank of Montreal)',       'https://www.bmo.com', 2),
(3,  'CIBC',                        'https://www.cibc.com', 3),
(4,  'Desjardins',                  'https://www.desjardins.com', 4),
(5,  'HSBC Canada',                 'https://www.hsbc.ca', 5),
(6,  'MBNA',                        'https://www.mbna.ca', 6),
(7,  'National Bank of Canada',     'https://www.nbc.ca', 7),
(8,  'Royal Bank of Canada (RBC)',   'https://www.rbc.com', 8),
(9,  'Scotiabank',                   'https://www.scotiabank.com', 9),
(10, 'TD Canada Trust',              'https://www.td.com', 10),
(11, 'Tangerine',                    'https://www.tangerine.ca', 11),
(12, 'Simplii Financial',            'https://www.simplii.com', 12),
(13, 'Canadian Tire Financial',       'https://www.ctfs.com', 13),
(14, 'PC Financial',                  'https://www.pcfinancial.ca', 14),
(15, 'Home Trust',                    'https://www.hometrust.ca', 15),
(16, 'Brim Financial',                'https://bfrrewards.com', 16),
(17, 'Neo Financial',                 'https://www.neofinancial.com', 17),
(18, 'Rogers Bank',                   'https://www.rogersbank.com', 18),
(19, 'Walmart Financial (Duo)',        'https://www.walmart.ca', 19),
(20, 'Coast Capital Savings',          'https://www.coastcapitalsavings.com', 20),
(21, 'Vancity Credit Union',           'https://www.vancity.com', 21),
(22, 'ATB Financial',                  'https://www.atb.com', 22),
(23, 'Meridian Credit Union',          'https://www.meridiancu.ca', 23),
(24, 'Envision Financial',             'https://www.envisionfinancial.ca', 24),
(25, 'Affinity Credit Union',          'https://www.affinitycu.ca', 25),
(26, 'Servus Credit Union',            'https://www.servus.ca', 26),
(27, 'Conexus Credit Union',           'https://www.conexus.ca', 27),
(28, 'KOHO',                           'https://www.koho.ca', 28),
(29, 'Wealthsimple',                   'https://www.wealthsimple.com', 29),
(30, 'STACK',                          'https://www.getstack.ca', 30);

SELECT setval('card_issuers_id_seq', 30);

-- ============================================================
-- CREDIT CARDS (comprehensive Canadian cards)
-- ============================================================

INSERT INTO credit_cards (id, issuer_id, card_name, annual_fee, network, display_order) VALUES
-- American Express Canada (1)
(1,  1, 'American Express Cobalt Card',                191.88, 'Amex', 1),
(2,  1, 'American Express Gold Rewards Card',          175.00, 'Amex', 2),
(3,  1, 'American Express Platinum Card',             999.00, 'Amex', 3),
(4,  1, 'American Express Aeroplan Card',               0.00, 'Amex', 4),
(5,  1, 'American Express Aeroplan Reserve Card',     599.00, 'Amex', 5),
(6,  1, 'Amex SimplyCash Card',                          0.00, 'Amex', 6),
(7,  1, 'Amex SimplyCash Preferred Card',               99.99, 'Amex', 7),
(8,  1, 'American Express Essential Credit Card',       25.00, 'Amex', 8),
(9,  1, 'American Express Green Card',                   0.00, 'Amex', 9),
(10, 1, 'Amex Marriott Bonvoy Card',                   120.00, 'Amex', 10),
(11, 1, 'American Express AIR MILES Platinum Card',     299.00, 'Amex', 11),
(12, 1, 'American Express Business Gold Rewards Card', 199.00, 'Amex', 12),
(13, 1, 'American Express Business Platinum Card',    799.00, 'Amex', 13),
(14, 1, 'American Express Business Edge Card',         99.00, 'Amex', 14),
(15, 1, 'American Express Aeroplan Business Reserve',  599.00, 'Amex', 15),

-- BMO (2)
(16, 2, 'BMO CashBack Mastercard',                       0.00, 'Mastercard', 1),
(17, 2, 'BMO CashBack World Elite Mastercard',         120.00, 'Mastercard', 2),
(18, 2, 'BMO Rewards Mastercard',                         0.00, 'Mastercard', 3),
(19, 2, 'BMO Rewards World Elite Mastercard',          150.00, 'Mastercard', 4),
(20, 2, 'BMO AIR MILES Mastercard',                       0.00, 'Mastercard', 5),
(21, 2, 'BMO AIR MILES World Elite Mastercard',        120.00, 'Mastercard', 6),
(22, 2, 'BMO Preferred Rate Mastercard',                 20.00, 'Mastercard', 7),
(23, 2, 'BMO Eclipse Visa Infinite Card',              120.00, 'Visa', 8),
(24, 2, 'BMO Eclipse Visa Infinite Privilege Card',    199.00, 'Visa', 9),
(25, 2, 'BMO Ascend World Elite Mastercard',           150.00, 'Mastercard', 10),
(26, 2, 'BMO Student Mastercard',                         0.00, 'Mastercard', 11),
(27, 2, 'BMO Shell CashBack Mastercard',                  0.00, 'Mastercard', 12),

-- CIBC (3)
(28, 3, 'CIBC Aventura Visa Infinite Card',            139.00, 'Visa', 1),
(29, 3, 'CIBC Aventura Visa Infinite Privilege Card',  499.00, 'Visa', 2),
(30, 3, 'CIBC Aventura Gold Visa Card',                139.00, 'Visa', 3),
(31, 3, 'CIBC Aventura Visa Card',                       0.00, 'Visa', 4),
(32, 3, 'CIBC Aventura Visa Card for Students',          0.00, 'Visa', 5),
(33, 3, 'CIBC Aeroplan Visa Infinite Card',            139.00, 'Visa', 6),
(34, 3, 'CIBC Aeroplan Visa Infinite Privilege Card',  599.00, 'Visa', 7),
(35, 3, 'CIBC Aeroplan Visa Card',                       0.00, 'Visa', 8),
(36, 3, 'CIBC Aeroplan Visa Card for Students',          0.00, 'Visa', 9),
(37, 3, 'CIBC Dividend Visa Infinite Card',             99.00, 'Visa', 10),
(38, 3, 'CIBC Dividend Platinum Visa Card',              0.00, 'Visa', 11),
(39, 3, 'CIBC Dividend Visa Card',                       0.00, 'Visa', 12),
(40, 3, 'CIBC Dividend Visa Card for Students',          0.00, 'Visa', 13),
(41, 3, 'CIBC Costco Mastercard',                         0.00, 'Mastercard', 14),
(42, 3, 'CIBC Costco Business Mastercard',                0.00, 'Mastercard', 15),
(43, 3, 'CIBC Adapta Mastercard',                         0.00, 'Mastercard', 16),
(44, 3, 'CIBC Adapta Mastercard for Students',            0.00, 'Mastercard', 17),
(45, 3, 'CIBC Classic Visa Card',                         0.00, 'Visa', 18),
(46, 3, 'CIBC Classic Visa Card for Students',            0.00, 'Visa', 19),
(47, 3, 'CIBC Select Visa Card',                         0.00, 'Visa', 20),
(48, 3, 'CIBC U.S. Dollar Aventura Gold Visa Card',    139.00, 'Visa', 21),
(49, 3, 'CIBC Aventura Visa Card for Business',        139.00, 'Visa', 22),
(50, 3, 'CIBC Aventura Visa Card for Business Plus',   199.00, 'Visa', 23),
(51, 3, 'CIBC Aeroplan Visa Business Card',            139.00, 'Visa', 24),
(52, 3, 'CIBC Aeroplan Visa Business Plus Card',       199.00, 'Visa', 25),
(53, 3, 'CIBC bizline Visa Card',                         0.00, 'Visa', 26),
(54, 3, 'CIBC Corporate Classic Plus Visa Card',          0.00, 'Visa', 27),

-- Desjardins (4)
(55, 4, 'Desjardins Odyssey World Elite Mastercard',   139.00, 'Mastercard', 1),
(56, 4, 'Desjardins Odyssey Visa Infinite Privilege',  400.00, 'Visa', 2),
(57, 4, 'Desjardins Odyssey Gold Visa Card',           110.00, 'Visa', 3),
(58, 4, 'Desjardins Cash Back World Elite Mastercard', 100.00, 'Mastercard', 4),
(59, 4, 'Desjardins Cash Back Mastercard',               0.00, 'Mastercard', 5),
(60, 4, 'Desjardins Classic Visa Card',                   0.00, 'Visa', 6),
(61, 4, 'Desjardins Modulo Visa Card',                    0.00, 'Visa', 7),
(62, 4, 'Desjardins Visa Business Advantage',            50.00, 'Visa', 8),
(63, 4, 'Desjardins Visa US Business',                    0.00, 'Visa', 9),
(64, 4, 'Desjardins Visa Business card',                  0.00, 'Visa', 10),

-- HSBC Canada (5)
(65, 5, 'HSBC World Elite Mastercard',                 149.00, 'Mastercard', 1),
(66, 5, 'HSBC +Rewards Mastercard',                       0.00, 'Mastercard', 2),
(67, 5, 'HSBC Cash Rewards Mastercard',                   0.00, 'Mastercard', 3),

-- MBNA (6)
(68, 6, 'MBNA Rewards World Elite Mastercard',          89.00, 'Mastercard', 1),
(69, 6, 'MBNA Rewards Platinum Plus Mastercard',          0.00, 'Mastercard', 2),
(70, 6, 'MBNA Smart Cash World Mastercard',               0.00, 'Mastercard', 3),
(71, 6, 'MBNA Smart Cash Platinum Plus Mastercard',       0.00, 'Mastercard', 4),
(72, 6, 'MBNA True Line Mastercard',                      0.00, 'Mastercard', 5),
(73, 6, 'MBNA True Line Gold Mastercard',                39.00, 'Mastercard', 6),

-- National Bank of Canada (7)
(74, 7, 'National Bank World Elite Mastercard',        150.00, 'Mastercard', 1),
(75, 7, 'National Bank Allure Mastercard',              110.00, 'Mastercard', 2),
(76, 7, 'National Bank Platinum Mastercard',              0.00, 'Mastercard', 3),
(77, 7, 'National Bank Syncro Mastercard',                0.00, 'Mastercard', 4),
(78, 7, 'National Bank mc1 Mastercard',                   0.00, 'Mastercard', 5),
(79, 7, 'National Bank Mycredit Mastercard',               0.00, 'Mastercard', 6),
(80, 7, 'National Bank ECHO Cashback Mastercard',          0.00, 'Mastercard', 7),
(81, 7, 'National Bank Business Mastercard',               0.00, 'Mastercard', 8),
(82, 7, 'National Bank Platinum Business Mastercard',     99.00, 'Mastercard', 9),

-- RBC (8)
(83,  8, 'RBC Avion Visa Infinite',                    120.00, 'Visa', 1),
(84,  8, 'RBC Avion Visa Infinite Privilege',          399.00, 'Visa', 2),
(85,  8, 'RBC ION+ Visa',                                0.00, 'Visa', 3),
(86,  8, 'RBC Cashback Mastercard',                       0.00, 'Mastercard', 4),
(87,  8, 'RBC Cashback Preferred World Elite Mastercard', 99.00, 'Mastercard', 5),
(88,  8, 'RBC WestJet World Elite Mastercard',          119.00, 'Mastercard', 6),
(89,  8, 'RBC British Airways Visa Infinite',           165.00, 'Visa', 7),
(90,  8, 'RBC Visa Platinum',                              0.00, 'Visa', 8),
(91,  8, 'RBC RateAdvantage Visa',                         0.00, 'Visa', 9),
(92,  8, 'RBC Rewards+ Visa',                               0.00, 'Visa', 10),
(93,  8, 'RBC Student Cashback Visa',                       0.00, 'Visa', 11),
(94,  8, 'RBC U.S. Dollar Visa Gold',                     35.00, 'Visa', 12),
(95,  8, 'RBC Avion Visa Platinum Business',             120.00, 'Visa', 13),
(96,  8, 'RBC Visa Business',                               0.00, 'Visa', 14),
(97,  8, 'RBC Cashback Business Mastercard',                0.00, 'Mastercard', 15),

-- Scotiabank (9)
(98,  9, 'Scotiabank Gold American Express Card',      120.00, 'Amex', 1),
(99,  9, 'Scotiabank Platinum American Express Card',  399.00, 'Amex', 2),
(100, 9, 'Scotia Momentum Visa Infinite Card',          120.00, 'Visa', 3),
(101, 9, 'Scotia Momentum No-Fee Visa Card',              0.00, 'Visa', 4),
(102, 9, 'Scotiabank Scene+ Visa Card',                    0.00, 'Visa', 5),
(103, 9, 'Scotiabank Value Visa Card',                     29.00, 'Visa', 6),
(104, 9, 'Scotiabank Passport Visa Infinite Card',       139.00, 'Visa', 7),
(105, 9, 'Scotia Rewards Visa Card',                       0.00, 'Visa', 8),
(106, 9, 'Scotiabank GM Visa Card',                        0.00, 'Visa', 9),
(107, 9, 'Scotiabank Business Visa Card',                  0.00, 'Visa', 10),
(108, 9, 'Scotia Momentum for Business Visa Card',         0.00, 'Visa', 11),

-- TD (10)
(109, 10, 'TD Aeroplan Visa Infinite Card',             139.00, 'Visa', 1),
(110, 10, 'TD Aeroplan Visa Infinite Privilege Card',   599.00, 'Visa', 2),
(111, 10, 'TD Aeroplan Visa Platinum Card',               89.00, 'Visa', 3),
(112, 10, 'TD Aeroplan Visa Card',                         0.00, 'Visa', 4),
(113, 10, 'TD Cash Back Visa Infinite Card',              89.00, 'Visa', 5),
(114, 10, 'TD Cash Back Visa Card',                        0.00, 'Visa', 6),
(115, 10, 'TD Rewards Visa Card',                          0.00, 'Visa', 7),
(116, 10, 'TD First Class Travel Visa Infinite Card',    139.00, 'Visa', 8),
(117, 10, 'TD Platinum Travel Visa Card',                  89.00, 'Visa', 9),
(118, 10, 'TD Emerald Flex Rate Visa Card',                 0.00, 'Visa', 10),
(119, 10, 'TD Student Visa Card',                           0.00, 'Visa', 11),
(120, 10, 'TD U.S. Dollar Visa Card',                      39.00, 'Visa', 12),
(121, 10, 'TD Business Travel Visa Card',                   0.00, 'Visa', 13),
(122, 10, 'TD Aeroplan Visa Business Card',               139.00, 'Visa', 14),

-- Tangerine (11)
(123, 11, 'Tangerine Money-Back Credit Card',              0.00, 'Mastercard', 1),
(124, 11, 'Tangerine World Mastercard',                    0.00, 'Mastercard', 2),

-- Simplii Financial (12)
(125, 12, 'Simplii Financial Cash Back Visa Card',         0.00, 'Visa', 1),
(126, 12, 'Simplii Financial No Fee Visa Card',            0.00, 'Visa', 2),

-- Canadian Tire Financial (13)
(127, 13, 'Triangle World Elite Mastercard',                0.00, 'Mastercard', 1),
(128, 13, 'Triangle Mastercard',                            0.00, 'Mastercard', 2),
(129, 13, 'Gas Advantage Mastercard',                       0.00, 'Mastercard', 3),

-- PC Financial (14)
(130, 14, 'PC Financial World Elite Mastercard',            0.00, 'Mastercard', 1),
(131, 14, 'PC Financial World Mastercard',                  0.00, 'Mastercard', 2),
(132, 14, 'PC Financial Mastercard',                        0.00, 'Mastercard', 3),

-- Home Trust (15)
(133, 15, 'Home Trust Preferred Visa Card',                 0.00, 'Visa', 1),
(134, 15, 'Home Trust Secured Visa Card',                   0.00, 'Visa', 2),
(135, 15, 'Home Trust Equityline Visa',                     0.00, 'Visa', 3),

-- Brim Financial (16)
(136, 16, 'Brim World Elite Mastercard',                   199.00, 'Mastercard', 1),
(137, 16, 'Brim Mastercard',                                 0.00, 'Mastercard', 2),

-- Neo Financial (17)
(138, 17, 'Neo Mastercard',                                  0.00, 'Mastercard', 1),
(139, 17, 'Neo Secured Credit Card',                         0.00, 'Mastercard', 2),

-- Rogers Bank (18)
(140, 18, 'Rogers World Elite Mastercard',                   0.00, 'Mastercard', 1),
(141, 18, 'Rogers Platinum Mastercard',                      0.00, 'Mastercard', 2),

-- Walmart (Duo) (19)
(142, 19, 'Walmart Rewards Mastercard',                      0.00, 'Mastercard', 1),
(143, 19, 'Walmart Rewards World Mastercard',                0.00, 'Mastercard', 2);

SELECT setval('credit_cards_id_seq', 143);

-- ============================================================
-- CARD ↔ PROGRAM LINKS
-- ============================================================

INSERT INTO card_program_links (credit_card_id, loyalty_program_id, is_primary) VALUES
-- Amex → MR / Aeroplan / Marriott / Air Miles
(1,  51, true),   -- Cobalt → MR
(2,  51, true),   -- Gold → MR
(3,  51, true),   -- Platinum → MR
(4,  1,  true),   -- Aeroplan Card → Aeroplan
(5,  1,  true),   -- Aeroplan Reserve → Aeroplan
(10, 21, true),   -- Marriott Bonvoy → Marriott
(11, 31, true),   -- Air Miles Platinum → Air Miles

-- BMO → BMO Rewards / Air Miles
(16, 55, false),  -- CashBack → cashback
(17, 55, false),  -- CashBack WE → cashback
(18, 55, true),   -- Rewards → BMO Rewards
(19, 55, true),   -- Rewards WE → BMO Rewards
(20, 31, true),   -- Air Miles → Air Miles
(21, 31, true),   -- Air Miles WE → Air Miles
(25, 55, true),   -- Ascend → BMO Rewards

-- CIBC → Aventura / Aeroplan
(28, 53, true),   -- Aventura Infinite → Aventura
(29, 53, true),   -- Aventura Infinite Privilege → Aventura
(30, 53, true),   -- Aventura Gold → Aventura
(31, 53, true),   -- Aventura → Aventura
(33, 1,  true),   -- Aeroplan Infinite → Aeroplan
(34, 1,  true),   -- Aeroplan Infinite Privilege → Aeroplan
(35, 1,  true),   -- Aeroplan → Aeroplan

-- RBC → Avion / WestJet / Avios
(83, 52, true),   -- Avion Infinite → Avion
(84, 52, true),   -- Avion Infinite Privilege → Avion
(88, 2,  true),   -- WestJet WE → WestJet
(89, 6,  true),   -- BA Visa → Avios

-- Scotiabank → Scene+ / Scotia Rewards
(98,  32, true),  -- Gold Amex → Scene+
(99,  32, true),  -- Platinum Amex → Scene+
(100, 32, true),  -- Momentum Infinite → Scene+
(101, 32, true),  -- Momentum No-Fee → Scene+
(102, 32, true),  -- Scene+ Visa → Scene+
(104, 56, true),  -- Passport Infinite → Scotia Rewards

-- TD → Aeroplan / TD Rewards
(109, 1,  true),  -- Aeroplan Infinite → Aeroplan
(110, 1,  true),  -- Aeroplan Infinite Privilege → Aeroplan
(111, 1,  true),  -- Aeroplan Platinum → Aeroplan
(112, 1,  true),  -- Aeroplan → Aeroplan
(115, 54, true),  -- Rewards → TD Rewards
(116, 54, true),  -- First Class → TD Rewards

-- PC Financial → PC Optimum
(130, 33, true),  -- WE → PC Optimum
(131, 33, true),  -- World → PC Optimum
(132, 33, true),  -- MC → PC Optimum

-- Canadian Tire → Triangle
(127, 34, true),  -- WE → Triangle
(128, 34, true),  -- MC → Triangle

-- Brim → Brim Rewards
(136, 66, true),  -- WE → Brim
(137, 66, true);  -- MC → Brim
