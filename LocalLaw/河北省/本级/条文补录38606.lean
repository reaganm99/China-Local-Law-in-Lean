import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第三条（节选）　凡以财物作赌注比输赢的活动，都是赌博。
以财物为赌注的活动
-/
-- 只核对本条所列认定赌博的充分条件，不对其余情形下结论。
def appliesTo_993d59fb52a0_3 (propertyAtStake winLossContest : Bool) : Bool :=
  propertyAtStake && winLossContest
theorem rule_993d59fb52a0_3 : appliesTo_993d59fb52a0_3 true true = true ∧ appliesTo_993d59fb52a0_3 false true = false := by decide
example : appliesTo_993d59fb52a0_3 true true = true := by decide
example : appliesTo_993d59fb52a0_3 false true = false := by decide
example : appliesTo_993d59fb52a0_3 true false = false := by decide

end LocalLaw.Supplement
