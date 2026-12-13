import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第三十条（节选）　运输动物或者动物产品的车辆通过鲜活农产品运输绿色通道,承运人应当出示动物检疫合格证明。
绿色通道承运人的凭证出示义务
-/
-- 仅在装载动物或动物产品的车辆通过鲜活农产品运输绿色通道的情形触发出示合格证明义务。
def appliesTo_971ca9ff90e5_30 (carrier animalLoad animalProductLoad freshProduceGreenChannel : Bool) : Bool :=
  carrier && (animalLoad || animalProductLoad) && freshProduceGreenChannel
theorem rule_971ca9ff90e5_30 : appliesTo_971ca9ff90e5_30 true false true true = true ∧ appliesTo_971ca9ff90e5_30 false false true true = false := by decide
example : appliesTo_971ca9ff90e5_30 true false true true = true := by decide
example : appliesTo_971ca9ff90e5_30 true true false true = true := by decide
example : appliesTo_971ca9ff90e5_30 false false true true = false := by decide
example : appliesTo_971ca9ff90e5_30 true false false true = false := by decide
example : appliesTo_971ca9ff90e5_30 true false true false = false := by decide

end LocalLaw.Supplement
