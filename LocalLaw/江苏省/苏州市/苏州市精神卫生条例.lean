import Std

/- 《苏州市精神卫生条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-01-19，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市精神卫生条例»

/- 原文
第十三条　市、县级市（区）人民政府应当根据精神卫生服务资源、人口数量等因素，设置公立精神卫生专科医疗机构。
-/

/- 公立精神卫生专科医疗机构的设置依据。市、县级市（区）人民政府设置公立精神卫生专科医疗机构时应考虑精神卫生服务资源、人口数量等因素。 -/
def considersStatedPlanningFactors (considersResources considersPopulation : Bool) : Bool :=
  considersResources && considersPopulation

theorem planningRequiresBothStatedFactors (resources population : Bool) :
    considersStatedPlanningFactors resources population = true →
      resources = true ∧ population = true := by
  cases resources <;> cases population <;> decide

example : considersStatedPlanningFactors true true = true := by decide
example : considersStatedPlanningFactors false true = false := by decide

/- 原文
第二十四条　镇人民政府、街道办事处和有条件的村民委员会、居民委员会应当提供符合心理健康服务要求的场所，配备心理辅导人员或者社会工作者，协调组织志愿者，为有需求的居民提供心理健康宣传教育、心理咨询等服务。
-/

/- 基层向有需求居民提供心理健康公共服务。镇政府、街道办事处及有条件的村民委员会、居民委员会负责提供场所、配备心理辅导人员或者社会工作者、协调志愿者并提供相关服务。 -/
def providesResidentServices (hasSuitableVenue hasCounselor hasSocialWorker
    coordinatesVolunteers servesResidentsInNeed : Bool) : Bool :=
  hasSuitableVenue && (hasCounselor || hasSocialWorker) &&
    coordinatesVolunteers && servesResidentsInNeed

theorem staffAlternativesForResidentServices (counselor socialWorker : Bool) :
    providesResidentServices true counselor socialWorker true true = true ↔
      counselor = true ∨ socialWorker = true := by
  cases counselor <;> cases socialWorker <;> decide

example : providesResidentServices true false true true true = true := by decide
example : providesResidentServices true false false true true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市精神卫生条例»


/- 《苏州市精神卫生条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-01-19，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市精神卫生条例».Extra11

/- 原文
第十一条　本市建立健全以精神卫生专科医疗机构和精神卫生防治技术管理机构为主体，设置精神科门诊或者心理门诊的综合性医疗机构为辅助，社区卫生服务机构、社区康复机构、托养服务机构和心理咨询机构等为依托的精神卫生服务体系。
-/

/- 全文。精神卫生服务体系设专业主体、综合医疗辅助及基层服务依托。 -/
def mentalHealthSystem11 (specialistAndTechnicalCore outpatientAuxiliary communityAndCounselingSupport : Bool) : Bool := specialistAndTechnicalCore && outpatientAuxiliary && communityAndCounselingSupport
theorem mentalHealthSystem11Positive : mentalHealthSystem11 true true true = true := rfl
example : mentalHealthSystem11 true true true = true := rfl
example : mentalHealthSystem11 true true false = false := rfl

/- 原文
第三十二条　精神卫生医疗机构不得违背本人意志进行确定其是否患有精神障碍的医学检查，但法律另有规定的除外。
精神卫生医疗机构对精神障碍进行诊断，应当以精神健康状况为依据，由精神科执业医师进行诊断。
-/

/- 权益及人员资格。除法律另有规定，禁止违背意志进行精神障碍认定检查，诊断须由精神科执业医师作出。 -/
def involuntaryAssessmentBan32 (mentalHealthInstitution evaluationForMentalDisorder againstWill legalException : Bool) : Bool := mentalHealthInstitution && evaluationForMentalDisorder && againstWill && !legalException
theorem involuntaryAssessmentBan32Positive : involuntaryAssessmentBan32 true true true false = true := rfl
example : involuntaryAssessmentBan32 true true true false = true := rfl
example : involuntaryAssessmentBan32 true true true true = false := rfl

/- 原文
第三十六条　精神障碍患者为《中华人民共和国传染病防治法》规定的传染病病人、病原携带者和疑似传染病病人的，精神卫生医疗机构应当会同具备相应救治能力的医疗机构，根据患者精神症状、传染病病情等进行综合救治。必要时，转诊至具备相应救治能力的医疗机构诊治。
-/

/- 转诊行政条件。符合传染病法定条件且有必要的精神障碍患者转至具备能力机构。 -/
def qualifiedReferral36 (statutoryInfectiousCase mentalHealthPatient clinicallyNecessary qualifiedReceivingInstitution : Bool) : Bool := statutoryInfectiousCase && mentalHealthPatient && clinicallyNecessary && qualifiedReceivingInstitution
theorem qualifiedReferral36Positive : qualifiedReferral36 true true true true = true := rfl
example : qualifiedReferral36 true true true true = true := rfl
example : qualifiedReferral36 true true true false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市精神卫生条例».Extra11
