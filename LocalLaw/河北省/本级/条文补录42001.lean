import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第四十六条（节选）　新建、改建、扩建危险化学品生产项目的选址应当位于化工园区内或者化工重点监控点企业的监控范围内。
危险化学品生产项目选址要求
-/
-- 危险化学品生产项目选址要求。核对所列新改扩项目与首句两类选址之一，不判断另行审批条件。
def projectSiting_16c5d607e5bb_46 (listedConstruction chemicalPark designatedEnterpriseZone : Bool)  : Bool :=
  listedConstruction && (chemicalPark || designatedEnterpriseZone)
theorem rule_16c5d607e5bb_46 : projectSiting_16c5d607e5bb_46 true true false = true ∧ projectSiting_16c5d607e5bb_46 true false false = false := by decide
example : projectSiting_16c5d607e5bb_46 true true false = true := by decide
example : projectSiting_16c5d607e5bb_46 true false true = true := by decide
example : projectSiting_16c5d607e5bb_46 true false false = false := by decide
example : projectSiting_16c5d607e5bb_46 false true true = false := by decide

end LocalLaw.Supplement
