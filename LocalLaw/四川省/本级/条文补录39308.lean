import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十四条（节选）　最高层级河湖长对责任河湖的管理和保护负总责，分级分段（片）河湖长对责任河湖管理和保护负直接责任。
河湖长总责与直接责任
-/
-- 按责任河湖和原文两类层级，判断所主张的责任类型是否对应。
def appliesTo_f73a5d331b4b_14 (responsibleWaterbody topLevel overall sectionLevel direct : Bool) : Bool :=
  responsibleWaterbody && ((topLevel && overall) || (sectionLevel && direct))
theorem rule_f73a5d331b4b_14 : appliesTo_f73a5d331b4b_14 true false false true true = true ∧ appliesTo_f73a5d331b4b_14 false false false true true = false := by decide
example : appliesTo_f73a5d331b4b_14 true false false true true = true := by decide
example : appliesTo_f73a5d331b4b_14 true true true false false = true := by decide
example : appliesTo_f73a5d331b4b_14 false false false true true = false := by decide
example : appliesTo_f73a5d331b4b_14 true false true false false = false := by decide
example : appliesTo_f73a5d331b4b_14 true true false false false = false := by decide
example : appliesTo_f73a5d331b4b_14 true false false false true = false := by decide
example : appliesTo_f73a5d331b4b_14 true false false true false = false := by decide

end LocalLaw.Supplement
