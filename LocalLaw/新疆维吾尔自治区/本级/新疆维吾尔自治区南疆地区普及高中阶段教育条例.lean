import Std

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2016-11-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区南疆地区普及高中阶段教育条例»

/- 原文
第十一条　县级以上人民政府应当将普及高中阶段教育纳入本行政区域国民经济和社会发展规划、教育事业发展规划，并将普及高中阶段教育经费纳入本级财政预算，保障教育经费投入。
地方教育附加收入用于职业教育的比例不低于30%。
-/

/- 地方教育附加收入的职业教育用途比例。以同一单位记录地方教育附加总收入及其中用于职业教育的金额，总收入为正时以交叉乘法表达30%下限。 -/
def VocationalAllocationMet (total vocational : Nat) : Prop :=
  30 * total ≤ 100 * vocational

theorem vocationalAllocationBoundary (total vocational : Nat)
    (atFloor : 100 * vocational = 30 * total) :
    VocationalAllocationMet total vocational := by
  unfold VocationalAllocationMet
  exact Nat.le_of_eq atFloor.symm

example : VocationalAllocationMet 100 30 := by unfold VocationalAllocationMet; decide
example : ¬ VocationalAllocationMet 100 29 := by unfold VocationalAllocationMet; decide

/- 原文
第十四条　县级以上人民政府应当将高中阶段学校建设纳入城乡建设规划。新建居民区需要设置高中阶段学校的，应当与居民区的建设同步进行。
按照教育事业发展规划，设置寄宿制学校，保障居住分散的适龄学生入学接受高中阶段教育。
-/

/- 高中阶段学校建设纳入城乡建设规划及新建居民区配套建设。将规划纳入作为一般条件，新建居民区需要设置高中阶段学校时同时核对是否同步建设。 -/
def SchoolPlanningMet (inUrbanRuralPlan newResidentialArea needsSchool synchronized : Bool) :
    Bool :=
  inUrbanRuralPlan && (!(newResidentialArea && needsSchool) || synchronized)

theorem requiredSchoolWithoutSynchronization (inUrbanRuralPlan : Bool) :
    SchoolPlanningMet inUrbanRuralPlan true true false = false := by
  cases inUrbanRuralPlan <;> rfl

example : SchoolPlanningMet true true true true = true := rfl
example : SchoolPlanningMet true true false false = true := rfl
example : SchoolPlanningMet true true true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区南疆地区普及高中阶段教育条例»
