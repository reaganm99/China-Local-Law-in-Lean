import Std

/- 《珠海市房地产登记条例》
珠海市人民代表大会常务委员会 · 索引公布日 2010-12-01，施行日 2011-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市房地产登记条例»

/- 原文
第四条　登记机构依法审查房地产登记申请，确认房地产权利，代表政府颁发房地产权属证书。房地产权属证书是权利人依法享有和行使房地产权利的凭证。
依法登记的房地产权利受法律保护。
-/

/- 审查与发证。登记机构审查申请、确认权利，并代表政府颁发权属证书。 -/
def registrationFunctions (reviewed confirmed certificateIssued : Bool) : Bool :=
  reviewed && confirmed && certificateIssued

theorem missingCertificateLeavesDutyIncomplete :
    registrationFunctions true true false = false := rfl

example : registrationFunctions true true true = true := rfl
example : registrationFunctions false true true = false := rfl

/- 原文
第五条　土地上已有房屋的，该房屋与土地同时登记。
-/

/- 房地同时登记。土地上已有房屋的，房屋与土地须同时登记。 -/
def coordinatedRegistration (hasHouse : Bool) (houseBatch landBatch : Nat) : Bool :=
  !hasHouse || decide (houseBatch = landBatch)

theorem differentBatchesFail {houseBatch landBatch : Nat} (h : houseBatch ≠ landBatch) :
    coordinatedRegistration true houseBatch landBatch = false := by
  simp [coordinatedRegistration, h]

example : coordinatedRegistration true 5 5 = true := rfl
example : coordinatedRegistration true 5 6 = false := by decide

/- 原文
第九条　因下列情形之一进行房地产登记的，当事人应当共同申请：
（一）买卖；
（二）分割；
（三）合并；
（四）交换；
（五）赠与；
（六）抵押；
（七）法律、法规规定的其他情形。
-/

/- 共同申请事由。买卖、分割、合并、交换、赠与、抵押或法定其他情形触发共同申请要求。 -/
inductive RegistrationBasis
  | sale | split | merger | exchange | gift | mortgage | otherRequiredByLaw | other

def requiresJointApplication : RegistrationBasis → Bool
  | .other => false
  | _ => true

theorem mortgageRequiresJointApplication : requiresJointApplication .mortgage = true := rfl

example : requiresJointApplication .sale = true := rfl
example : requiresJointApplication .other = false := rfl

end LocalLaw.«广东省».«珠海市».«珠海市房地产登记条例»
