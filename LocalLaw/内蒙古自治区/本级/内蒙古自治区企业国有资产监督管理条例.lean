import Std

/- 《内蒙古自治区企业国有资产监督管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2018-03-31，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区企业国有资产监督管理条例»

/- 原文
第二十四条　国有独资企业、国有独资公司由履行出资人职责的机构委派监事和职工代表共同组成监事会，职工代表所占比例不得低于三分之一。
监事会中的职工代表，由职工通过职工代表大会、职工大会或者其他形式民主选举产生。
-/

/- 第一款职工代表比例。以总人数为分母，职工代表人数乘三不得小于总人数。 -/
def workerShareSufficient (employees total : Nat) : Prop :=
  0 < total ∧ employees ≤ total ∧ total ≤ 3 * employees

theorem sixMemberBoardMinimum {employees : Nat}
    (h : workerShareSufficient employees 6) : 2 ≤ employees := by
  unfold workerShareSufficient at h
  omega

example : workerShareSufficient 2 6 := by unfold workerShareSufficient; decide
example : ¬ workerShareSufficient 1 6 := by unfold workerShareSufficient; decide

/- 原文
第四十五条　履行出资人职责的机构应当依法规范企业国有资产交易行为，开展监督检查，发现转让方、增资企业未执行或者违反相关规定，造成国有资产损失的，应当责令其停止交易活动。
-/

/- 监督检查发现国有资产损失后的责令停止。监督检查发现转让方或者增资企业未执行或违反相关规定，并造成国有资产损失时，应责令停止。 -/
def mustStopTransaction (inspectionFound transferor capitalIncreaseEnterprise
    nonimplementation violation causedLoss : Bool) : Bool :=
  inspectionFound && (transferor || capitalIncreaseEnterprise) &&
    (nonimplementation || violation) && causedLoss

theorem capitalIncreaseViolationRequiresStop (transferor nonimplementation : Bool) :
    mustStopTransaction true transferor true nonimplementation true true = true := by
  simp [mustStopTransaction]

example : mustStopTransaction true true false true false true = true := by decide
example : mustStopTransaction true true false true false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区企业国有资产监督管理条例»
