CREATE TRIGGER stock_location_set_updated_at BEFORE UPDATE ON commerce.stock_location FOR EACH ROW EXECUTE FUNCTION set_updated_at();
