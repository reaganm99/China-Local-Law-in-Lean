import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第十四条（节选）　禁止利用内河、湖泊运输剧毒化学品和国家禁止通过内河运输的其他危险化学品。
内河湖泊禁运
-/
-- 限所列水域运输情形，区分剧毒化学品和国家禁止内河运输的其他危险化学品。
def appliesTo_43af8a84b3e8_14 (inlandRiver lake highlyToxicChemical otherHazardousChemical nationalInlandBan : Bool) : Bool :=
  (inlandRiver || lake) && (highlyToxicChemical || (otherHazardousChemical && nationalInlandBan))
theorem rule_43af8a84b3e8_14 : appliesTo_43af8a84b3e8_14 false true false true true = true ∧ appliesTo_43af8a84b3e8_14 false false true false false = false := by decide
example : appliesTo_43af8a84b3e8_14 false true false true true = true := by decide
example : appliesTo_43af8a84b3e8_14 false true true false false = true := by decide
example : appliesTo_43af8a84b3e8_14 true false false true true = true := by decide
example : appliesTo_43af8a84b3e8_14 true false true false false = true := by decide
example : appliesTo_43af8a84b3e8_14 false false true false false = false := by decide
example : appliesTo_43af8a84b3e8_14 false true false false false = false := by decide
example : appliesTo_43af8a84b3e8_14 false true false false true = false := by decide
example : appliesTo_43af8a84b3e8_14 false true false true false = false := by decide

end LocalLaw.Supplement
