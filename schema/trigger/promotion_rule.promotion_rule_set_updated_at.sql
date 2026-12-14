CREATE TRIGGER promotion_rule_set_updated_at BEFORE UPDATE ON commerce.promotion_rule FOR EACH ROW EXECUTE FUNCTION set_updated_at();
