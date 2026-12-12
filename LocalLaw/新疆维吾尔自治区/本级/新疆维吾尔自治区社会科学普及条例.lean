import Std

/- 《新疆维吾尔自治区社会科学普及条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2021-03-25，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区社会科学普及条例»

/- 原文
第二十九条　县级以上人民政府应当将社会科学普及公共场馆、设施的建设纳入国土空间规划，加强对现有社会科学普及公共场馆、设施的利用、维修和改造。
政府投资建设的社会科学普及公共场馆、设施应当免费开放，不得擅自拆除或者改变用途。鼓励有条件的单位向公众开放其社会科学普及场馆和设施。
鼓励、支持社会组织和个人建设社会科学普及场馆、设施，开展公益性社会科学普及活动。
-/

/- 第二款政府投资场馆和设施。政府投资建设的社会科学普及公共场馆或设施应当免费开放，拆除和改变用途须经授权。 -/
def venueAccessCompliant
    (governmentFunded publicScienceVenueOrFacility freeAccess demolished useChanged authorized : Bool) : Bool :=
  !(governmentFunded && publicScienceVenueOrFacility) ||
    (freeAccess && (!(demolished || useChanged) || authorized))

theorem government_funded_venue_requires_free_access_and_authorization
    (freeAccess demolished useChanged authorized : Bool) :
    venueAccessCompliant true true freeAccess demolished useChanged authorized =
      (freeAccess && (!(demolished || useChanged) || authorized)) := rfl

example : venueAccessCompliant true true true false true true = true := by decide
example : venueAccessCompliant true true true true false false = false := by decide
example : venueAccessCompliant true true false false false true = false := by decide

/- 原文
第三十七条　鼓励和支持公民、法人和其他组织对社会科学普及事业进行捐赠。
任何单位和个人不得侵占、截留、克扣、挪用社会科学普及经费以及公民、法人和其他组织资助、捐赠用于社会科学普及事业的款物。
对捐赠款物用于社会科学普及事业或者投资建设社会科学普及场馆、设施的，依法享受有关优惠政策。
-/

/- 第三款优惠政策适用条件。捐赠款物用于社会科学普及事业，或者投资建设社会科学普及场馆、设施的，依法享受有关优惠政策。 -/
def qualifiesForPreferentialPolicy (donationUsedForPublicScience facilityConstructionInvestment : Bool) : Bool :=
  donationUsedForPublicScience || facilityConstructionInvestment

theorem either_qualifying_use_triggers_preferential_policy
    (donationUsedForPublicScience facilityConstructionInvestment : Bool) :
    qualifiesForPreferentialPolicy donationUsedForPublicScience facilityConstructionInvestment = true ↔
      donationUsedForPublicScience = true ∨ facilityConstructionInvestment = true := by
  cases donationUsedForPublicScience <;> cases facilityConstructionInvestment <;> decide

example : qualifiesForPreferentialPolicy true false = true := by decide
example : qualifiesForPreferentialPolicy false true = true := by decide
example : qualifiesForPreferentialPolicy false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区社会科学普及条例»
