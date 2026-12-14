CREATE TRIGGER order_ship_by_on_insert BEFORE INSERT ON commerce."order" FOR EACH ROW EXECUTE FUNCTION commerce.order_ship_by_on_insert();
