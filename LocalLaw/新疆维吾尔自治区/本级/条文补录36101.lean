import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第九条（节选）　符合国土空间规划，并与产业布局、旅游发展、生态保护需要相适应，
地方事项的权利保障与职责
-/
-- 农村公路规划只核对国土空间规划及三项衔接要求。
def planningFit_2cee74f49287_9 (spatialPlan industry tourism ecology : Bool) : Bool :=
  spatialPlan && industry && tourism && ecology
theorem rule_2cee74f49287_9 : planningFit_2cee74f49287_9 true true true true = true ∧ planningFit_2cee74f49287_9 true true true false = false := by decide
example : planningFit_2cee74f49287_9 true true true true = true := by decide
example : planningFit_2cee74f49287_9 true true true false = false := by decide
example : planningFit_2cee74f49287_9 true true false true = false := by decide
example : planningFit_2cee74f49287_9 true false true true = false := by decide
example : planningFit_2cee74f49287_9 false true true true = false := by decide

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十五条（节选）　电费、燃气费按照居民生活用电、用气价格执行。
地方事项的权利保障与职责
-/
-- 只核本款共用部位或设施、指定用途下居民价格的适用范围。水费另核。
def residentialPricing_4ff48313a194_55 (commonProperty coveredUse electricity gas : Bool) : Bool :=
  commonProperty && coveredUse && (electricity || gas)
theorem rule_4ff48313a194_55 : residentialPricing_4ff48313a194_55 true true true false = true ∧ residentialPricing_4ff48313a194_55 true true false false = false := by decide
example : residentialPricing_4ff48313a194_55 true true true false = true := by decide
example : residentialPricing_4ff48313a194_55 true true false false = false := by decide
example : residentialPricing_4ff48313a194_55 false true true true = false := by decide
example : residentialPricing_4ff48313a194_55 true false true true = false := by decide

end LocalLaw.Supplement
