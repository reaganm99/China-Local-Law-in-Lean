import Std

/- 《广西壮族自治区科学技术普及条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2005-07-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区科学技术普及条例»

/- 原文
第十四条　科技馆、博物馆、群众艺术馆、文化馆（站）、图书馆（站）、青少年宫、动物园、植物园、自然保护区等各类公益场所和青少年科技教育基地，应当开展面向社会的科普活动。
政府财政投资建设的科普场馆应当常年向公众开放，对青少年实行优惠或者免费开放。
科研开发机构、高等院校和企业、科学类社会团体的实验室、科研设施或者陈列室，在不影响科研、教学和生产的前提下有组织地向社会开放，供公众参观学习。
-/

/- 第二款关于政府财政投资建设的科普场馆开放。场馆需要常年向公众开放，并对青少年提供优惠或免费开放。 -/
def publiclyFundedVenueOpeningCompliant
    (openYearRound youthDiscount youthFree : Bool) : Bool :=
  openYearRound && (youthDiscount || youthFree)

theorem freeYouthAdmissionAloneInsufficient (youthDiscount : Bool) :
    publiclyFundedVenueOpeningCompliant false youthDiscount true = false := by
  rfl

example : publiclyFundedVenueOpeningCompliant true true false = true := by decide
example : publiclyFundedVenueOpeningCompliant true false true = true := by decide
example : publiclyFundedVenueOpeningCompliant true false false = false := by decide

/- 原文
第十六条　任何单位和个人不得非法侵占、破坏科普场馆、设施。
由政府财政投资建设的科普场馆、设施不得擅自拆除或者改作商业经营以及其他非科普活动用途。确需拆除的，应当及时在原址重新建设。易址重建的，应当先建后拆或者拆建同时进行。重建的科普场馆、设施的规模和标准不得低于原有的规模和标准。
-/

/- 第二款关于政府财政投资建设的科普场馆、设施确需拆除后易址重建。先建后拆或拆建同时进行，且重建的规模和标准分别不低于原有水平。以三个命题表示该款的顺序、规模和标准要求。 -/
inductive RelocationOrder where
  | buildFirst
  | concurrent
  | demolishFirst

def relocatedFacilityRebuildingCompliant
    (order : RelocationOrder) (scalePreserved standardPreserved : Prop) : Prop :=
  (order = .buildFirst ∨ order = .concurrent) ∧ scalePreserved ∧ standardPreserved

theorem relocationAfterDemolitionFails (scale standard : Prop) :
    ¬ relocatedFacilityRebuildingCompliant .demolishFirst scale standard := by
  intro h
  rcases h.1 with hOrder | hOrder <;> cases hOrder

example : relocatedFacilityRebuildingCompliant .buildFirst True True :=
  ⟨Or.inl rfl, trivial, trivial⟩
example : relocatedFacilityRebuildingCompliant .concurrent True True :=
  ⟨Or.inr rfl, trivial, trivial⟩
example : ¬ relocatedFacilityRebuildingCompliant .concurrent True False := by
  intro h
  exact h.2.2

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区科学技术普及条例»
