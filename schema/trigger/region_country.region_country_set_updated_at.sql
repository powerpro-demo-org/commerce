CREATE TRIGGER region_country_set_updated_at BEFORE UPDATE ON commerce.region_country FOR EACH ROW EXECUTE FUNCTION set_updated_at();
