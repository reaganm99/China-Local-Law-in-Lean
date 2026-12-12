import Std

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
-/

namespace LocalLaw.«浙江省».«本级».«浙江省县、乡两级人民代表大会代表选举实施细则»

/- 原文
第二十条　县、乡两级人民代表大会的代表名额分配到选区，按选区进行选举。选区划分应当便于选民参加选举活动和选举的组织工作，便于代表联系选民，便于选民了解和监督代表。
选区按照每一选区选一至三名代表划分。
-/

/- 每一选区代表人数。每一选区选举一至三名代表，含上下界。 -/
def districtSeatCountAllowed (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem districtSeatBounds {seats : Nat} (h : districtSeatCountAllowed seats) :
    seats ≠ 0 ∧ seats ≤ 3 :=
  ⟨Nat.ne_of_gt h.1, h.2⟩

example : districtSeatCountAllowed 1 ∧ districtSeatCountAllowed 3 := by
  unfold districtSeatCountAllowed
  decide

example : ¬ districtSeatCountAllowed 0 ∧ ¬ districtSeatCountAllowed 4 := by
  unfold districtSeatCountAllowed
  decide

/- 原文
第二十九条　选民登记期间无法取得联系的人员，暂时不予登记。但在选举日十二日以前取得联系，并主动要求登记的，应当予以补办选民登记手续。
-/

/- 先前无法取得联系者的补办登记。登记期间无法取得联系的，暂不登记。其后在法定期限内取得联系且本人主动要求登记的，应予补办。以布尔输入表示是否在条文规定的期限内取得联系。 -/
def supplementalRegistrationRequired
    (unreachableDuringRegistration contactedByDeadline requestedRegistration : Bool) : Bool :=
  unreachableDuringRegistration && contactedByDeadline && requestedRegistration

theorem timelyContactNeedsRequest (requestedRegistration : Bool) :
    supplementalRegistrationRequired true true requestedRegistration =
      requestedRegistration := by
  cases requestedRegistration <;> rfl

example : supplementalRegistrationRequired true true true = true := rfl

example : supplementalRegistrationRequired true true false = false := rfl

example : supplementalRegistrationRequired true false true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省县、乡两级人民代表大会代表选举实施细则»
