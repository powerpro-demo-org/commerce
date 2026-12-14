CREATE TRIGGER payment_refund_guard BEFORE INSERT OR UPDATE ON commerce.payment_refund FOR EACH ROW EXECUTE FUNCTION commerce.payment_refund_guard();
