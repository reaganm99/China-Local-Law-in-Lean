import Std

/- 《广西壮族自治区规章设定罚款限额规定》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-09-28，施行日 2021-09-28
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92c19cf34662
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区规章设定罚款限额规定»

/- 原文
第三条　规章可以在法律、法规规定的给予行政处罚的行为、种类和幅度的范围内作出具体规定。尚未制定法律、法规的，规章对违反行政管理秩序的行为设定罚款，其数额不得超过五万元；但是，对涉及公共安全、生态环境保护、历史文化保护、有限自然资源开发利用以及食品药品安全等直接关系人身健康、生命财产安全的违反行政管理秩序的行为，可以设定不超过二十万元的罚款。
-/

/- 规章设定罚款的金额上限。已有法律、法规的，须处于其行为、种类和幅度范围。尚未制定法律、法规的，对违反行政管理秩序的行为实行五万元上限，法定例外为二十万元。 -/
def fineSettingAllowed (existingLaw withinExisting administrativeViolation specialCase : Bool)
    (amount : Nat) : Prop :=
  if existingLaw then withinExisting = true
  else administrativeViolation = true ∧ amount ≤ (if specialCase then 200000 else 50000)

theorem ordinaryUnauthorizedAmountExceedsLimit (amount : Nat) (h : 50000 < amount) :
    ¬ fineSettingAllowed false false true false amount := by
  intro allowed
  exact (Nat.not_le_of_lt h) allowed.2

example : fineSettingAllowed false false true true 200000 := by
  exact ⟨rfl, Nat.le_refl _⟩
example : ¬ fineSettingAllowed false false true false 50001 := by
  exact ordinaryUnauthorizedAmountExceedsLimit _ (by decide)

/- 原文
第四条　对违反行政管理秩序的同一行为，设区的市人民政府制定的规章设定的罚款数额，不得超过自治区人民政府制定的规章设定的罚款数额。
-/

/- 同一行为的市与自治区规章罚款。对同一违反行政管理秩序的行为，设区的市人民政府规章罚款不得超过自治区人民政府规章罚款。 -/
def cityFineComplies (sameAdministrativeViolation : Bool) (city regional : Nat) : Prop :=
  sameAdministrativeViolation = true → city ≤ regional

theorem cityAmountExceedsRegionalLimit (city regional : Nat) (h : regional < city) :
    ¬ cityFineComplies true city regional := by
  intro complies
  exact (Nat.not_le_of_lt h) (complies rfl)

example : cityFineComplies true 50000 50000 := by
  intro _
  exact Nat.le_refl _
example : ¬ cityFineComplies true 50001 50000 := by
  exact cityAmountExceedsRegionalLimit _ _ (by decide)

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区规章设定罚款限额规定»
