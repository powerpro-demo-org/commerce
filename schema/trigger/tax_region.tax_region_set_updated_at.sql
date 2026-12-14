CREATE TRIGGER tax_region_set_updated_at BEFORE UPDATE ON commerce.tax_region FOR EACH ROW EXECUTE FUNCTION set_updated_at();
