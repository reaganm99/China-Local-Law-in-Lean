import Std

/- 《新疆维吾尔自治区信访条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-08-09，施行日 2022-08-09
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区信访条例»

/- 原文
第九条　信访人可以依法委托一至两人作为代理人，代为提出信访事项并参与信访活动。信访代理人代理信访事项的，应当符合法律有关规定，提交授权委托书及本人有效身份证件，并在授权范围内行使代理权。
村民委员会、居民委员会可以设立网上信访代办点，方便群众通过网上信访平台反映诉求，查询信访事项办理情况。
-/

/- 委托代理。代理人数须为一至二人，且代理行为须依法、提交授权委托书及有效身份证件并在授权范围内。 -/
def ValidRepresentation (count : Nat) (lawful mandate validId withinScope : Bool) : Prop :=
  1 ≤ count ∧ count ≤ 2 ∧ lawful = true ∧ mandate = true ∧
    validId = true ∧ withinScope = true

theorem too_many_representatives (count : Nat) (lawful mandate validId withinScope : Bool)
    (h : 3 ≤ count) : ¬ ValidRepresentation count lawful mandate validId withinScope := by
  intro valid
  have upper := valid.2.1
  omega

example : ValidRepresentation 2 true true true true := by unfold ValidRepresentation; decide
example : ¬ ValidRepresentation 1 true true false true := by unfold ValidRepresentation; decide

/- 原文
第十三条　各级机关、单位向信访人出具的告知书和处理、复查、复核意见书等，应当按期送达信访人、填写送达回证并录入信访信息系统。
送达可以采取直接送达、留置送达、电子送达、委托送达、邮寄送达、公告送达等方式。
-/

/- 文书送达。相关文书送达须同时具备按期送达、填写送达回证和录入信访信息系统。 -/
def CompletedDelivery (onTime receiptRecorded systemEntry : Bool) : Bool :=
  onTime && receiptRecorded && systemEntry

theorem delivery_requires_system_entry (onTime receiptRecorded systemEntry : Bool)
    (h : CompletedDelivery onTime receiptRecorded systemEntry = true) : systemEntry = true := by
  cases systemEntry <;> simp_all [CompletedDelivery]

example : CompletedDelivery true true true = true := rfl
example : CompletedDelivery true false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区信访条例»
