import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第二十三条（节选）　土地改革前的旧契约以及有关林木林地权属凭证，不作为调处林权争议的依据和权属来源证据。
土地改革前权属材料的排除
-/
-- 核对不得作为调处依据和权属来源证据的旧材料范围。
def appliesTo_49b213a3db02_23 (beforeReform oldContract treeOrForestCertificate disputeBasis sourceEvidence : Bool) : Bool :=
  beforeReform && (oldContract || treeOrForestCertificate) && (disputeBasis || sourceEvidence)
theorem rule_49b213a3db02_23 : appliesTo_49b213a3db02_23 true false true false true = true ∧ appliesTo_49b213a3db02_23 false false true false true = false := by decide
example : appliesTo_49b213a3db02_23 true false true false true = true := by decide
example : appliesTo_49b213a3db02_23 true false true true false = true := by decide
example : appliesTo_49b213a3db02_23 true true false false true = true := by decide
example : appliesTo_49b213a3db02_23 true true false true false = true := by decide
example : appliesTo_49b213a3db02_23 false false true false true = false := by decide
example : appliesTo_49b213a3db02_23 true false false false true = false := by decide
example : appliesTo_49b213a3db02_23 true false true false false = false := by decide

end LocalLaw.Supplement
