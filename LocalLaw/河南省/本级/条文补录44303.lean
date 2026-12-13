import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十六条（节选）　屠宰的动物应当具备有效的检疫证明，经动物检疫员验证、检查，证物相符、没有疫病的方可屠宰。
动物屠宰的前置证明及核验条件
-/
-- 只核对列明的必要条件，验证与检查均由检疫员完成，结果来自外部，不推定已具备全部许可。
def appliesTo_7cfaf9c5b680_26 (validCertificate verifiedByInspector checkedByInspector recordMatches noDiseaseConfirmed : Bool) : Bool :=
  validCertificate && verifiedByInspector && checkedByInspector && recordMatches && noDiseaseConfirmed
theorem rule_7cfaf9c5b680_26 : appliesTo_7cfaf9c5b680_26 true true true true true = true ∧ appliesTo_7cfaf9c5b680_26 false true true true true = false := by decide
example : appliesTo_7cfaf9c5b680_26 true true true true true = true := by decide
example : appliesTo_7cfaf9c5b680_26 false true true true true = false := by decide
example : appliesTo_7cfaf9c5b680_26 true false true true true = false := by decide
example : appliesTo_7cfaf9c5b680_26 true true false true true = false := by decide
example : appliesTo_7cfaf9c5b680_26 true true true false true = false := by decide
example : appliesTo_7cfaf9c5b680_26 true true true true false = false := by decide

end LocalLaw.Supplement
