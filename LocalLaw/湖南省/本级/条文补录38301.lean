import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十六条（节选）　对新技术、新产业、新业态、新模式按照鼓励创新原则，实行包容审慎监管，在确保质量和安全的前提下，留足发展空间，不得简单化予以禁止或者不予监管。
新产业等包容审慎监管
-/
-- 限新技术、新产业、新业态、新模式，判断简单化禁止或放弃监管两类明示不允许的方式。
def appliesTo_d2f6b02d9abf_56 (coveredInnovation blanketBan noRegulation : Bool) : Bool :=
  coveredInnovation && (blanketBan || noRegulation)
theorem rule_d2f6b02d9abf_56 : appliesTo_d2f6b02d9abf_56 true false true = true ∧ appliesTo_d2f6b02d9abf_56 false false true = false := by decide
example : appliesTo_d2f6b02d9abf_56 true false true = true := by decide
example : appliesTo_d2f6b02d9abf_56 true true false = true := by decide
example : appliesTo_d2f6b02d9abf_56 false false true = false := by decide
example : appliesTo_d2f6b02d9abf_56 true false false = false := by decide

end LocalLaw.Supplement
