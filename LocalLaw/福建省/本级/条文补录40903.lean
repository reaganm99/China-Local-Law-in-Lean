import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第八条（节选）　1982年5月《国家建设征用土地条例》公布时起至1987年《中华人民共和国土地管理法》施行时止，全民所有制单位、城市集体所有制单位违反规定使用的农民集体土地，依照有关规定进行了清查处理后仍由全民所有制单位、城市集体所有制单位使用的，属于国家所有。
清查处理后用地的归属
-/
-- 限原文两类单位在两节点间违规用地、依规定清查处理后仍由所列单位使用的国家所有分支。
def appliesTo_e799d3fb3980_8 (inStatutoryPeriod collectiveLand irregularUse reviewed stillUsedByListedUnit : Bool) : Bool :=
  inStatutoryPeriod && collectiveLand && irregularUse && reviewed && stillUsedByListedUnit
theorem rule_e799d3fb3980_8 : appliesTo_e799d3fb3980_8 true true true true true = true ∧ appliesTo_e799d3fb3980_8 false true true true true = false := by decide
example : appliesTo_e799d3fb3980_8 true true true true true = true := by decide
example : appliesTo_e799d3fb3980_8 false true true true true = false := by decide
example : appliesTo_e799d3fb3980_8 true false true true true = false := by decide
example : appliesTo_e799d3fb3980_8 true true false true true = false := by decide
example : appliesTo_e799d3fb3980_8 true true true false true = false := by decide
example : appliesTo_e799d3fb3980_8 true true true true false = false := by decide

end LocalLaw.Supplement
