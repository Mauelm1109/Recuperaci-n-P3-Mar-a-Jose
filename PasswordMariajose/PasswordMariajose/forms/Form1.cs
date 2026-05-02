using System;
using System.Drawing;
using System.Windows.Forms;
using PasswordGenerator.Models; // Asegúrate que el namespace coincida con tu clase Password

namespace PasswordMariajose
{
    public partial class Form1 : Form
    {
        // Declaración de controles
        private TextBox txtLongitud;
        private Button btnGenerar;
        private Label lblResultado;
        private Label lblInstruccion;

        public Form1()
        {
            InitializeComponent();
            ConfigurarInterfazCustom();
        }

        private void ConfigurarInterfazCustom()
        {
            // Configuración de la Ventana
            this.Text = "Generador de Passwords";
            this.Size = new Size(400, 250);
            this.StartPosition = FormStartPosition.CenterScreen;

            // Label de instrucción
            lblInstruccion = new Label();
            lblInstruccion.Text = "Longitud de la contraseña:";
            lblInstruccion.Location = new Point(30, 30);
            lblInstruccion.AutoSize = true;

            // TextBox para la longitud
            txtLongitud = new TextBox();
            txtLongitud.Location = new Point(30, 55);
            txtLongitud.Size = new Size(100, 25);

            // Botón Generar
            btnGenerar = new Button();
            btnGenerar.Text = "Generar Contraseña";
            btnGenerar.Location = new Point(30, 95);
            btnGenerar.Size = new Size(150, 35);
            btnGenerar.Cursor = Cursors.Hand;
            // Asignar el evento Click
            btnGenerar.Click += new EventHandler(btnGenerar_Click);

            // Label para mostrar el resultado
            lblResultado = new Label();
            lblResultado.Text = "Resultado: ";
            lblResultado.Location = new Point(30, 150);
            lblResultado.AutoSize = true;
            lblResultado.Font = new Font("Segoe UI", 10, FontStyle.Bold);

            // Agregar los controles al formulario
            this.Controls.Add(lblInstruccion);
            this.Controls.Add(txtLongitud);
            this.Controls.Add(btnGenerar);
            this.Controls.Add(lblResultado);
        }

        private void btnGenerar_Click(object sender, EventArgs e)
        {
            Password objPassword;

            // Lógica de creación según los requerimientos
            if (int.TryParse(txtLongitud.Text, out int largo))
            {
                // Usa constructor con parámetro
                objPassword = new Password(largo);
            }
            else
            {
                // Si no se pasa longitud válida, usa el constructor por defecto (longitud 8)
                objPassword = new Password();
            }

            // Validar fortaleza y mostrar
            string fortaleza = objPassword.esFuerte() ? "✅ (Fuerte)" : "❌ (Débil)";
            lblResultado.Text = $"Contraseña: {objPassword.Contraseña}\nFortaleza: {fortaleza}";
        }
    }
}