import Std

/- 《白银市爱国卫生条例》
白银市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市爱国卫生条例»

/- 原文
第一条　为了改善城乡卫生环境，预防和控制疾病，提高全民健康水平，加强新时代爱国卫生工作，根据有关法律法规，结合本市实际，制定本条例。
-/

/- 环境和健康目的。改善城乡卫生环境与提高全民健康水平共同纳入立法目的 -/
def environmentAndHealth (improvesUrbanRuralSanitation improvesPublicHealth : Bool) : Bool :=
  improvesUrbanRuralSanitation && improvesPublicHealth

theorem environmentAndHealthApplied (improvesPublicHealth : Bool) :
    environmentAndHealth true improvesPublicHealth = improvesPublicHealth := by
  rfl

example : environmentAndHealth true true = true := by decide
example : environmentAndHealth false true = false := by decide

/- 原文
第三条　爱国卫生工作坚持以人民健康为中心，遵循政府主导、部门负责、全民参与、预防为主、群防群治的原则。
-/

/- 组织原则。组织机制同时纳入政府主导和部门负责 -/
def governancePrinciples (governmentLed departmentsResponsible : Bool) : Bool :=
  governmentLed && departmentsResponsible

theorem governancePrinciplesApplied (departmentsResponsible : Bool) :
    governancePrinciples true departmentsResponsible = departmentsResponsible := by
  rfl

example : governancePrinciples true true = true := by decide
example : governancePrinciples false true = false := by decide

/- 原文
第八条　每年四月是本市爱国卫生月，每月最后一日是本市爱国卫生日。
-/

/- 年度和月度纪念安排。四月为爱国卫生月，各月最后一日为爱国卫生日 -/
def sanitationObservance (month day lastDay : Nat) : Bool × Bool :=
  (month == 4, day == lastDay)

theorem aprilSanitationObservance (lastDay : Nat) :
    sanitationObservance 4 lastDay lastDay = (true, true) := by
  simp [sanitationObservance]

example : sanitationObservance 4 29 30 = (true, false) := by decide
example : sanitationObservance 5 31 31 = (false, true) := by decide

/- 原文
第十五条　市、县（区）人民政府应当制定病媒生物预防控制方案。
前款所称病媒生物，是指能够将病原体由人或者其他动物传播给人的蚊、蝇、蟑螂、鼠以及其他致病生物。
市、县（区）卫生健康主管部门及其他负有爱国卫生工作职责的部门应当根据病媒生物活动规律和密度，采取综合防治措施，适时组织开展病媒生物预防控制活动。
乡（镇）人民政府、街道办事处和村民委员会、社区居民委员会应当组织本辖区单位和个人，开展病媒生物预防控制和孳生地治理活动。
-/

/- 市县政府制定方案。由市政府或县区政府负有制定方案的职责 -/
def planDuty (isCityGovernment isCountyDistrictGovernment : Bool) : Bool :=
  isCityGovernment || isCountyDistrictGovernment

theorem planDutyApplied (isCountyDistrictGovernment : Bool) :
    planDuty false isCountyDistrictGovernment = isCountyDistrictGovernment := by
  rfl

example : planDuty true false = true := by decide
example : planDuty false false = false := by decide

/- 原文
第十七条　国家机关、企业事业单位、社会组织、村民委员会、社区居民委员会等应当落实病媒生物预防控制措施，清理病媒生物孳生地，控制病媒生物密度。
居民应当做好住宅内的病媒生物预防控制。
-/

/- 明示的责任主体。只取明列的组织类别。等字涉及的其他主体范围和具体措施另核。 -/
inductive HygieneBody where
  | stateOrgan | enterprise | publicInstitution | socialOrganization | villageCommittee
  | residentsCommittee | unlisted
  deriving DecidableEq

def expresslyListedBody : HygieneBody → Bool
  | .stateOrgan | .enterprise | .publicInstitution | .socialOrganization
  | .villageCommittee | .residentsCommittee => true
  | .unlisted => false

theorem residentsCommitteeListed : expresslyListedBody .residentsCommittee = true := rfl
example : expresslyListedBody .socialOrganization = true := rfl
example : expresslyListedBody .unlisted = false := rfl

/- 原文
第十九条　在本市行政区域从事病媒生物预防控制服务的机构应当向市卫生健康主管部门备案，由市卫生健康主管部门对其相关备案信息进行公示。
病媒生物预防控制服务机构应当具备相应的资质。
病媒生物预防控制应当符合国家规定的技术标准和操作规程，保障人身安全，避免和减少环境污染。
-/

/- 备案及备案信息公示。服务机构办理备案和市主管部门公示备案信息分别落实 -/
def filingProcedureComplete (institutionFiled cityAuthorityPublished : Bool) : Bool :=
  institutionFiled && cityAuthorityPublished

theorem filingProcedureCompleteApplied (cityAuthorityPublished : Bool) :
    filingProcedureComplete true cityAuthorityPublished = cityAuthorityPublished := by
  rfl

example : filingProcedureComplete true true = true := by decide
example : filingProcedureComplete false true = false := by decide

/- 原文
第二十一条　市、县（区）卫生健康主管部门应当加强对健康教育与健康促进的技术指导、培训和监测评价。
市、县（区）体育主管部门应当健全全民健身公共服务体系，推广普及广播体操、工间操等群众性体育健身活动。
医疗卫生机构应当加强传染病、慢性非传染性疾病等防治知识和技能的培训宣传。
学校、学前教育机构应当按照规定开展学生健康教育，加强心理辅导，执行国家体育锻炼标准，培养学生健康的生活方式和行为习惯。
用人单位应当对从业人员开展职业健康教育。
新闻媒体应当开设健康教育栏目，开展健康知识公益宣传，引导居民养成文明健康绿色环保的生活方式。
-/

/- 用人单位职业健康教育。用人单位对从业人员开展职业健康教育 -/
def occupationalEducationRequired (isEmployer isItsWorker : Bool) : Bool :=
  isEmployer && isItsWorker

theorem occupationalEducationRequiredApplied (isItsWorker : Bool) :
    occupationalEducationRequired true isItsWorker = isItsWorker := by
  rfl

example : occupationalEducationRequired true true = true := by decide
example : occupationalEducationRequired false true = false := by decide

end LocalLaw.«甘肃省».«白银市».«白银市爱国卫生条例»
