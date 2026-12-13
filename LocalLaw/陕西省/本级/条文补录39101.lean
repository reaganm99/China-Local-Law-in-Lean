import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第十二条（节选）　区域性城镇体系规划、城乡一体化建设规划、城市总体规划、镇总体规划的期限一般为二十年。
列明规划的一般期限
-/
-- 列明规划的一般期限。限区域性城镇体系、城乡一体化建设、城市总体或镇总体规划，例外另核。
def planningYears_ec7ce2025d74_12 (listedPlan : Bool) (years : Nat) : Bool :=
  listedPlan && years == 20
theorem rule_ec7ce2025d74_12 : planningYears_ec7ce2025d74_12 true 20 = true ∧ planningYears_ec7ce2025d74_12 true 19 = false := by decide
example : planningYears_ec7ce2025d74_12 true 20 = true := by decide
example : planningYears_ec7ce2025d74_12 true 19 = false := by decide
example : planningYears_ec7ce2025d74_12 true 21 = false := by decide
example : planningYears_ec7ce2025d74_12 false 20 = false := by decide

end LocalLaw.Supplement
