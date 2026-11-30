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
            var loan = new Loan(100000m);
            var balance = new Label { Text = "Остаток: 100 000 руб.", AutoSize = true, Location = new Point(20, 90) };
            var amount = new NumericUpDown { Minimum = 1, Maximum = 100000, DecimalPlaces = 2, Value = 10000, Location = new Point(20, 125), Width = 120 };
            var pay = new Button { Text = "Погасить", Location = new Point(155, 122), Size = new Size(110, 30) };
            pay.Click += (s, e) => {
                if (amount.Value > loan.Balance) { MessageBox.Show("Сумма больше остатка."); return; }
                loan.Repay(amount.Value);
                balance.Text = "Остаток: " + loan.Balance.ToString("N2") + " руб.";
                if (loan.Balance == 0) { pay.Enabled = false; amount.Enabled = false; }
            };
            Controls.Add(balance); Controls.Add(amount); Controls.Add(pay);
            var close = new Button { Text = "Назад", Location = new Point(20, 210), Size = new Size(100, 32) };
            close.Click += (s, e) => Close(); Controls.Add(close);
        }
    }
}
