Inlämningsuppgift 2

Del A
1. Anna Berg samt hennes telefonnummer står på flera rader i tabellen, för varje besök och bägge hennes djur. Om hon byter efternamn eller telefonnummer, måste vi ändra på flera ställen, vilket kan leda till en uppdateringsanomali dvs vi kanske missar ändra i någon av de flera cellerna. 
2. Jag använder följande SQL-queries (eller SQL-kommandon): create database, use, create table, drop table.
3. Antal ägare = 4, djur = 5, antal besök = 6.

Del B
5. Jag försöker bryta mot unique-regeln genom att göra en insert med tel nr som finns redan. MySQL avisar insättning med ett felmeddelande: [23000][1062] Duplicate entry '070-111 11 11' for key 'owner.unique_owner_phone'. Som explicit berättar att just den här tel nr används redan och vilken regel vi bryter mot. 
För att inte bryta mot foreign key-regeln måste id med en foreign key existera i den andra tabellen, alltså där den är en primary key. Jag testar därför att lägga till i pet tabellen en rad med obefintlig owner-id. Jag får ett felmeddelande om att jag bryter mot foreign key constraint: [23000][1452] Cannot add or update a child row: a foreign key constraint fails (`vetclinic`.`pet`, CONSTRAINT `pet_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `owner` (`owner_id`)). 
6. 

