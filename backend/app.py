from flask import Flask, request, jsonify
import joblib
import pandas as pd

# Load model + feature columns
model, feature_columns = joblib.load("taxi_wait_time_model.pkl")

app = Flask(__name__)

@app.route("/predict", methods=["POST"])
def predict():
    data = request.json  # receive JSON from Flutter
    input_df = pd.DataFrame([data])
    input_df = pd.get_dummies(input_df)

    # Ensure all training columns exist
    for col in feature_columns:
        if col not in input_df.columns:
            input_df[col] = 0
    input_df = input_df[feature_columns]

    # Predict
    prediction = model.predict(input_df)[0]
    return jsonify({"predicted_wait_time": round(float(prediction), 2)})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
