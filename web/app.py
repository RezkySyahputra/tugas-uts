from flask import Flask, render_template, request, redirect
import requests, os

app = Flask(__name__)
API_URL = os.getenv("API_URL", "http://api:8080")

@app.route('/')
def index():
    try:
        res = requests.get(f"{API_URL}/barang", timeout=5)
        barang_list = res.json().get("data", [])
    except:
        barang_list = []
    return render_template('index.html', barang=barang_list)

@app.route('/tambah', methods=['POST'])
def tambah():
    nama = request.form.get('nama')
    harga = request.form.get('harga')
    requests.post(f"{API_URL}/barang", json={"nama": nama, "harga": int(harga)}, timeout=5)
    return redirect('/')

@app.route('/hapus/<int:id>')
def hapus(id):
    requests.delete(f"{API_URL}/barang/{id}", timeout=5)
    return redirect('/')

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
