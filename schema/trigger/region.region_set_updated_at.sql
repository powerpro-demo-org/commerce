CREATE TRIGGER region_set_updated_at BEFORE UPDATE ON commerce.region FOR EACH ROW EXECUTE FUNCTION set_updated_at();
