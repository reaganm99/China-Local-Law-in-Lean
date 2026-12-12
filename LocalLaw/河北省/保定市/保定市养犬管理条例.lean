import Std

/-!
《保定市养犬管理条例》 · 2021年7月8日通过，2021年9月29日河北省人大常委会批准，2021年10月12日公布
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399

第19条　养犬人应在取得犬狂犬病免疫证明后十日内向县级公安机关申请登记，并按期年检。

取得免疫证明到提交登记申请的间隔以日计。受理机关是否为县级公安机关、是否按期年检由外部核定。
-/

namespace LocalLaw.«河北省».«保定市».«养犬管理»

/- 原文 · 第十九条（全文）
第十九条　本行政区域内实行养犬登记制度，养犬人应当在犬只取得犬狂犬病免疫证明后十日内，向县级公安机关申请办理养犬登记，养犬登记应当按期年检。
-/
def meetsRegistrationRequirements (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) : Prop :=
  daysSinceCertificate ≤ 10 ∧ appliedToCountyPolice = true ∧ inspectedOnTime = true

theorem late_application_precludes_compliance (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) (late : 10 < daysSinceCertificate) :
    ¬ meetsRegistrationRequirements daysSinceCertificate appliedToCountyPolice inspectedOnTime := by
  intro meets
  exact Nat.not_lt_of_ge meets.1 late

example : meetsRegistrationRequirements 10 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 11 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 false true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 true false := by
  unfold meetsRegistrationRequirements
  decide

end LocalLaw.«河北省».«保定市».«养犬管理»
