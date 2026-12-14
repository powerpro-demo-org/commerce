CREATE TRIGGER inventory_level_set_updated_at BEFORE UPDATE ON commerce.inventory_level FOR EACH ROW EXECUTE FUNCTION set_updated_at();
