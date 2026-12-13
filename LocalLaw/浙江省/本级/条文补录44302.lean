import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十九条（节选）　经检疫检查，发现染疫松科植物及其制品的，所有人应当按照防治检疫机构的要求，在指定地点进行除害处理；
松科植物所有人履责的首项要求
-/
-- 限所列植物及制品的检疫确认，核对所有人按防治检疫机构要求在指定地点履责，后续代行分支另计。
def appliesTo_8c7969bfd8c5_19 (confirmedByQuarantine owner agencyRequirements designatedSite : Bool) : Bool :=
  confirmedByQuarantine && owner && agencyRequirements && designatedSite
theorem rule_8c7969bfd8c5_19 : appliesTo_8c7969bfd8c5_19 true true true true = true ∧ appliesTo_8c7969bfd8c5_19 false true true true = false := by decide
example : appliesTo_8c7969bfd8c5_19 true true true true = true := by decide
example : appliesTo_8c7969bfd8c5_19 false true true true = false := by decide
example : appliesTo_8c7969bfd8c5_19 true false true true = false := by decide
example : appliesTo_8c7969bfd8c5_19 true true false true = false := by decide
example : appliesTo_8c7969bfd8c5_19 true true true false = false := by decide

end LocalLaw.Supplement
