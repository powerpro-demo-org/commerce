CREATE TRIGGER customer_address_promote AFTER DELETE ON commerce.customer_address FOR EACH ROW EXECUTE FUNCTION commerce.customer_address_promote();
