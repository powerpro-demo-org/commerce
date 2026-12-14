CREATE TRIGGER promotion_application_method_set_updated_at BEFORE UPDATE ON commerce.promotion_application_method FOR EACH ROW EXECUTE FUNCTION set_updated_at();
