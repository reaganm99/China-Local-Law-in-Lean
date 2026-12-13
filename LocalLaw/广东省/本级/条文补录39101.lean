import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第四十四条（节选）　经营性收费公路经营期间，等级公路技术状况指数（MQI）应当保持七十以上、高速公路技术状况指数（MQI）应当保持八十以上。
按道路类别核对技术状况指数
-/
-- 按道路类别核对技术状况指数。只限经营性收费公路经营期，假分支按原文等级公路的一般要求，指数输入为整数。
def roadCondition_98c9515980b5_44 (operatingTollRoad expressway : Bool) (mqi : Nat) : Bool :=
  operatingTollRoad && decide ((if expressway then 80 else 70) ≤ mqi)
theorem rule_98c9515980b5_44 : roadCondition_98c9515980b5_44 true true 80 = true ∧ roadCondition_98c9515980b5_44 true true 79 = false := by decide
example : roadCondition_98c9515980b5_44 true true 80 = true := by decide
example : roadCondition_98c9515980b5_44 true false 70 = true := by decide
example : roadCondition_98c9515980b5_44 true true 79 = false := by decide
example : roadCondition_98c9515980b5_44 true false 69 = false := by decide
example : roadCondition_98c9515980b5_44 false false 75 = false := by decide

end LocalLaw.Supplement
