import Std

/- 《昆明市残疾人保障条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127da52e2193a
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市残疾人保障条例»

/- 原文
第四条　村（居）民委员会从事残疾人工作的专（兼）职工作人员的待遇不低于村（居）民委员会其他专(兼)职工作人员的待遇。
-/

/- 村居民委员会工作人员待遇。残疾人工作专兼职人员待遇不低于其他专兼职人员待遇。 -/
def meetsTreatmentFloor (disabilityWorkerTreatment otherWorkerTreatment : Nat) : Prop :=
  otherWorkerTreatment ≤ disabilityWorkerTreatment
theorem equalTreatmentMeetsFloor (amount : Nat) : meetsTreatmentFloor amount amount := Nat.le_refl amount
example : meetsTreatmentFloor 120 100 := by unfold meetsTreatmentFloor; decide
example : ¬ meetsTreatmentFloor 99 100 := by unfold meetsTreatmentFloor; decide

/- 原文
第十六条　残疾人参加城乡居民基本养老保险，市、县（市、区）人民政府按照最低参保缴费档次对个人缴费部分给予全额补助。
残疾人参加城乡居民基本医疗保险，市、县（市、区）人民政府对个人参保缴费部分给予全额补助。
-/

/- 居民养老及医疗保险个人缴费补助。市和县级政府全额补助，养老保险按最低缴费档次，医疗保险按个人参保缴费额。 -/
inductive ResidentInsurance where
  | pension | medical
def requiredSubsidy (insurance : ResidentInsurance) (minTier personalContribution : Nat) : Nat :=
  match insurance with
  | .pension => minTier
  | .medical => personalContribution
theorem positivePensionFloorRequiresSubsidy (tier contribution : Nat) (positive : 0 < tier) :
    0 < requiredSubsidy .pension tier contribution := positive
example : requiredSubsidy .pension 100 200 = 100 := rfl
example : requiredSubsidy .medical 100 200 ≠ 100 := by unfold requiredSubsidy; decide

/- 原文
第二十三条　本条例自2016年1月1日之日起施行。
-/

/- 施行日。自2016年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCommencement (date : Nat) : Bool := decide (20160101 ≤ date)
theorem commencementIncludesFirstDay : onOrAfterCommencement 20160101 = true := rfl
example : onOrAfterCommencement 20151231 = false := rfl
example : onOrAfterCommencement 20160102 = true := rfl

end LocalLaw.«云南省».«昆明市».«昆明市残疾人保障条例»
