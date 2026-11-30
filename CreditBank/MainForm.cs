using System;
using System.Drawing;
using System.Windows.Forms;
namespace CreditBank {
    public class MainForm : Form {
        public MainForm() {
            Text = "Кредитный отдел — операции и погашение";
            ClientSize = new Size(450, 210);
            StartPosition = FormStartPosition.CenterScreen;
            var label = new Label { Text = "Учёт кредитов юридических лиц", AutoSize = true, Location = new Point(24, 24), Font = new Font("Segoe UI", 13) };
            var open = new Button { Text = "Карточка кредита", Location = new Point(24, 75), Size = new Size(240, 36) };
            open.Click += (s, e) => { using (var form = new CreditForm()) form.ShowDialog(this); };
            var exit = new Button { Text = "Выход", Location = new Point(24, 125), Size = new Size(240, 36) };
            exit.Click += (s, e) => Close();
            Controls.Add(label); Controls.Add(open); Controls.Add(exit);
        }
    }
}
