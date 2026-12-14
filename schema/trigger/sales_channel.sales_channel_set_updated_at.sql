CREATE TRIGGER sales_channel_set_updated_at BEFORE UPDATE ON commerce.sales_channel FOR EACH ROW EXECUTE FUNCTION set_updated_at();
