import Std

/- 《邯郸市水土保持管理条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市水土保持管理条例»

/- 原文
第四条　市和有水土流失的县（市）、区、乡（镇）人民政府要将水土保持工作列为重要职责，实行政府领导任期内的水土保持目标考核制，并将水土保持规划所确定的任务纳入本地国民经济和社会发展计划，安排水土保持专项资金。随着财政收入的增长，专项资金应逐步增加。
市和有水土流失防治任务的县（市）、区，其小型农田水利水土保持补助费必须安排百分之二十以上用于水土保持。农业发展基金、以工代赈资金等也应结合水土流失的防治安排和使用。
-/

/- 小型农田水利水土保持补助费。对市及有水土流失防治任务的县（市）、区，水土保持用途安排额不得低于该补助费的百分之二十 -/
def meetsConservationFundingFloor (subsidy allocation : Nat) : Prop :=
  subsidy ≤ 5 * allocation

theorem oneFifthMeetsFundingFloor (allocation : Nat) :
    meetsConservationFundingFloor (5 * allocation) allocation :=
  Nat.le_refl _

example : meetsConservationFundingFloor 101 21 := by unfold meetsConservationFundingFloor; decide
example : ¬ meetsConservationFundingFloor 101 20 := by unfold meetsConservationFundingFloor; decide

/- 原文
第二十一条　因水土流失防治问题发生纠纷，应由当事人协商解决；协商不成的，由辖区或者上一级水行政主管部门负责调解；仍不能解决的，由同级或者上一级人民政府处理。
-/

/- 水土流失防治纠纷处理。协商成功则止于协商，协商不成进入水行政主管部门调解，调解仍不能解决则由人民政府处理 -/
inductive DisputeStage where
  | negotiation
  | waterDepartmentMediation
  | governmentHandling
  deriving DecidableEq

def disputeStage (negotiationResolved mediationResolved : Bool) : DisputeStage :=
  if negotiationResolved then .negotiation
  else if mediationResolved then .waterDepartmentMediation
  else .governmentHandling

theorem successfulNegotiationEndsDispute (mediationResolved : Bool) :
    disputeStage true mediationResolved = .negotiation := rfl

example : disputeStage false true = .waterDepartmentMediation := by decide
example : disputeStage false false ≠ .waterDepartmentMediation := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市水土保持管理条例»
