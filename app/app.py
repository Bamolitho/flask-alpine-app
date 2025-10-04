from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return "Hello from Alpine + Docker + Flask!"

@app.route('/about')
def about():
    return "This is a lightweight container built on Alpine."

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8084)
