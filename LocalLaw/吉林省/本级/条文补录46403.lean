import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三十三条（节选）　禁止使用国家明令禁止的药剂，防止污染环境。
分项核对（禁用药剂）
-/
-- 仅译林业有害生物防治中国家明令禁止药剂的使用禁令，目录与行为事实须分别查明。
def appliesTo_49e360636412_33 (usesAgent nationallyProhibited : Bool) : Bool :=
  usesAgent && nationallyProhibited
theorem rule_49e360636412_33 (usesAgent nationallyProhibited : Bool) :
    appliesTo_49e360636412_33 usesAgent nationallyProhibited = true ↔ usesAgent = true ∧ nationallyProhibited = true := by
  simp [appliesTo_49e360636412_33]
example : appliesTo_49e360636412_33 true true = true := by decide
example : appliesTo_49e360636412_33 true false = false := by decide
example : appliesTo_49e360636412_33 false true = false := by decide
example : appliesTo_49e360636412_33 false false = false := by decide

end LocalLaw.Supplement
