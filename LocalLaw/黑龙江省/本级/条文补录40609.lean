import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第三十条（节选）　人员密集场所，文物保护单位，易燃易爆危险品生产、经营、储存场所，以及存放可燃、易燃物资的仓库，其经营管理者应当每年至少进行一次电气线路检测，检测记录应当存档备查。
经营管理者年度电气线路检测义务
-/
-- 经营管理者年度电气线路检测义务。对象是否属于本条场所及检测记录是否存档由外部核实。
def annualLineCheck_b3b514684164_30 (listedSiteOperator recordsArchived : Bool) (yearlyChecks : Nat) : Bool :=
  listedSiteOperator && recordsArchived && decide (1 ≤ yearlyChecks)
theorem rule_b3b514684164_30 : annualLineCheck_b3b514684164_30 true true 1 = true ∧ annualLineCheck_b3b514684164_30 true true 0 = false := by decide
example : annualLineCheck_b3b514684164_30 true true 1 = true := by decide
example : annualLineCheck_b3b514684164_30 true true 2 = true := by decide
example : annualLineCheck_b3b514684164_30 true true 0 = false := by decide
example : annualLineCheck_b3b514684164_30 true false 1 = false := by decide
example : annualLineCheck_b3b514684164_30 false true 1 = false := by decide

end LocalLaw.Supplement
