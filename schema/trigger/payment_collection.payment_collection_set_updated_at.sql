CREATE TRIGGER payment_collection_set_updated_at BEFORE UPDATE ON commerce.payment_collection FOR EACH ROW EXECUTE FUNCTION set_updated_at();
