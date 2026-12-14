CREATE TRIGGER site_set_updated_at BEFORE UPDATE ON commerce.site FOR EACH ROW EXECUTE FUNCTION set_updated_at();
