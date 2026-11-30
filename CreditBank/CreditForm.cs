using System.Drawing;
using System.Windows.Forms;
namespace CreditBank {
    public class CreditForm : Form {
        public CreditForm() {
            Text = "Карточка кредита";
            ClientSize = new Size(460, 260);
            StartPosition = FormStartPosition.CenterParent;
            Controls.Add(new Label { Text = "ООО Альфа — демонстрационный клиент", AutoSize = true, Location = new Point(20, 20) });
            Controls.Add(new Label { Text = "Сумма кредита: 100 000 руб.", AutoSize = true, Location = new Point(20, 55) });
            var close = new Button { Text = "Назад", Location = new Point(20, 210), Size = new Size(100, 32) };
            close.Click += (s, e) => Close(); Controls.Add(close);
        }
    }
}
