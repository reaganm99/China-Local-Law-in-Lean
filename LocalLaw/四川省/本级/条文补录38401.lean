import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十五条（节选）　建设用地规划许可证自核发之日起二年内，建设单位或者个人未取得建设工程规划许可证的，建设用地规划许可证自行失效。
建设用地规划许可自行失效
-/
-- 建设用地规划许可自行失效。自核发时起二年期已届满，期间未取得建设工程规划许可。
def landPermitLapse_8797dac80494_45 (landPlanningPermit timelyProjectPermit : Bool) (fullYears : Nat) : Bool :=
  landPlanningPermit && decide (2 ≤ fullYears) && !timelyProjectPermit
theorem rule_8797dac80494_45 : landPermitLapse_8797dac80494_45 true false 2 = true ∧ landPermitLapse_8797dac80494_45 true false 1 = false := by decide
example : landPermitLapse_8797dac80494_45 true false 2 = true := by decide
example : landPermitLapse_8797dac80494_45 true false 1 = false := by decide
example : landPermitLapse_8797dac80494_45 true true 2 = false := by decide
example : landPermitLapse_8797dac80494_45 false false 2 = false := by decide

end LocalLaw.Supplement
