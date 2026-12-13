import Std

/- 《深圳市学校安全管理条例》
深圳市人民代表大会常务委员会 · 索引公布日 2014-12-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市学校安全管理条例»

/- 原文
第十五条　学校周边区域在国家规定的安全距离内禁止建设、设置、放置有毒、有害、易燃、易爆、高压电以及其他危险设施、设备、物品。
学校周边区域废水、废气、工业固体废物、各类噪音、放射性物质等污染物的排放应当符合国家和地方标准。
-/

/- 学校周边污染物排放标准（第二款）。学校周边污染物的排放须同时符合国家和地方标准。 -/
def schoolVicinityDischargeCompliant (nationalStandard localStandard : Bool) : Bool :=
  nationalStandard && localStandard

theorem national_standard_alone_is_insufficient :
    schoolVicinityDischargeCompliant true false = false := by decide

example : schoolVicinityDischargeCompliant true true = true := by decide
example : schoolVicinityDischargeCompliant false true = false := by decide

/- 原文
第四十六条　市教育部门应当统一制定教学实验安全操作规程。学校应当将教学实验安全操作规程张贴在实验室显著位置。
实验课教师应当在课前向学生说明操作规程和注意事项，并指导学生安全操作。学生在实验过程中应当遵守操作规程。
-/

/- 教学实验规程的制定、张贴和遵守义务。市教育部门统一制定规程，学校在实验室显著位置张贴，教师课前说明规程和注意事项并指导，学生在实验中遵守规程。 -/
structure ExperimentRuleDuties where
  cityIssuedUniformRules : Bool
  schoolPostedProminentlyInLab : Bool
  teacherExplainedRulesAndPrecautionsBeforeClass : Bool
  teacherProvidedSafetyGuidance : Bool
  studentsFollowedRulesDuringExperiment : Bool

def experimentRuleDutiesMet (duties : ExperimentRuleDuties) : Bool :=
  duties.cityIssuedUniformRules && duties.schoolPostedProminentlyInLab &&
    duties.teacherExplainedRulesAndPrecautionsBeforeClass &&
    duties.teacherProvidedSafetyGuidance && duties.studentsFollowedRulesDuringExperiment

theorem posting_in_a_prominent_location_is_required :
    experimentRuleDutiesMet ⟨true, false, true, true, true⟩ = false := by decide

example : experimentRuleDutiesMet ⟨true, true, true, true, true⟩ = true := by decide
example : experimentRuleDutiesMet ⟨true, true, false, true, true⟩ = false := by decide

/- 原文
第五十二条　气象灾害预警信号在学生上学或者放学途中生效的，校车驾驶员和随车照管人员应当将学生接载到学校暂避，但路面交通或者沿途安全情况不允许的，应当就近寻找安全场所暂避，并负责保护。
-/

/- 学生通学途中气象预警的暂避地点及保护责任。驾驶员和随车照管人员在交通及沿途安全条件允许时接载学生到校暂避，否则就近寻找安全场所暂避并负责保护。 -/
inductive WeatherShelterDuty where
  | inapplicable | takeStudentsToSchool | findNearbySafePlaceAndProtect
  deriving DecidableEq

def weatherShelterDuty
    (warningTakesEffectOnSchoolTrip trafficAllows routeIsSafe : Bool) : WeatherShelterDuty :=
  if warningTakesEffectOnSchoolTrip then
    if trafficAllows && routeIsSafe then .takeStudentsToSchool
    else .findNearbySafePlaceAndProtect
  else .inapplicable

theorem unsafe_trip_requires_nearby_shelter_and_protection :
    weatherShelterDuty true true false = .findNearbySafePlaceAndProtect := by decide

example : weatherShelterDuty true true true = .takeStudentsToSchool := by decide
example : weatherShelterDuty true false true = .findNearbySafePlaceAndProtect := by decide
example : weatherShelterDuty false false false = .inapplicable := by decide

end LocalLaw.«广东省».«深圳市».«深圳市学校安全管理条例»
