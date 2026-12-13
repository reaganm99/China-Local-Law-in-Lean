import Std

/- 《太原市住房公积金管理条例》
太原市人民代表大会常务委员会 · 施行日 2007-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
-/

namespace LocalLaw.«山西省».«太原市».«太原市住房公积金管理条例»

/- 原文
第二十八条　市住房公积金管理中心在保证住房公积金提取和贷款的前提下，经市财政部门审核，太原住房公积金管理委员会批准，可以将住房公积金用于购买国债。
-/

/- 国债购买。保障提取和贷款，并经市财政部门审核及管理委员会批准，方可将公积金用于购买国债。 -/
def mayPurchaseBonds (withdrawalsGuaranteed loansGuaranteed financeReviewed committeeApproved : Bool) : Bool :=
  withdrawalsGuaranteed && loansGuaranteed && financeReviewed && committeeApproved

theorem bondPurchaseBlockedWithoutCommittee (withdrawalsGuaranteed loansGuaranteed financeReviewed : Bool) :
    mayPurchaseBonds withdrawalsGuaranteed loansGuaranteed financeReviewed false = false := by
  simp [mayPurchaseBonds]

example : mayPurchaseBonds true true true true = true := by decide
example : mayPurchaseBonds true false true true = false := by decide

/- 原文
第三十七条　违反本条例规定，由市住房公积金管理中心给予下列处罚：
（一）单位不办理住房公积金缴存登记的，责令限期办理；逾期不办理的，处以一万元以上五万元以下的罚款。
（二）单位未为职工个人办理住房公积金账户的设立、转移或者封存、启封手续的，责令限期补办；逾期不补办的，处以一万元以上五万元以下的罚款。
-/

/- 第一项。单位未办理缴存登记，且被责令限期办理后逾期仍未办理时，罚款区间为一万元至五万元，含两端。 -/
def registrationFineApplies (registered ordered deadlinePassed : Bool) : Bool :=
  !registered && ordered && deadlinePassed

def validRegistrationFine (registered ordered deadlinePassed : Bool) (yuan : Nat) : Prop :=
  registrationFineApplies registered ordered deadlinePassed = true ∧
    10000 ≤ yuan ∧ yuan ≤ 50000

theorem registrationFineRequiresAllConditions {registered ordered deadlinePassed : Bool} {yuan : Nat}
    (h : validRegistrationFine registered ordered deadlinePassed yuan) :
    registered = false ∧ ordered = true ∧ deadlinePassed = true := by
  simpa [validRegistrationFine, registrationFineApplies, and_assoc] using h.1

example : validRegistrationFine false true true 10000 := by unfold validRegistrationFine registrationFineApplies; decide
example : ¬ validRegistrationFine false true true 50001 := by unfold validRegistrationFine registrationFineApplies; decide
example : ¬ validRegistrationFine false true false 10000 := by unfold validRegistrationFine registrationFineApplies; decide

end LocalLaw.«山西省».«太原市».«太原市住房公积金管理条例»
