import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第二十九条（节选）　种子生产基地应当具备与种子生产相适应的生产条件和符合技术规范要求的隔离条件，具有相应的配套设施以及技术人员。
种子生产基地的资格要件
-/
-- 种子生产基地的资格要件。各项是否符合外部规范由主管认定，仅核对四项并列要求。
def productionSite_b2202d0dd9e2_29 (adequateProduction meetsIsolationNorm hasFacilities hasTechnicalStaff : Bool)  : Bool :=
  adequateProduction && meetsIsolationNorm && hasFacilities && hasTechnicalStaff
theorem rule_b2202d0dd9e2_29 : productionSite_b2202d0dd9e2_29 true true true true = true ∧ productionSite_b2202d0dd9e2_29 false true true true = false := by decide
example : productionSite_b2202d0dd9e2_29 true true true true = true := by decide
example : productionSite_b2202d0dd9e2_29 false true true true = false := by decide
example : productionSite_b2202d0dd9e2_29 true false true true = false := by decide
example : productionSite_b2202d0dd9e2_29 true true false true = false := by decide
example : productionSite_b2202d0dd9e2_29 true true true false = false := by decide

end LocalLaw.Supplement
