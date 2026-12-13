import Std

/- 《山西省体育设施条例》
山西省人民代表大会常务委员会 · 索引公布日 2010-11-26，施行日 2011-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
-/

namespace LocalLaw.«山西省».«本级».«山西省体育设施条例»

/- 原文
第十八条　公共体育设施应当向公众开放，每周正常开放时间不得少于35个小时;在国家全民健身日应当免费向公众开放;在国家法定节假日和学校寒暑假期间，应当适当延长开放时间;对学生、老年人、残疾人、现役军人等予以免费或者优惠。
-/

/- 公共体育设施开放义务。规定正常周开放时间底线及全民健身日免费、法定节假日和学校寒暑假适当延时、指定人群免费或优惠的义务 -/
structure PublicFacilityAccess where
  openToPublic : Prop
  normalWeeklyHours : Nat
  freeOnNationalFitnessDay : Prop
  suitablyExtendsOnStatutoryHolidays : Prop
  suitablyExtendsOnSchoolVacations : Prop
  freeOrDiscountedForEligibleGroups : Prop

def publicFacilityAccessCompliant (plan : PublicFacilityAccess) : Prop :=
  plan.openToPublic ∧ 35 ≤ plan.normalWeeklyHours ∧ plan.freeOnNationalFitnessDay ∧
    plan.suitablyExtendsOnStatutoryHolidays ∧ plan.suitablyExtendsOnSchoolVacations ∧
    plan.freeOrDiscountedForEligibleGroups

theorem thirtyFourHoursInsufficient (plan : PublicFacilityAccess)
    (hours : plan.normalWeeklyHours = 34) : ¬ publicFacilityAccessCompliant plan := by
  intro compliant
  have minimum := compliant.2.1
  rw [hours] at minimum
  exact (by decide : ¬ 35 ≤ 34) minimum

example : publicFacilityAccessCompliant ⟨True, 35, True, True, True, True⟩ := by
  unfold publicFacilityAccessCompliant
  decide

example : ¬ publicFacilityAccessCompliant ⟨True, 40, False, True, True, True⟩ := by
  unfold publicFacilityAccessCompliant
  decide

/- 原文
第十九条　有条件的国家机关、社会团体、企业事业单位可以向公众开放内部的体育设施;向公众开放的，应当采取措施避免发生事故。
学校应当在课余时间和节假日向学生开放体育设施，有条件的可以向公众开放;向公众开放的，县级以上人民政府应当依法为其办理有关责任保险。
-/

/- 学校体育设施开放及责任保险。课余时间和节假日均须向学生开放，向公众开放时须具备条件且由县级以上人民政府依法为学校办理有关责任保险 -/
def schoolFacilityAccessCompliant (openAfterClass openOnHolidays openToPublic
    meetsOpeningConditions governmentArrangedInsurance : Prop) : Prop :=
  openAfterClass ∧ openOnHolidays ∧
    (openToPublic → meetsOpeningConditions ∧ governmentArrangedInsurance)

theorem publicSchoolAccessRequiresInsurance
    {afterClass holidays toPublic conditions insured : Prop}
    (compliant : schoolFacilityAccessCompliant afterClass holidays toPublic conditions insured)
    (publicAccess : toPublic) : insured :=
  (compliant.2.2 publicAccess).2

example : schoolFacilityAccessCompliant True True False False False := by
  unfold schoolFacilityAccessCompliant
  decide

example : ¬ schoolFacilityAccessCompliant True True True True False := by
  unfold schoolFacilityAccessCompliant
  decide

end LocalLaw.«山西省».«本级».«山西省体育设施条例»
