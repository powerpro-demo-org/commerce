CREATE TRIGGER inventory_item_set_updated_at BEFORE UPDATE ON commerce.inventory_item FOR EACH ROW EXECUTE FUNCTION set_updated_at();
