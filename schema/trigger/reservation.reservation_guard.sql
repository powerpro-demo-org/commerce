CREATE TRIGGER reservation_guard BEFORE INSERT OR UPDATE OF inventory_level_id, fulfillment_item_id ON commerce.reservation FOR EACH ROW EXECUTE FUNCTION commerce.reservation_guard();
