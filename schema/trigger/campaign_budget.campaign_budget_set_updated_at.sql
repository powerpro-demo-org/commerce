CREATE TRIGGER campaign_budget_set_updated_at BEFORE UPDATE ON commerce.campaign_budget FOR EACH ROW EXECUTE FUNCTION set_updated_at();
