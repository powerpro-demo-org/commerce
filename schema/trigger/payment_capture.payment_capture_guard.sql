CREATE TRIGGER payment_capture_guard BEFORE INSERT OR UPDATE ON commerce.payment_capture FOR EACH ROW EXECUTE FUNCTION commerce.payment_capture_guard();
