import Std

/- 《海东市基层社会治理促进条例》
海东市人民代表大会常务委员会 · 索引公布日 2023-01-16，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
-/

namespace LocalLaw.«青海省».«海东市».«海东市基层社会治理促进条例»

/- 原文
第三条　基层社会治理坚持党委领导、政府负责、社会协同、公众参与的原则，推动政治引领、法治保障、德治教化、自治强基、智治支撑相融合，促进政府治理、社会参与与居民自治的良性互动。
-/

/- 基层社会治理原则中的政府责任与公众参与。基层社会治理坚持政府负责、公众参与等原则。 -/
def reflectsGovernmentAndPublicPrinciples (governmentResponsible publicParticipates : Bool) : Bool :=
  governmentResponsible && publicParticipates

theorem selectedPrinciplesRequirePublicParticipation (governmentResponsible : Bool) : reflectsGovernmentAndPublicPrinciples governmentResponsible false = false := by
  cases governmentResponsible <;> rfl

example : reflectsGovernmentAndPublicPrinciples true true = true := rfl
example : reflectsGovernmentAndPublicPrinciples true false = false := rfl

/- 原文
第十一条　加强市域基层社会治理组织相互之间及其与辖区外的合作交流，促进基层社会治理平台互通、生态环境保护共治、社会公共服务互惠共享、跨区域重大公共突发事件联控等基层社会治理区域协同。
-/

/- 基层治理区域协同的两类事项。合作交流促进基层社会治理平台互通、社会公共服务互惠共享等区域协同。 -/
def achievesPlatformAndServiceCooperation (platformsInterconnected publicServicesMutuallyShared : Bool) : Bool :=
  platformsInterconnected && publicServicesMutuallyShared

theorem selectedCooperationRequiresSharedServices (platformsInterconnected : Bool) : achievesPlatformAndServiceCooperation platformsInterconnected false = false := by
  cases platformsInterconnected <;> rfl

example : achievesPlatformAndServiceCooperation true true = true := rfl
example : achievesPlatformAndServiceCooperation true false = false := rfl

/- 原文
第十七条　县（区）、乡镇人民政府、街道办事处建立健全基层社会治安防控体系，加强辖区内社会风险排查、分析和研判，落实基层社会治安防控措施，为基层社会平安建设提供保障。
县（区）人民政府推动建立由乡镇、街道办事处政法委员、社区专职巡防人员、机关企事业单位内部安保人员、村警、志愿者队伍等组成的联防联控、群防群治体系；支持社区群防群治队伍建设，并结合实际开展业务指导与培训。
县（区）人民法院、人民检察院、公安机关、司法行政等有关部门，以及村（居）法律顾问，应当在司法、执法、普法活动过程中，宣传基层社会治理和平安建设的相关法律知识。
-/

/- 村居法律顾问在普法中的宣传。村居法律顾问应当在普法活动中宣传基层社会治理和平安建设的相关法律知识。 -/
def fulfillsVillageAdviserEducationDuty (duringLegalEducation coversGovernanceAndPeacebuildingLaw : Bool) : Bool :=
  duringLegalEducation && coversGovernanceAndPeacebuildingLaw

theorem educationDutyRequiresRelevantLegalContent (duringLegalEducation : Bool) : fulfillsVillageAdviserEducationDuty duringLegalEducation false = false := by
  cases duringLegalEducation <;> rfl

example : fulfillsVillageAdviserEducationDuty true true = true := rfl
example : fulfillsVillageAdviserEducationDuty true false = false := rfl

/- 原文
第五十条　违反本条例规定，不依法履行基层社会治理责任的单位以及相关责任人，由有权部门依法给予处分。
违反本条例规定，县（区）、乡镇人民政府、街道办事处擅自将职责事项清单范围内的事项转交给村（居）民委员会、社区承担,或者直接给村（居）民委员会、社区安排工作任务,或者将依法由村（居）民委员会、社区协助的工作事项转交村（居）民委员会、社区，但未提供必要工作条件的，由相关部门予以纠正、通报批评；情节较重的，由有权机关对直接负责的主管人员和其他直接责任人员，依法予以处理。
-/

/- 将协助事项转交后由相关部门纠正的情形。县区、乡镇人民政府或街道办事处将依法由村居委会或社区协助的事项转交其承担且未提供必要工作条件的，由相关部门予以纠正、通报批评。 -/
def requiresCorrectionForTransferredAssistance (assistanceTaskTransferred necessaryWorkingConditionsMissing : Bool) : Bool :=
  assistanceTaskTransferred && necessaryWorkingConditionsMissing

theorem correctionRequiresMissingWorkingConditions (assistanceTaskTransferred : Bool) : requiresCorrectionForTransferredAssistance assistanceTaskTransferred false = false := by
  cases assistanceTaskTransferred <;> rfl

example : requiresCorrectionForTransferredAssistance true true = true := rfl
example : requiresCorrectionForTransferredAssistance true false = false := rfl

end LocalLaw.«青海省».«海东市».«海东市基层社会治理促进条例»
