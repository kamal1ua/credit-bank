using System;
namespace CreditBank {
    public sealed class Loan {
        public decimal Principal { get; private set; }
        public decimal Repaid { get; private set; }
        public decimal Balance { get { return Principal - Repaid; } }
        public Loan(decimal principal) {
            if (principal <= 0) throw new ArgumentOutOfRangeException(nameof(principal));
            Principal = principal;
        }
        public void Repay(decimal amount) {
            if (amount <= 0 || amount > Balance) throw new ArgumentOutOfRangeException(nameof(amount));
            Repaid += amount;
        }
    }
}
