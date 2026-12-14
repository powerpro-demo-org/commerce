CREATE TRIGGER payment_void_guard BEFORE INSERT OR UPDATE ON commerce.payment_void FOR EACH ROW EXECUTE FUNCTION commerce.payment_void_guard();
