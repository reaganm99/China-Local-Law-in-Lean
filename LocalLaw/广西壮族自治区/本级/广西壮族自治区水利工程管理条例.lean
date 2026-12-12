import Std

/- 《广西壮族自治区水利工程管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区水利工程管理条例»

/- 原文
第九条　水利工程管理设施应当与主体工程同时建设；未按照批复建设的，不得组织工程竣工验收。
-/

/- 水利工程管理设施的建设和竣工验收。管理设施须与主体工程同时建设。未按批复建设时，不得组织竣工验收。 -/
def facilityConstructionComplies (builtConcurrently : Bool) : Bool :=
  builtConcurrently

def completionInspectionBarred (builtAsApproved : Bool) : Bool :=
  !builtAsApproved

theorem concurrentConstructionDoesNotCureDeviation :
    facilityConstructionComplies true = true ∧ completionInspectionBarred false = true :=
  ⟨rfl, rfl⟩

example : completionInspectionBarred true = false := rfl
example : facilityConstructionComplies false = false := rfl

/- 原文
第十条　水利工程建设项目应当按照国家和自治区有关水利工程验收的规定进行验收。未经验收或者验收不合格的，不得交付使用。
-/

/- 水利工程建设项目交付使用。项目未经验收或者验收不合格时，不得交付使用。 -/
inductive AcceptanceStatus where
  | pending
  | failed
  | passed

def deliveryBarred : AcceptanceStatus → Bool
  | .pending | .failed => true
  | .passed => false

theorem pendingAndFailedAcceptanceBarDelivery :
    deliveryBarred .pending = true ∧ deliveryBarred .failed = true :=
  ⟨rfl, rfl⟩

example : deliveryBarred .pending = true := rfl
example : deliveryBarred .passed = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区水利工程管理条例»
