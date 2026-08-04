import 'package:flutter/material.dart';
import 'login_password_screen.dart'; // Importa a próxima tela
import 'create_account_screen.dart'; // Importa a tela de criação de conta

class LoginEmailScreen extends StatelessWidget {
  const LoginEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // A Scaffold é a estrutura básica de uma tela no Flutter.
      // Ela fornece a barra de aplicativos, o corpo da tela, etc.
      appBar: AppBar(
        // AppBar é a barra superior da tela.
        title: const Text('Login'), // Título da barra de aplicativos.
        backgroundColor: Colors.transparent, // Fundo transparente para a AppBar.
        elevation: 0, // Remove a sombra da AppBar.
        foregroundColor: Colors.black, // Cor do texto e ícones na AppBar.
      ),
      body: Padding(
        // Padding adiciona um espaçamento interno ao conteúdo.
        padding: const EdgeInsets.all(24.0),
        child: Column(
          // Column organiza os widgets verticalmente.
          crossAxisAlignment: CrossAxisAlignment.start, // Alinha os filhos à esquerda.
          children: [
            const Text(
              'Sign in',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40), // Espaçamento vertical.
            const TextField(
              // TextField é um campo de entrada de texto.
              decoration: InputDecoration(
                labelText: 'Email Address', // Rótulo do campo.
                border: OutlineInputBorder( // Borda do campo.
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  borderSide: BorderSide.none, // Remove a borda padrão.
                ),
                filled: true, // Preenche o fundo do campo.
                fillColor: Color(0xFFF0F0F0), // Cor de preenchimento.
              ),
              keyboardType: TextInputType.emailAddress, // Tipo de teclado para e-mail.
            ),
            const SizedBox(height: 20), // Espaçamento vertical.
            SizedBox(
              // SizedBox para definir a largura do botão.
              width: double.infinity, // Ocupa a largura máxima disponível.
              child: ElevatedButton(
                // ElevatedButton é um botão elevado.
                onPressed: () {
                  // Ação ao pressionar o botão. Por enquanto, vazio.
                  // Em uma aplicação real, aqui você navegaria para a próxima tela ou faria a autenticação.
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginPasswordScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8A2BE2), // Cor de fundo do botão (roxo).
                  padding: const EdgeInsets.symmetric(vertical: 15), // Preenchimento interno.
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10), // Borda arredondada.
                  ),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(fontSize: 18, color: Colors.white), // Texto do botão.
                ),
              ),
            ),
            const SizedBox(height: 20), // Espaçamento vertical.
            Row(
              // Row organiza os widgets horizontalmente.
              mainAxisAlignment: MainAxisAlignment.center, // Centraliza os filhos.
              children: [
                const Text('Dont have an Account ? '),
                TextButton(
                  // TextButton é um botão de texto simples.
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateAccountScreen()));
                  },
                  child: const Text(
                    'Create One',
                    style: TextStyle(color: Color(0xFF8A2BE2)), // Cor do texto (roxo).
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40), // Espaçamento vertical.
            // Botões de login social
            _buildSocialButton(
              icon: 'assets/apple_logo.png', // Ícone da Apple (você precisaria adicionar este asset ao seu projeto).
              text: 'Continue With Apple',
              onPressed: () {},
            ),
            const SizedBox(height: 15),
            _buildSocialButton(
              icon: 'assets/google_logo.png', // Ícone do Google.
              text: 'Continue With Google',
              onPressed: () {},
            ),
            const SizedBox(height: 15),
            _buildSocialButton(
              icon: 'assets/facebook_logo.png', // Ícone do Facebook.
              text: 'Continue With Facebook',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para construir os botões de login social.
  Widget _buildSocialButton({required String icon, required String text, required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: const BorderSide(color: Color(0xFFE0E0E0)), // Borda cinza clara.
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Para usar imagens de assets, você precisa:
            // 1. Criar uma pasta 'assets' na raiz do seu projeto Flutter.
            // 2. Adicionar as imagens (ex: apple_logo.png, google_logo.png, facebook_logo.png) a essa pasta.
            // 3. Declarar a pasta 'assets/' no seu arquivo pubspec.yaml sob a seção 'flutter: assets:'.
            // Exemplo no pubspec.yaml:
            // flutter:
            //   assets:
            //     - assets/
            Image.asset(icon, height: 24), // Exibe o ícone.
            const SizedBox(width: 10), // Espaçamento entre o ícone e o texto.
            Text(
              text,
              style: const TextStyle(fontSize: 16, color: Colors.black), // Texto do botão social.
            ),
          ],
        ),
      ),
    );
  }
}