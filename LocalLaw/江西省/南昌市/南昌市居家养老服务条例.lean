import Std

/- 《南昌市居家养老服务条例》
南昌市人民代表大会常务委员会 · 索引公布日 2019-12-10，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市居家养老服务条例»

/- 原文
第一条　为了促进居家养老服务社会化发展，满足居家老年人的养老服务需求，提高老年人的生活质量，根据《中华人民共和国老年人权益保障法》《江西省实施\<中华人民共和国老年人权益保障法\>办法》等法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。条例旨在促进居家养老服务社会化，满足服务需求并提高生活质量 -/
def homeCarePurpose (socializesServices meetsHomeCareNeeds improvesQualityOfLife : Bool) : Bool :=
  socializesServices && meetsHomeCareNeeds && improvesQualityOfLife
theorem homeCarePurposeCriterion : homeCarePurpose false true true = false := by
  decide
example : homeCarePurpose true true true = true := by decide
example : homeCarePurpose false true true = false := by decide

/- 原文
第十六条　居家养老服务设施用房应当满足通风、采光、消防安全等条件，其功能配置应当符合国家和省有关标准；没有配置电梯的，所在楼层不得高于三层。
-/

/- 养老设施楼层限制。没有配置电梯的用房所在楼层不得高于三层 -/
def homeCareFloor (elevator : Bool) (floor : Nat) : Bool :=
  elevator || decide (floor ≤ 3)
theorem homeCareFloorCriterion (floor : Nat) : homeCareFloor false floor = true ↔ floor ≤ 3 := by
  simp [homeCareFloor]
example : homeCareFloor false 3 = true := by decide
example : homeCareFloor false 4 = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市居家养老服务条例»
