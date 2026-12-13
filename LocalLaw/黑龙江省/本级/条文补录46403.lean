import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第十九条（节选）　采供血机构对献血者每次采集血液量一般为200毫升，在征得献血者同意后，最多不得超过400毫升，每两次采集间隔时间不得少于6个月。
献血记录的同意和间隔界限
-/
-- 只比对原文的记录界限。采集量按正数毫升计，二百毫升是一般量，超过一般量单独核对同意，间隔为实足月，不判断个人适格性。
def consentLimit_0bad8bc0616e_19 (consent : Bool) (ml monthsElapsed : Nat) : Bool :=
  decide (0 < ml ∧ ml ≤ 400 ∧ 6 ≤ monthsElapsed) && (decide (ml ≤ 200) || consent)
theorem rule_0bad8bc0616e_19 : consentLimit_0bad8bc0616e_19 false 200 6 = true ∧ consentLimit_0bad8bc0616e_19 false 201 6 = false := by decide
example : consentLimit_0bad8bc0616e_19 false 200 6 = true := by decide
example : consentLimit_0bad8bc0616e_19 true 400 6 = true := by decide
example : consentLimit_0bad8bc0616e_19 true 201 7 = true := by decide
example : consentLimit_0bad8bc0616e_19 false 201 6 = false := by decide
example : consentLimit_0bad8bc0616e_19 true 401 6 = false := by decide
example : consentLimit_0bad8bc0616e_19 true 400 5 = false := by decide

end LocalLaw.Supplement
