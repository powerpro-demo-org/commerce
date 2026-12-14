CREATE TRIGGER customer_address_guard BEFORE INSERT OR UPDATE ON commerce.customer_address FOR EACH ROW EXECUTE FUNCTION commerce.customer_address_guard();
