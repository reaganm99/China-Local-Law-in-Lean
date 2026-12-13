import Std

/- 《山南市城乡绿化条例》
山南市人民代表大会常务委员会 · 索引公布日 2020-06-11，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
-/

namespace LocalLaw.«西藏自治区».«山南市».«山南市城乡绿化条例»

/- 原文
第一条　为了加强本市绿化工作，保护和改善生态环境，推动生态文明建设，根据《中华人民共和国森林法》《中华人民共和国防沙治沙法》《城市绿化条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的环境与生态文明。综合检验保护环境、改善环境和推动生态文明建设三项目标。 -/
def article1EnvironmentalGoals (protects improves advances : Bool) : Bool :=
  protects && improves && advances

theorem noImprovementMeansIncomplete (protects advances : Bool) :
    article1EnvironmentalGoals protects false advances = false := by
  cases protects <;> rfl

example : article1EnvironmentalGoals true true true = true := rfl
example : article1EnvironmentalGoals false true true = false := rfl

/- 原文
第三条　绿化工作坚持生态优先、绿色发展，以人为本、因地制宜，科学规划、城乡统筹，政府组织、全民参与的原则，鼓励社会力量参与绿化事业，加强绿化养护和管理，提高绿化科技水平，促进绿化事业可持续发展。
-/

/- 绿化工作组织与参与原则。组织与参与原则同时要求政府组织和全民参与。 -/
def article3OrganizationAndParticipation (governmentOrganizes publicParticipates : Bool) : Bool :=
  governmentOrganizes && publicParticipates

theorem governmentAloneDoesNotSuffice :
    article3OrganizationAndParticipation true false = false := rfl

example : article3OrganizationAndParticipation true true = true := rfl
example : article3OrganizationAndParticipation false true = false := rfl

/- 原文
第三十三条　市、县（区）人民政府绿化相关部门应当建立有害生物预警、预防控制体系，编制有害生物灾害事件应急预案，做好绿化植物的防疫和有害生物的监测、预报和防治工作，保证生态安全。
-/

/- 应急预案编制的行政主体。识别负有编制该类应急预案义务的市、县（区）人民政府绿化相关部门。 -/
def article33PlanningDuty (cityLevel countyOrDistrictLevel greeningDepartment : Bool) : Bool :=
  (cityLevel || countyOrDistrictLevel) && greeningDepartment

theorem bothGovernmentLevelsCanOwePlanning :
    article33PlanningDuty true false true = true ∧
    article33PlanningDuty false true true = true := by decide

example : article33PlanningDuty false true true = true := rfl
example : article33PlanningDuty true false false = false := rfl

end LocalLaw.«西藏自治区».«山南市».«山南市城乡绿化条例»
