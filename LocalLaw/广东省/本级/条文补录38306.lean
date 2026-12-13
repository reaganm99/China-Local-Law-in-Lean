import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十八条（节选）　土地改革后营造的林木，仅林木所有权、使用权发生争议的，投资、造林、管护的凭证可以作为调处依据，明知林地有争议或者未依法取得林地使用权抢造林木的除外。
造林投资等调处凭证的例外
-/
-- 限林木所有权或使用权争议。明知有争议或未依法取得使用权而抢造的排除事由另核。
def appliesTo_49b213a3db02_18 (afterReform treeRightsOnly investment planting care disqualifyingPlanting : Bool) : Bool :=
  afterReform && treeRightsOnly && (investment || planting || care) && !disqualifyingPlanting
theorem rule_49b213a3db02_18 : appliesTo_49b213a3db02_18 true true false false true false = true ∧ appliesTo_49b213a3db02_18 false true false false true false = false := by decide
example : appliesTo_49b213a3db02_18 true true false false true false = true := by decide
example : appliesTo_49b213a3db02_18 true true false true false false = true := by decide
example : appliesTo_49b213a3db02_18 true true true false false false = true := by decide
example : appliesTo_49b213a3db02_18 false true false false true false = false := by decide
example : appliesTo_49b213a3db02_18 true false false false true false = false := by decide
example : appliesTo_49b213a3db02_18 true true false false false false = false := by decide
example : appliesTo_49b213a3db02_18 true true false false true true = false := by decide

end LocalLaw.Supplement
