using System;
using System.Linq;
using System.Text;

namespace PasswordGenerator.Models
{
    public class Password
    {
        // Atributos
        private int longitud;
        private string contraseña;

        // Constructor por defecto
        public Password()
        {
            this.longitud = 8;
            generarPassword();
        }

        // Constructor con longitud específica
        public Password(int longitud)
        {
            this.longitud = longitud;
            generarPassword();
        }

        // Métodos Get y Set
        public string Contraseña => contraseña;
        public int Longitud
        {
            get => longitud;
            set => longitud = value;
        }

        // Generar contraseña aleatoria
        public void generarPassword()
        {
            const string caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
            StringBuilder res = new StringBuilder();
            Random rnd = new Random();

            for (int i = 0; i < longitud; i++)
            {
                int indice = rnd.Next(caracteres.Length);
                res.Append(caracteres[indice]);
            }
            contraseña = res.ToString();
        }

        // Validar si es fuerte
        public bool esFuerte()
        {
            int mayusculas = contraseña.Count(c => char.IsUpper(c));
            int minusculas = contraseña.Count(c => char.IsLower(c));
            int numeros = contraseña.Count(c => char.IsDigit(c));

            return mayusculas > 2 && minusculas > 1 && numeros > 5;
        }
    }
}