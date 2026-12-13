import Std

/- 《中国（辽宁）自由贸易试验区条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2018-07-25，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
-/

namespace LocalLaw.«辽宁省».«本级».«中国（辽宁）自由贸易试验区条例»

/- 原文
第九条　片区所在市人民政府在片区设立管理机构，由其负责具体实施片区发展规划，决定片区发展的重大问题，统筹推进片区改革试点工作和承担片区的规划、建设、运行与管理等具体事务，并可以结合实际，开展自贸试验区改革创新工作。
-/

/- 片区发展规划与改革试点。片区管理机构具体实施发展规划，统筹改革试点。 -/
inductive AreaDuty where
  | developmentPlan | reformPilot | provincialApproval
  deriving DecidableEq

def areaOfficeDuty (duty : AreaDuty) : Bool :=
  match duty with
  | .developmentPlan | .reformPilot => true
  | .provincialApproval => false

theorem zoneOfficeHasPlanningAndPilotDuties :
    areaOfficeDuty .developmentPlan = true ∧ areaOfficeDuty .reformPilot = true :=
  ⟨rfl, rfl⟩

example : areaOfficeDuty .reformPilot = true := rfl
example : areaOfficeDuty .provincialApproval = false := rfl

/- 原文
第五十二条　自贸试验区应当建立与省、市的企业信用信息平台相对接的自贸试验区企业信用信息数据库及信用公示平台，完善守信激励和失信惩戒机制，建立市场主体信用信息记录、公开、共享制度，实现司法信息、政务信息和商务信息的互通、高效。
-/

/- 企业信用信息平台对接。自贸试验区建立企业信用信息数据库和信用公示平台，并与省、市平台对接。 -/
def creditPlatformLinks (provinceLink cityLink : Bool) : Bool :=
  provinceLink && cityLink

theorem platformRequiresBothLinks (provinceLink cityLink : Bool)
    (linked : creditPlatformLinks provinceLink cityLink = true) :
    provinceLink = true ∧ cityLink = true := by
  cases provinceLink <;> cases cityLink <;>
    simp_all [creditPlatformLinks]

example : creditPlatformLinks true true = true := rfl
example : creditPlatformLinks true false = false := rfl

end LocalLaw.«辽宁省».«本级».«中国（辽宁）自由贸易试验区条例»
