CREATE TRIGGER tax_rate_set_updated_at BEFORE UPDATE ON commerce.tax_rate FOR EACH ROW EXECUTE FUNCTION set_updated_at();
