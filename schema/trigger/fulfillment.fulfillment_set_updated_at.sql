CREATE TRIGGER fulfillment_set_updated_at BEFORE UPDATE ON commerce.fulfillment FOR EACH ROW EXECUTE FUNCTION set_updated_at();
