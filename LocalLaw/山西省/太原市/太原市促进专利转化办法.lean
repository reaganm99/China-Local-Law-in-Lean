import Std

/- 《太原市促进专利转化办法》
太原市人民代表大会常务委员会 · 施行日 2007-11-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
-/

namespace LocalLaw.«山西省».«太原市».«太原市促进专利转化办法»

/- 原文
第十二条　市、县（市、区）人民政府科技行政部门的科学技术经费，每年应当有一定的比例用于专利转化。专利转化的财政经费，主要用于专利转化的引导资金、贷款贴息和风险投资等。
-/

/- 年度专利转化经费。用同一单位比较年度科技经费中划拨的专利转化经费与科技经费总额，划拨须为正且不得超过总额 -/
def annualPatentAllocation (total allocated : Nat) : Bool :=
  decide (0 < allocated ∧ allocated ≤ total)

theorem noPatentAllocationFails (total : Nat) :
    annualPatentAllocation total 0 = false := by
  simp [annualPatentAllocation]

example : annualPatentAllocation 100 10 = true := rfl
example : annualPatentAllocation 100 0 = false := rfl
example : annualPatentAllocation 100 101 = false := rfl

/- 原文
第二十二条　在专利转化活动中发生的专利纠纷，由当事人依法申请专利管理部门处理或者依法提起诉讼。
-/

/- 专利纠纷的处理途径。专利转化活动中发生的专利纠纷，可由当事人依法申请专利管理部门处理或依法提起诉讼 -/
def usesListedDisputeRoute
    (conversionPatentDispute lawfulAgencyRequest lawfulSuit : Bool) : Bool :=
  conversionPatentDispute && (lawfulAgencyRequest || lawfulSuit)

theorem lawfulSuitSuffices (lawfulAgencyRequest : Bool) :
    usesListedDisputeRoute true lawfulAgencyRequest true = true := by
  simp [usesListedDisputeRoute]

example : usesListedDisputeRoute true false true = true := rfl
example : usesListedDisputeRoute true true false = true := rfl
example : usesListedDisputeRoute true false false = false := rfl
example : usesListedDisputeRoute false true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市促进专利转化办法»
