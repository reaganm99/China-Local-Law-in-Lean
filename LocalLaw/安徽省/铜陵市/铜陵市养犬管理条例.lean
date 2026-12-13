import Std

/- 《铜陵市养犬管理条例》
铜陵市人民代表大会常务委员会 · 索引公布日 2022-12-07，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市养犬管理条例»

/- 原文
第十五条　养犬人应当在养犬登记证有效期满前三十日内，持犬只免疫证明和养犬登记证到公安机关指定地点办理养犬登记年检手续。
养犬人变更住所、联系方式等信息的，应当在办理养犬登记年检时，同时办理变更手续。
犬只转让、赠与他人的，双方应当在转让、赠与之日起三十日内办理变更登记手续。
犬只送交收容场所或者走失、死亡的，养犬人应当在三十日内办理注销登记手续。
-/

/- 第三款犬只转让、赠与后的变更登记。犬只转让或赠与触发双方在事件之日起三十日内办理变更登记的义务。以从该事件起算的日数表述期限。 -/
def TransferRegistrationCompliant (transfer gift : Bool) (firstPartyDays secondPartyDays : Nat) : Prop :=
  (transfer = true ∨ gift = true) → firstPartyDays ≤ 30 ∧ secondPartyDays ≤ 30

theorem gift_late_second_party_defeats_compliance (transfer gift : Bool)
    (firstPartyDays secondPartyDays : Nat) (hGift : gift = true) (hLate : 30 < secondPartyDays) :
    ¬ TransferRegistrationCompliant transfer gift firstPartyDays secondPartyDays := by
  intro compliant
  exact Nat.not_lt_of_ge (compliant (Or.inr hGift)).2 hLate

example : TransferRegistrationCompliant false true 10 30 := by
  unfold TransferRegistrationCompliant
  decide

example : ¬ TransferRegistrationCompliant true false 10 31 := by
  unfold TransferRegistrationCompliant
  decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市养犬管理条例»
