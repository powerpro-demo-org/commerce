CREATE TRIGGER order_set_updated_at BEFORE UPDATE ON commerce."order" FOR EACH ROW EXECUTE FUNCTION set_updated_at();
