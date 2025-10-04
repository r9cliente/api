import os
import sys
# DON'T CHANGE THIS !!!
sys.path.insert(0, os.path.dirname(os.path.dirname(__file__)))

from flask import Flask, send_from_directory, jsonify
from flask_cors import CORS
from src.models.saas_models import db, Admin, Business, BusinessType
from src.routes.auth import auth_bp
from src.routes.business import business_bp
from src.routes.user import user_bp

app = Flask(__name__, static_folder=os.path.join(os.path.dirname(__file__), 'static'))
app.config['SECRET_KEY'] = 'whatsapp-saas-secret-key-2024'
app.config['SESSION_COOKIE_SAMESITE'] = 'None'
app.config['SESSION_COOKIE_SECURE'] = False  # Para desenvolvimento local
app.config['SESSION_COOKIE_HTTPONLY'] = True

# Configurar CORS para permitir requisições do frontend
CORS(app, 
     supports_credentials=True,
     origins=['http://localhost:5173', 'http://127.0.0.1:5173', 'http://localhost:5174', 'http://127.0.0.1:5174'],
     allow_headers=['Content-Type', 'Authorization'],
     methods=['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'])

# Registrar blueprints
app.register_blueprint(auth_bp, url_prefix='/api/auth')
app.register_blueprint(business_bp, url_prefix='/api')
app.register_blueprint(user_bp, url_prefix='/api')

# Importar e registrar rotas de templates
from src.routes.templates import templates_bp
app.register_blueprint(templates_bp, url_prefix='/api')

# Configuração do banco de dados
app.config['SQLALCHEMY_DATABASE_URI'] = f"sqlite:///{os.path.join(os.path.dirname(__file__), 'database', 'app.db')}"
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
db.init_app(app)

# Criar tabelas e dados iniciais
with app.app_context():
    db.create_all()
    
    # Criar administrador padrão se não existir
    if not Admin.query.filter_by(email='admin@whatsappsaas.com').first():
        admin = Admin(
            name='Administrador',
            email='admin@whatsappsaas.com',
            is_super_admin=True
        )
        admin.set_password('123456')
        db.session.add(admin)
        
        # Criar negócios de exemplo
        businesses_data = [
            {
                'name': 'Restaurante Sabor & Arte',
                'business_type': BusinessType.RESTAURANT,
                'phone_number': '+5511999999001'
            },
            {
                'name': 'Papelaria Central',
                'business_type': BusinessType.STATIONERY,
                'phone_number': '+5511999999002'
            },
            {
                'name': 'Bar do João',
                'business_type': BusinessType.BAR,
                'phone_number': '+5511999999003'
            },
            {
                'name': 'Eventos Premium',
                'business_type': BusinessType.EVENTS,
                'phone_number': '+5511999999004'
            },
            {
                'name': 'Imóveis Prime',
                'business_type': BusinessType.REAL_ESTATE,
                'phone_number': '+5511999999005'
            }
        ]
        
        for business_data in businesses_data:
            business = Business(
                name=business_data['name'],
                business_type=business_data['business_type'],
                phone_number=business_data['phone_number'],
                admin_id=1  # ID do admin criado acima
            )
            db.session.add(business)
        
        db.session.commit()
        print("Dados iniciais criados com sucesso!")

@app.route('/api/health', methods=['GET'])
def health_check():
    """Endpoint para verificar se a API está funcionando"""
    return jsonify({
        'status': 'ok',
        'message': 'WhatsApp SaaS API está funcionando',
        'version': '1.0.0'
    }), 200

@app.route('/', defaults={'path': ''})
@app.route('/<path:path>')
def serve(path):
    static_folder_path = app.static_folder
    if static_folder_path is None:
        return "Static folder not configured", 404

    if path != "" and os.path.exists(os.path.join(static_folder_path, path)):
        return send_from_directory(static_folder_path, path)
    else:
        index_path = os.path.join(static_folder_path, 'index.html')
        if os.path.exists(index_path):
            return send_from_directory(static_folder_path, 'index.html')
        else:
            return jsonify({
                'message': 'WhatsApp SaaS API',
                'endpoints': {
                    'health': '/api/health',
                    'auth': '/api/auth/*',
                    'businesses': '/api/businesses',
                    'dashboard': '/api/dashboard/stats'
                }
            }), 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
