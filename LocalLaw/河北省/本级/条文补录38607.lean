import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第十七条（节选）　对劝阻、制止或者检举揭发赌博活动的人员进行打击报复的，依法从重处罚。
打击报复行为的从重处罚
-/
-- 被报复人须曾劝阻、制止或者检举揭发赌博活动，依法从重幅度另核。
def appliesTo_993d59fb52a0_17 (retaliation discouraged stopped reported : Bool) : Bool :=
  retaliation && (discouraged || stopped || reported)
theorem rule_993d59fb52a0_17 : appliesTo_993d59fb52a0_17 true false false true = true ∧ appliesTo_993d59fb52a0_17 false false false true = false := by decide
example : appliesTo_993d59fb52a0_17 true false false true = true := by decide
example : appliesTo_993d59fb52a0_17 true false true false = true := by decide
example : appliesTo_993d59fb52a0_17 true true false false = true := by decide
example : appliesTo_993d59fb52a0_17 false false false true = false := by decide
example : appliesTo_993d59fb52a0_17 true false false false = false := by decide

end LocalLaw.Supplement
