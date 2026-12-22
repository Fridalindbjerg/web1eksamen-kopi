// custom error beskeder:

export default (err, req, res, next) => {
  console.log(err.message);
  console.log(err.name, err.statusCode);

  let statusCode = err.statusCode || 500;
  let error = err.error || "internal server error";
  let message = err.message || "something went wrong";

  if (err.name === "ZodError") {
    statusCode = 400;
    error = "bad request";
    message = err.issues[0].message;
  }

  if (err.statusCode == 404) {
    error = "not found";
  } else if (err.statusCode == 400) {
    error = "bad request";
  } else if (err.statusCode == 409) {
    error = "conflict";
  }

  res.status(statusCode).json({
    error: error,
    statusCode: statusCode,
    message: message,
    suggestion: err.suggestion,
  });
};
