import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十一条（节选）　屠宰、出售、运输动物以及出售、运输动物产品前，货主应当按照规定向所在地动物卫生监督机构或者其派驻机构申报检疫。
货主向所在地机构申报检疫的范围
-/
-- 按动物与动物产品区分申报时点，申报对象为所在地动物卫生监督机构或派驻机构。
def appliesTo_77cfc6987009_21 (animal beforeSlaughter beforeSale beforeTransport animalProduct : Bool) : Bool :=
  (animal && (beforeSlaughter || beforeSale || beforeTransport)) || (animalProduct && (beforeSale || beforeTransport))
theorem rule_77cfc6987009_21 : appliesTo_77cfc6987009_21 false false false true true = true ∧ appliesTo_77cfc6987009_21 false false false true false = false := by decide
example : appliesTo_77cfc6987009_21 false false false true true = true := by decide
example : appliesTo_77cfc6987009_21 false false true false true = true := by decide
example : appliesTo_77cfc6987009_21 true false false true false = true := by decide
example : appliesTo_77cfc6987009_21 true false true false false = true := by decide
example : appliesTo_77cfc6987009_21 true true false false false = true := by decide
example : appliesTo_77cfc6987009_21 false false false true false = false := by decide
example : appliesTo_77cfc6987009_21 true false false false false = false := by decide
example : appliesTo_77cfc6987009_21 false false false false true = false := by decide

end LocalLaw.Supplement
