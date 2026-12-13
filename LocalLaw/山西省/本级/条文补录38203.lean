import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第四条（节选）　全面禁止以食用为目的交易在野外环境自然生长繁殖的陆生野生动物。
野生动物交易的目的限制
-/
-- 核对禁止交易的情形，野外自然生长繁殖及目的均由外部事实给出。
def appliesTo_d9f667b498b0_4 (trade intendedAsFood terrestrialWildlife naturallyGrownInWild : Bool) : Bool :=
  trade && intendedAsFood && terrestrialWildlife && naturallyGrownInWild
theorem rule_d9f667b498b0_4 : appliesTo_d9f667b498b0_4 true true true true = true ∧ appliesTo_d9f667b498b0_4 false true true true = false := by decide
example : appliesTo_d9f667b498b0_4 true true true true = true := by decide
example : appliesTo_d9f667b498b0_4 false true true true = false := by decide
example : appliesTo_d9f667b498b0_4 true false true true = false := by decide
example : appliesTo_d9f667b498b0_4 true true false true = false := by decide
example : appliesTo_d9f667b498b0_4 true true true false = false := by decide

end LocalLaw.Supplement
