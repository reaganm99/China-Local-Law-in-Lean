import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第六条（节选）　1962年9月《农村人民公社工作条例修正草案》（以下简称《六十条》）公布以前，全民所有制单位、城市集体所有制单位使用的土地，属于国家所有。
六十条公布前用地的归属
-/
-- 外部按原文指定公布节点确认此前使用，判断本条的国家所有分支。
def appliesTo_e799d3fb3980_6 (beforePublication stateUnit urbanCollectiveUnit usedLand : Bool) : Bool :=
  beforePublication && (stateUnit || urbanCollectiveUnit) && usedLand
theorem rule_e799d3fb3980_6 : appliesTo_e799d3fb3980_6 true false true true = true ∧ appliesTo_e799d3fb3980_6 false false true true = false := by decide
example : appliesTo_e799d3fb3980_6 true false true true = true := by decide
example : appliesTo_e799d3fb3980_6 true true false true = true := by decide
example : appliesTo_e799d3fb3980_6 false false true true = false := by decide
example : appliesTo_e799d3fb3980_6 true false false true = false := by decide
example : appliesTo_e799d3fb3980_6 true false true false = false := by decide

end LocalLaw.Supplement
