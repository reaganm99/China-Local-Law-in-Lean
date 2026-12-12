import Std

/- 《新疆维吾尔自治区道路运输条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区道路运输条例»

/- 原文
第十条　班车客运、包车客运、旅游客运、公共汽车客运、巡游出租汽车客运、网络预约出租汽车客运的经营期限为四至八年。经营期限届满，需要继续经营的，应当在期满六十日前向原许可机关提出申请。
-/

/- 所列六类客运的经营期限。经营期限四至八年 -/
def validOperatingTerm (years : Nat) : Prop :=
  4 ≤ years ∧ years ≤ 8

theorem operatingTermEndpoints : validOperatingTerm 4 ∧ validOperatingTerm 8 := by
  unfold validOperatingTerm
  decide

example : validOperatingTerm 6 := by
  unfold validOperatingTerm
  decide

example : ¬ validOperatingTerm 9 := by
  unfold validOperatingTerm
  decide

/- 原文
第十二条　县级以上人民政府应当扶持农村道路客运发展，推进城乡客运一体化。
农村客运可以实行区域运营、循环运营、专线运营等方式；实行公交化运营并享受公交财政补贴和税费优惠的，应当执行城市公共汽车服务标准和票价政策。
-/

/- 农村客运优惠条件下的服务与票价义务。农村客运实行公交化并同时享受公交财政补贴和税费优惠时，须执行城市公共汽车服务标准及票价政策 -/
def ruralBusCompliance (busStyle subsidy taxPreference serviceStandard farePolicy : Bool) : Prop :=
  (busStyle = true ∧ subsidy = true ∧ taxPreference = true) →
    serviceStandard = true ∧ farePolicy = true

theorem requiredUrbanBusCompliance (serviceStandard farePolicy : Bool)
    (h : ruralBusCompliance true true true serviceStandard farePolicy) :
    serviceStandard = true ∧ farePolicy = true :=
  h ⟨rfl, rfl, rfl⟩

example : ruralBusCompliance true true true true true := by
  unfold ruralBusCompliance
  decide

example : ¬ ruralBusCompliance true true true true false := by
  unfold ruralBusCompliance
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区道路运输条例»
