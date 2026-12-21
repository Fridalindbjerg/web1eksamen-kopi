class HTTPError extends Error {
    constructor(statusCode, message, suggestion) {
        super(message);
        this.statusCode = statusCode;
        this.message = message;
        this.suggestion = suggestion;

    }
}

export default HTTPError;