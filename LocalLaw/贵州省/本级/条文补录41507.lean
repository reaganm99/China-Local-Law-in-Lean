import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十二条（节选）　禁止将无专用标识或者无合法来源证明的国家重点保护野生动物，有重要生态、科学、社会价值的陆生野生动物，省重点保护野生动物，以及存在危害公共安全风险的猛兽、有毒野生动物作为宠物饲养。
重点保护动物作为宠物的限制
-/
-- 仅译第一类动物，缺标识和缺合法来源证明任一即可。
def appliesTo_e5c89c2fbe26_32 (nationallyProtected specialMark lawfulOriginProof keptAsPet : Bool) : Bool :=
  nationallyProtected && (!specialMark || !lawfulOriginProof) && keptAsPet
theorem rule_e5c89c2fbe26_32 : appliesTo_e5c89c2fbe26_32 true false false true = true ∧ appliesTo_e5c89c2fbe26_32 false false false true = false := by decide
example : appliesTo_e5c89c2fbe26_32 true false false true = true := by decide
example : appliesTo_e5c89c2fbe26_32 false false false true = false := by decide
example : appliesTo_e5c89c2fbe26_32 true true true true = false := by decide
example : appliesTo_e5c89c2fbe26_32 true false false false = false := by decide

end LocalLaw.Supplement
