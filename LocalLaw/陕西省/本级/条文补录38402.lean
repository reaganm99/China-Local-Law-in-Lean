import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第三十七条（节选）　建设用地规划许可证的有效期限为二年。超过期限未取得土地使用权证的，建设用地规划许可证失效。
两年有效期后的建设用地规划许可
-/
-- 两年有效期后的建设用地规划许可。输入已核实严格超过二年期限的事实和是否取得土地使用权证。
def expiredLand_ec7ce2025d74_37 (periodExceeded hasLandCertificate : Bool)  : Bool :=
  periodExceeded && !hasLandCertificate
theorem rule_ec7ce2025d74_37 : expiredLand_ec7ce2025d74_37 true false = true ∧ expiredLand_ec7ce2025d74_37 false false = false := by decide
example : expiredLand_ec7ce2025d74_37 true false = true := by decide
example : expiredLand_ec7ce2025d74_37 false false = false := by decide
example : expiredLand_ec7ce2025d74_37 true true = false := by decide

end LocalLaw.Supplement
