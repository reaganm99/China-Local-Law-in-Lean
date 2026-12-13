import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第十八条（节选）　有下列情形之一的职工，不能享受失业保险待遇：（一）职工本人自愿与单位解除劳动关系，以及辞职、自动离职的。但根据《中华人民共和国劳动法》第三十二条第（二）项、第（三）项规定自愿与单位解除劳动合同的除外；
自愿解除劳动关系的失业保险除外
-/
-- 只核第一项的不享受条件，原文劳动法第三十二条第二、三项规定的自愿解约作为例外核实。
def appliesTo_de1a15ab58c6_18 (employee voluntaryTermination resignation automaticDeparture statutoryException : Bool) : Bool :=
  employee && (voluntaryTermination || resignation || automaticDeparture) && !statutoryException
theorem rule_de1a15ab58c6_18 : appliesTo_de1a15ab58c6_18 true false false true false = true ∧ appliesTo_de1a15ab58c6_18 false false false true false = false := by decide
example : appliesTo_de1a15ab58c6_18 true false false true false = true := by decide
example : appliesTo_de1a15ab58c6_18 true false true false false = true := by decide
example : appliesTo_de1a15ab58c6_18 true true false false false = true := by decide
example : appliesTo_de1a15ab58c6_18 false false false true false = false := by decide
example : appliesTo_de1a15ab58c6_18 true false false false false = false := by decide
example : appliesTo_de1a15ab58c6_18 true false false true true = false := by decide

end LocalLaw.Supplement
