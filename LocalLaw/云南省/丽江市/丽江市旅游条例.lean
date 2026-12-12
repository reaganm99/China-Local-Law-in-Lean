import Std

/-!
《丽江市旅游条例》 · 2021年12月28日通过，2022年1月17日云南省人大常委会批准，2022年1月25日公布
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3

第24条　旅行社组织、接待旅游者不得指定具体购物场所。经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的，可以安排自愿购物。

适用于旅行社组织、接待旅游者。是否协商一致、由旅游者提出要求、影响其他旅游者行程，均由外部核定。
-/

namespace LocalLaw.«云南省».«丽江市».«旅游»

/- 原文 · 第二十四条（全文）
第二十四条
旅行社组织、接待旅游者，不得指定具体购物场所。经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的，可以安排旅游者自愿购物。
-/
def compliesWithVenueRule (designatesSpecificVenue : Bool) : Prop :=
  designatesSpecificVenue = false

def mayArrangeVoluntaryShopping (agreed requested affectsOtherItineraries : Bool) : Prop :=
  (agreed = true ∨ requested = true) ∧ affectsOtherItineraries = false

theorem itinerary_impact_precludes_voluntary_shopping (agreed requested : Bool) :
    ¬ mayArrangeVoluntaryShopping agreed requested true := by
  intro permitted
  cases permitted.2

example : compliesWithVenueRule false := by unfold compliesWithVenueRule; decide
example : ¬ compliesWithVenueRule true := by unfold compliesWithVenueRule; decide
example : mayArrangeVoluntaryShopping true false false := by unfold mayArrangeVoluntaryShopping; decide
example : mayArrangeVoluntaryShopping false true false := by unfold mayArrangeVoluntaryShopping; decide
example : ¬ mayArrangeVoluntaryShopping false false false := by unfold mayArrangeVoluntaryShopping; decide
example : ¬ mayArrangeVoluntaryShopping false true true := by unfold mayArrangeVoluntaryShopping; decide

end LocalLaw.«云南省».«丽江市».«旅游»
