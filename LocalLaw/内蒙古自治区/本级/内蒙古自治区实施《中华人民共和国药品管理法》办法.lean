import Std

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-09-23，施行日 2020-09-23
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国药品管理法》办法»

/- 原文
第七条　自治区鼓励举报药品研制、生产、经营和使用中的违法行为，受理举报部门应当公布举报电话，对举报属实者根据有关规定给予奖励。
-/

/- 举报受理与奖励。受理举报的部门应公布举报电话。举报属实的，依有关规定给予奖励。 -/
def reportingDutiesMet (receivesReports hotlinePublished verifiedReport rewardGiven : Bool) : Bool :=
  (!receivesReports || hotlinePublished) && (!verifiedReport || rewardGiven)

theorem unpublished_hotline_fails_duty (verifiedReport rewardGiven : Bool) :
    reportingDutiesMet true false verifiedReport rewardGiven = false := by
  rfl

example : reportingDutiesMet true true true true = true := by decide
example : reportingDutiesMet true true true false = false := by decide

/- 原文
第二十七条　举办药品交易会，举办者应当向所在地盟行政公署、设区的市人民政府药品监督管理部门登记备案。
-/

/- 交易会备案管辖。举办者应向所在地盟行政公署或设区的市人民政府药品监督管理部门登记备案。 -/
inductive FilingOffice where
  | leagueAdministrativeOffice
  | districtCityRegulator
  | other

def venueFilingMet (localOffice filed : Bool) (office : FilingOffice) : Bool :=
  localOffice && filed && (match office with
    | .leagueAdministrativeOffice | .districtCityRegulator => true
    | .other => false)

theorem nonlocal_filing_fails (filed : Bool) (office : FilingOffice) :
    venueFilingMet false filed office = false := by
  rfl

example : venueFilingMet true true .districtCityRegulator = true := by decide
example : venueFilingMet true true .other = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国药品管理法》办法»
