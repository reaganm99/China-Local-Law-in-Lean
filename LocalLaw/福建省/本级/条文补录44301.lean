import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第七条（节选）　推广农业技术应遵循自愿的原则，除防治动植物病虫害需要外，不得强制农业生产、经营单位和劳动者应用农业技术。
农业技术推广的自愿原则与强制例外
-/
-- 限农业生产经营单位和劳动者，防治动植物病虫害所需情形不据本项判断，未命中不推定允许强制。
def appliesTo_80597f834cfb_7 (agriPromotion coveredAddressee compelled pestControlNeed : Bool) : Bool :=
  agriPromotion && coveredAddressee && compelled && !pestControlNeed
theorem rule_80597f834cfb_7 : appliesTo_80597f834cfb_7 true true true false = true ∧ appliesTo_80597f834cfb_7 false true true false = false := by decide
example : appliesTo_80597f834cfb_7 true true true false = true := by decide
example : appliesTo_80597f834cfb_7 false true true false = false := by decide
example : appliesTo_80597f834cfb_7 true false true false = false := by decide
example : appliesTo_80597f834cfb_7 true true false false = false := by decide
example : appliesTo_80597f834cfb_7 true true true true = false := by decide

end LocalLaw.Supplement
