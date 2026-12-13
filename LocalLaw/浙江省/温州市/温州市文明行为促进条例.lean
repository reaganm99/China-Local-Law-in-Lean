import Std

/- 《温州市文明行为促进条例》
温州市人民代表大会常务委员会 · 索引公布日 2018-12-13，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
-/

namespace LocalLaw.«浙江省».«温州市».«温州市文明行为促进条例»

/- 原文
第十六条　市人民政府根据文明行为促进工作的实际，可以将其他违法行为列为重点治理的不文明行为，报市人民代表大会常务委员会备案后，适用本条例第二十六条的规定。
-/

/- 第十六条适用第二十六条的程序条件。市人民政府将其他违法行为列为重点治理的不文明行为并向市人大常委会备案后，方按本条衔接第二十六条 -/
def article26Referral (otherUnlawful listedByCityGovernment filedWithCityStandingCommittee : Bool) : Bool :=
  otherUnlawful && listedByCityGovernment && filedWithCityStandingCommittee

theorem keyGovernanceReferral (unlawful listed filed : Bool) :
    article26Referral unlawful listed filed = true ↔
      unlawful = true ∧ listed = true ∧ filed = true := by
  cases unlawful <;> cases listed <;> cases filed <;> decide

example : article26Referral true true true = true := by decide
example : article26Referral true true false = false := by decide
example : article26Referral false true true = false := by decide

/- 原文
第二十六条　违反本条例第三章规定的不文明行为，法律、法规已经有法律责任规定的，可以按照法律、法规的规定从重处罚。
-/

/- 第二十六条从重处罚的适用条件。第三章规定的不文明行为须已有法律或法规规定法律责任，才可以依其规定从重处罚 -/
def article26Aggravation (chapterThreeViolation liabilityInLaw liabilityInRegulation : Bool) : Bool :=
  chapterThreeViolation && (liabilityInLaw || liabilityInRegulation)

theorem aggravationEligibility (violation law regulation : Bool) :
    article26Aggravation violation law regulation = true ↔
      violation = true ∧ (law = true ∨ regulation = true) := by
  cases violation <;> cases law <;> cases regulation <;> decide

example : article26Aggravation true false true = true := by decide
example : article26Aggravation true false false = false := by decide
example : article26Aggravation false true true = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市文明行为促进条例»


/- 《温州市文明行为促进条例》
温州市人民代表大会常务委员会 · 索引公布日 2018-12-13，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
-/

namespace LocalLaw.«浙江省».«温州市».«温州市文明行为促进条例».Extra8

/- 原文
第八条　鼓励和支持公民无偿献血和捐献造血干细胞、遗体、人体器官（组织）。
-/

/- 公民捐献倡导。条文鼓励和支持公民无偿献血以及捐献造血干细胞、遗体、人体器官和组织。 -/
inductive DonationAct where
  | blood (unpaid : Bool)
  | hematopoieticStemCells | body | organ | humanTissue

def donationEncouragedAndSupported (citizen : Bool) (act : DonationAct) : Bool :=
  citizen && match act with
    | .blood unpaid => unpaid
    | .hematopoieticStemCells | .body | .organ | .humanTissue => true

theorem unpaidBloodDonationSupported :
    donationEncouragedAndSupported true (.blood true) = true := rfl

example : donationEncouragedAndSupported true .humanTissue = true := rfl
example : donationEncouragedAndSupported true (.blood false) = false := rfl

end LocalLaw.«浙江省».«温州市».«温州市文明行为促进条例».Extra8
