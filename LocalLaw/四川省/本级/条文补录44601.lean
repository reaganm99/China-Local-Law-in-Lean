import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第二十二条（节选）　屠宰、经营、加工、隔离、中转、运输的动物和加工、经营、中转、运输、贮藏的动物产品应当具有检疫合格证明和验讫标志。
检疫合格证明和验讫标志的共同要求
-/
-- 限原文分别列出的动物活动或动物产品活动，两类均核对证明和标志。
def appliesTo_971ca9ff90e5_22 (coveredAnimalActivity coveredAnimalProductActivity certificate verificationMark : Bool) : Bool :=
  (coveredAnimalActivity || coveredAnimalProductActivity) && certificate && verificationMark
theorem rule_971ca9ff90e5_22 : appliesTo_971ca9ff90e5_22 false true true true = true ∧ appliesTo_971ca9ff90e5_22 false false true true = false := by decide
example : appliesTo_971ca9ff90e5_22 false true true true = true := by decide
example : appliesTo_971ca9ff90e5_22 true false true true = true := by decide
example : appliesTo_971ca9ff90e5_22 false false true true = false := by decide
example : appliesTo_971ca9ff90e5_22 false true false true = false := by decide
example : appliesTo_971ca9ff90e5_22 false true true false = false := by decide

end LocalLaw.Supplement
