import Std

/- 《广西壮族自治区法律援助条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区法律援助条例»

/- 原文
第二十条　法律援助机构收到法律援助申请后，根据下列情形作出处理：
（一）申请材料齐全的，应当予以受理并出具收到申请材料的书面凭证；
（二）申请材料不齐全的，应当一次性告知申请人需要补充的材料或者要求申请人作出说明，申请人未按照要求补充材料或者作出说明的，视为撤回申请。
-/

/- 收到申请后的材料处理。材料齐全须受理并出具书面凭证；材料不齐全须一次性告知补充要求或要求说明，未按要求处理的视为撤回。 -/
def applicationHandlingComplies
    (complete accepted writtenReceipt notifiedOnce supplemented explained withdrawn : Bool) : Prop :=
  if complete then
    accepted = true ∧ writtenReceipt = true
  else
    notifiedOnce = true ∧
      ((supplemented = false ∧ explained = false) → withdrawn = true)

theorem missingMaterialsWithoutResponseDeemedWithdrawn (withdrawn : Bool)
    (h : applicationHandlingComplies false false false true false false withdrawn) :
    withdrawn = true := by
  exact h.2 ⟨rfl, rfl⟩

example : applicationHandlingComplies false false false true false false true := by
  unfold applicationHandlingComplies
  decide
example : ¬ applicationHandlingComplies true true false false false false false := by
  unfold applicationHandlingComplies
  decide

/- 原文
第二十三条　法律援助机构应当自收到法律援助申请之日起五日内进行审查，作出是否给予法律援助的决定。决定不给予法律援助的，应当书面告知申请人，并说明理由。
-/

/- 法律援助机构审查与拒绝告知。收到申请后五日内作出决定，决定不给予援助的应书面告知并说明理由。 -/
def reviewMeetsRequirements (days : Nat) (denied writtenNotice reasons : Bool) : Prop :=
  days ≤ 5 ∧ (denied = false ∨ (writtenNotice = true ∧ reasons = true))

theorem denialOnFifthDayRequiresNoticeAndReasons (notice reasons : Bool)
    (h : reviewMeetsRequirements 5 true notice reasons) :
    notice = true ∧ reasons = true := by
  rcases h.2 with impossible | requirements
  · cases impossible
  · exact requirements

example : reviewMeetsRequirements 5 true true true := by
  unfold reviewMeetsRequirements
  decide
example : ¬ reviewMeetsRequirements 4 true true false := by
  unfold reviewMeetsRequirements
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区法律援助条例»
