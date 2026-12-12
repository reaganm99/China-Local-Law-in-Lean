import Std

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-06-03，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国就业促进法》办法»

/- 原文
第十八条　县级以上人民政府应当结合本地主导产业和特色产业的发展，建设创业孵化基地、创业园区，为创业人员提供创业条件。对初次创业人员进入创业孵化基地、创业园区从事生产、经营活动的，在场地租赁、管理费用等方面给予减免收费的政策扶持。
-/

/- 初次创业人员减免收费。初次创业人员进入创业孵化基地或创业园区从事生产、经营活动的，给予场地租赁、管理费用等方面的减免收费政策扶持。 -/
def eligibleForFeeRelief
    (firstTime incuBase startupPark production business : Bool) : Bool :=
  firstTime && (incuBase || startupPark) && (production || business)

theorem firstTimeBusinessInIncubatorQualifies :
    eligibleForFeeRelief true true false false true = true := rfl

example : eligibleForFeeRelief true false true true false = true := rfl
example : eligibleForFeeRelief false false true true false = false := rfl
example : eligibleForFeeRelief true true false false false = false := rfl

/- 原文
第五十二条　法定劳动年龄内的城镇居民家庭成员均处于失业状态的，可以向住所地乡镇（街道）、村（社区）申请就业援助；经确认属实的，住所地乡镇（街道）、村（社区）应当在三个工作日内为该家庭中至少一人提供适合的就业岗位。
-/

/- 城镇零就业家庭援助。法定劳动年龄内成员均失业的城镇居民家庭可在住所地申请；经确认属实后，应在三个工作日内向该家庭至少一人提供适合的岗位。 -/
def mayApplyForHouseholdAid (urbanHousehold allWorkingAgeMembersUnemployed : Bool) : Bool :=
  urbanHousehold && allWorkingAgeMembersUnemployed

def confirmedAidProvidedInTime (confirmed : Bool) (workdays suitableOfferRecipients : Nat) : Bool :=
  confirmed && decide (workdays ≤ 3) && decide (1 ≤ suitableOfferRecipients)

theorem thirdWorkdayAndOneRecipientSuffice :
    confirmedAidProvidedInTime true 3 1 = true := rfl

example : confirmedAidProvidedInTime true 4 1 = false := rfl
example : confirmedAidProvidedInTime true 3 0 = false := rfl
example : mayApplyForHouseholdAid true true = true := rfl
example : mayApplyForHouseholdAid true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国就业促进法》办法»
