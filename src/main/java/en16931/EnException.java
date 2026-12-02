package en16931;

public final class EnException extends RuntimeException {
    private static final long serialVersionUID = 1L;
    public final String code;

    public EnException(String code, String message) {
        super(code + ": " + message);
        this.code = code;
    }
}