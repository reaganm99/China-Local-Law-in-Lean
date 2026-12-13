import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第二十二条（节选）　（七）非客运船舶载客出海；
分项核对（非客运船舶载客出海禁令）
-/
-- 仅译本条第七项所禁行为，主体为出海船舶及其生产作业人员，其余各项另计。
def appliesTo_5fe9abf6c46b_22 (nonPassengerVessel carriesPassengers goesToSea : Bool) : Bool :=
  nonPassengerVessel && (carriesPassengers && goesToSea)
theorem rule_5fe9abf6c46b_22 (nonPassengerVessel carriesPassengers goesToSea : Bool) :
    appliesTo_5fe9abf6c46b_22 nonPassengerVessel carriesPassengers goesToSea = true ↔ nonPassengerVessel = true ∧ (carriesPassengers = true ∧ goesToSea = true) := by
  simp [appliesTo_5fe9abf6c46b_22]
example : appliesTo_5fe9abf6c46b_22 true true true = true := by decide
example : appliesTo_5fe9abf6c46b_22 true true false = false := by decide
example : appliesTo_5fe9abf6c46b_22 true false true = false := by decide
example : appliesTo_5fe9abf6c46b_22 true false false = false := by decide
example : appliesTo_5fe9abf6c46b_22 false true true = false := by decide
example : appliesTo_5fe9abf6c46b_22 false true false = false := by decide

end LocalLaw.Supplement
