import Std

/- 《广西壮族自治区农村供水用水条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村供水用水条例»

/- 原文
第二十九条　集中供水工程供水实行有偿使用制度。
规模化供水工程的水价由政府定价,小型集中供水工程的水价由政府指导定价或者供水用水双方协商定价。
农村生活用水由政府定价或者政府指导定价且供水价格低于合理成本的，政府应当给予适当补贴。
-/

/- 农村生活用水补贴。政府定价或政府指导定价且价格低于合理成本时，政府应给予适当补贴。 -/
inductive PricingMode | government | guided | negotiated
  deriving DecidableEq

def subsidyRequired (mode : PricingMode) (price reasonableCost : Nat) : Prop :=
  (mode = .government ∨ mode = .guided) ∧ price < reasonableCost

theorem guidedPriceTriggersSubsidy (price reasonableCost : Nat)
    (belowCost : price < reasonableCost) :
    subsidyRequired .guided price reasonableCost :=
  ⟨Or.inr rfl, belowCost⟩

example : subsidyRequired .government 2 3 := by
  unfold subsidyRequired
  decide

example : ¬ subsidyRequired .guided 3 3 := by
  unfold subsidyRequired
  decide

example : ¬ subsidyRequired .negotiated 2 3 := by
  unfold subsidyRequired
  decide

/- 原文
第三十二条　已投入运行的集中供水工程,运行管护主体、产权所有者不得擅自退出供水运营。
运行管护主体确需退出供水运营的,应当提前三个月向供水工程的产权所有者提出。供水工程的产权所有者应当在三个月内依法重新确定运行管护主体。
农村供水工程确需终止运营的，供水工程的产权所有者应当提前六个月向县级人民政府水行政主管部门和乡镇人民政府、街道办事处报告,有关人民政府应当采取相应措施保证供水。
-/

/- 确需退出或终止运营的提前告知期限。运行管护主体退出须提前三个月向产权所有者提出，产权所有者终止运营须提前六个月向规定机关报告。模型使用整月计量，仅检验提前期限。 -/
inductive OperationChange | operatorExit | operationTermination

def advanceNoticeOnTime (change : OperationChange) (monthsAhead : Nat) : Prop :=
  match change with
  | .operatorExit => 3 ≤ monthsAhead
  | .operationTermination => 6 ≤ monthsAhead

theorem threeMonthsMeetsOnlyExitDeadline :
    advanceNoticeOnTime .operatorExit 3 ∧
    ¬ advanceNoticeOnTime .operationTermination 3 := by
  unfold advanceNoticeOnTime
  decide

example : advanceNoticeOnTime .operationTermination 6 := by
  unfold advanceNoticeOnTime
  decide

example : ¬ advanceNoticeOnTime .operatorExit 2 := by
  unfold advanceNoticeOnTime
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村供水用水条例»
