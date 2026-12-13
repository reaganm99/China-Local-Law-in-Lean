import Std

/- 《四平市爱国卫生条例》
四平市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-04-15
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
-/

namespace LocalLaw.«吉林省».«四平市».«四平市爱国卫生条例»

/- 原文
第二十一条　爱国卫生运动实行责任人制度。责任人按照下列规定确定：
（一）市、县（市）区主次干道由市容和环境卫生主管部门负责；
（二）机关、团体、部队、企事业单位以及个体经营者对其管理区域负责；
（三）居民住宅区由物业服务企业负责；没有物业管理的，由所在地街道办事处或乡（镇）人民政府负责；
（四）公园、广场、绿地、道路、桥梁、人行天桥、人行地下通道由管理单位或者市容和环境卫生主管部门负责；
（五）车站、公交站点、停车场、旅游景点、文化娱乐场所、工业区、仓储区等场所，由管理单位或者经营单位负责；
（六）集贸市场由市场主办者或者经营者负责；
（七）举行大型户外活动的，由组织者负责；
（八）施工工地由施工单位负责，待建地块由土地使用权人负责，拆迁工地由拆迁实施主体负责。
按照前款规定无法确定责任人的，由属地人民政府确定。
-/

/- 第一款第三项居民住宅区。有物业管理时由物业服务企业负责，否则由属地街道办事处或乡镇政府负责。 -/
inductive HousingResponsible where
  | propertyCompany | subdistrictOffice | townshipGovernment | other
  deriving DecidableEq

def eligibleHousingResponsible (managed : Bool) : HousingResponsible → Bool
  | .propertyCompany => managed
  | .subdistrictOffice | .townshipGovernment => !managed
  | .other => false

theorem housingResponsibilityFollowsManagement (managed : Bool) :
    eligibleHousingResponsible managed .propertyCompany = managed ∧
    eligibleHousingResponsible managed .subdistrictOffice = !managed ∧
    eligibleHousingResponsible managed .townshipGovernment = !managed := by
  exact ⟨rfl, rfl, rfl⟩

example : eligibleHousingResponsible false .townshipGovernment = true := by decide
example : eligibleHousingResponsible true .subdistrictOffice = false := by decide

/- 原文
第三十三条　爱国卫生监督考核主要采取专业监督与社会监督相结合、定期检查与随机抽查相结合、明查与暗访相结合的方式。
-/

/- 主要监督考核方式。主要方式包括专业与社会监督、定期检查与随机抽查、明查与暗访三组组合。 -/
def allMainAssessmentMethods (professional social regular random announced unannounced :
    Bool) : Bool :=
  (professional && social) && (regular && random) && (announced && unannounced)

theorem finalInspectionPairCompletesMethods (announced unannounced : Bool) :
    allMainAssessmentMethods true true true true announced unannounced =
      (announced && unannounced) := by
  rfl

example : allMainAssessmentMethods true true true true true true = true := by decide
example : allMainAssessmentMethods true true true true true false = false := by decide

/- 原文
第三十四条　有关单位和组织不履行爱国卫生职责和义务或者未达到环境卫生要求的，由爱卫会视情节予以通报批评，并责令限期改正。
-/

/- 限期改正的触发条件。有关单位和组织未履责或未达到环境卫生要求时，由爱卫会责令限期改正。 -/
def correctionOrderTriggered (relevantEntity fulfilledDuties metStandard : Bool) : Bool :=
  relevantEntity && (!fulfilledDuties || !metStandard)

theorem unmetStandardStillTriggersCorrection (metStandard : Bool) :
    correctionOrderTriggered true true metStandard = !metStandard := by
  rfl

example : correctionOrderTriggered true true false = true := by decide
example : correctionOrderTriggered true true true = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市爱国卫生条例»


/- 《四平市爱国卫生条例》
四平市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-04-15
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
-/

namespace LocalLaw.«吉林省».«四平市».«四平市爱国卫生条例».Extra9

/- 原文
第九条　在发生传染病疫情等突发公共卫生事件期间，公民应当遵守政府以及有关部门依法采取的预防控制措施，不得损害他人健康和社会公共利益。
-/

/- 突发公共卫生事件期间遵从措施。事件期间公民须遵从政府及部门依法采取的措施并不得损害他人健康和社会公共利益 -/
def publicHealthEmergencyCompliance (citizen publicHealthEmergencyOngoing lawfulGovernmentMeasure : Bool) : Bool :=
  citizen && publicHealthEmergencyOngoing && lawfulGovernmentMeasure

theorem publicHealthEmergencyComplianceBoundary :
    publicHealthEmergencyCompliance true true true = true ∧ publicHealthEmergencyCompliance true true false = false := by decide

example : publicHealthEmergencyCompliance true true true = true := by decide
example : publicHealthEmergencyCompliance true true false = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市爱国卫生条例».Extra9
