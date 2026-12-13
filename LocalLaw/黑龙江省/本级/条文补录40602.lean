import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第二十一条（节选）　农产品气候品质评价证书有效期为三年。
农产品气候品质评价证书有效期
-/
-- 农产品气候品质评价证书有效期。核对规定期限整年数，不推算届满时点。
def certificatePeriod_d1fd2b37119a_21 (agroClimateCertificate : Bool) (years : Nat) : Bool :=
  agroClimateCertificate && years == 3
theorem rule_d1fd2b37119a_21 : certificatePeriod_d1fd2b37119a_21 true 3 = true ∧ certificatePeriod_d1fd2b37119a_21 true 2 = false := by decide
example : certificatePeriod_d1fd2b37119a_21 true 3 = true := by decide
example : certificatePeriod_d1fd2b37119a_21 true 2 = false := by decide
example : certificatePeriod_d1fd2b37119a_21 true 4 = false := by decide
example : certificatePeriod_d1fd2b37119a_21 false 3 = false := by decide

end LocalLaw.Supplement
