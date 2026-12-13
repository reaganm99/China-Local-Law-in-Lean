import Std

/- 《贵阳市推进全民健身规定》
贵阳市人民代表大会常务委员会 · 索引公布日 2022-04-02，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市推进全民健身规定»

/- 原文
第十二条　机关、人民团体、学校以外的事业单位利用财政资金建设的体育设施，逐步向社会开放。
-/

/- 全文。用财政资金建设的机关团体学校以外事业单位体育设施逐步开放。 -/
def publicSportsFacilityAccess12 (publicInstitution governmentAgency massOrganization school fiscalFunding sportsFacility : Bool) : Bool := publicInstitution && !governmentAgency && !massOrganization && !school && fiscalFunding && sportsFacility
theorem publicSportsFacilityAccess12Positive : publicSportsFacilityAccess12 true false false false true true = true := rfl
example : publicSportsFacilityAccess12 true false false false true true = true := rfl
example : publicSportsFacilityAccess12 true false false false false true = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市推进全民健身规定»
