from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/')
def home(): 
    return jsonify({
        "status": "online",
        "mensaje": "API con Flask corriendo en el puerto 5000 dentro de Docker"
    })

@app.route('/saludo/<nombre>')
def saludo(nombre):
    return jsonify({"mensaje": f"Hola, {nombre}"})

if __name__ == '__main__':
    # 0.0.0.0 permite conexiones externas al contenedor
    app.run(host='0.0.0.0', port=5000, debug=False)