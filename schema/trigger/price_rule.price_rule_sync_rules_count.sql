CREATE TRIGGER price_rule_sync_rules_count AFTER INSERT OR DELETE OR UPDATE ON commerce.price_rule FOR EACH ROW EXECUTE FUNCTION commerce.sync_price_rules_count();
