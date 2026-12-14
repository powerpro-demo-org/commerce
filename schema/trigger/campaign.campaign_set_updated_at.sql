CREATE TRIGGER campaign_set_updated_at BEFORE UPDATE ON commerce.campaign FOR EACH ROW EXECUTE FUNCTION set_updated_at();
