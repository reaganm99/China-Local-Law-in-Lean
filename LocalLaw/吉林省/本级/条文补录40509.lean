import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三十一条（节选）　森林经营过程中，应当优先清除遭受林业有害生物严重危害的林木及枯死木，及时清除遭受过火、风倒风折、水淹、干旱等灾害不能恢复正常生长的林木，防止林业有害生物滋生蔓延。
森林经营中优先清除的对象
-/
-- 仅译优先清除的两类树木，不含其他灾害清除期限。
def appliesTo_49e360636412_31 (severelyDamagedByPest deadTree : Bool) : Bool :=
  severelyDamagedByPest || deadTree
theorem rule_49e360636412_31 : appliesTo_49e360636412_31 false true = true ∧ appliesTo_49e360636412_31 false false = false := by decide
example : appliesTo_49e360636412_31 false true = true := by decide
example : appliesTo_49e360636412_31 true false = true := by decide
example : appliesTo_49e360636412_31 false false = false := by decide

end LocalLaw.Supplement
