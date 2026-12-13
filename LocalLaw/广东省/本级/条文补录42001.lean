import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第五十二条（节选）　本条例下列用语的含义：渔业投入品，是指水产品生产过程中使用或者添加的物质，包括渔用饲料和饲料添加剂、渔药、水质改良剂、底质改良剂等产品。
渔业投入品的定义
-/
-- 渔业投入品的定义。以物质为对象，仅核对水产品生产中使用或者添加的条件。
def fisheryInputs_60ca16bfb4cf_52 (aquaticProduction used added : Bool)  : Bool :=
  aquaticProduction && (used || added)
theorem rule_60ca16bfb4cf_52 : fisheryInputs_60ca16bfb4cf_52 true true false = true ∧ fisheryInputs_60ca16bfb4cf_52 true false false = false := by decide
example : fisheryInputs_60ca16bfb4cf_52 true true false = true := by decide
example : fisheryInputs_60ca16bfb4cf_52 true false true = true := by decide
example : fisheryInputs_60ca16bfb4cf_52 true false false = false := by decide
example : fisheryInputs_60ca16bfb4cf_52 false false true = false := by decide

end LocalLaw.Supplement
