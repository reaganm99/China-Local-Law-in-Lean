import Std

/- 《南京市住房公积金管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2006-09-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
-/

namespace LocalLaw.«江苏省».«南京市».«南京市住房公积金管理条例»

/- 原文
第二十一条　享受城乡居民最低生活保障且生活特别困难的借款人，在申请住房公积金贷款购买经济适用房时，可以向管理中心申请住房公积金贷款利息补贴。具体办法由管委会另行制定。
-/

/- 经济适用房公积金贷款利息补贴。借款人享受城乡居民最低生活保障且生活特别困难，在申请住房公积金贷款购买经济适用房时，可以向管理中心申请利息补贴。 -/
def mayApplyInterestSubsidy (minimumIncomeSupport severeHardship appliesForFundLoan buysAffordableHousing : Bool) : Bool :=
  minimumIncomeSupport && severeHardship && appliesForFundLoan && buysAffordableHousing

theorem hardship_required_for_interest_subsidy (severeHardship : Bool) :
    mayApplyInterestSubsidy true severeHardship true true = severeHardship := by
  cases severeHardship <;> rfl

example : mayApplyInterestSubsidy true true true true = true := rfl
example : mayApplyInterestSubsidy true true true false = false := rfl

/- 原文
第二十五条　住房公积金贷款资金应当划入售房单位（售房人）或者建房、修房承担方在银行开设的账户内，不得直接划入借款人账户或者支付现金给借款人。
-/

/- 贷款资金划转对象。贷款资金应划入售房方或建房、修房承担方开设的银行账户。 -/
inductive LoanPaymentTarget where
  | sellerBankAccount
  | contractorBankAccount
  | borrowerBankAccount
  | borrowerCash

def conformsToLoanPaymentRule : LoanPaymentTarget → Bool
  | .sellerBankAccount | .contractorBankAccount => true
  | .borrowerBankAccount | .borrowerCash => false

theorem loan_payment_excludes_direct_borrower_payments (target : LoanPaymentTarget) :
    conformsToLoanPaymentRule target = true ↔
      target = .sellerBankAccount ∨ target = .contractorBankAccount := by
  cases target <;> simp [conformsToLoanPaymentRule]

example : conformsToLoanPaymentRule .contractorBankAccount = true := rfl
example : conformsToLoanPaymentRule .borrowerCash = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市住房公积金管理条例»
