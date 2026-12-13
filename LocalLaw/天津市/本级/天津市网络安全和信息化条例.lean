import Std

/- 《天津市网络安全和信息化条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-03-27，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
-/

namespace LocalLaw.«天津市».«天津市网络安全和信息化条例»

/- 原文
第二十四条　利用网络处理个人信息应当遵循合法、正当、必要和诚信原则，不得通过误导、欺诈、胁迫等方式处理个人信息。
处理个人信息应当具有明确、合理的目的，并应当与处理目的直接相关，采取对个人权益影响最小的方式。收集个人信息，应当限于实现处理目的的最小范围，不得过度收集个人信息。
除法律、行政法规另有规定外，处理个人信息应当取得个人同意。法律、行政法规规定处理个人信息应当取得个人单独同意或者书面同意的，从其规定。
-/

/- 利用网络处理个人信息的同意要求。分别建模一般同意、单独同意、书面同意及法律或行政法规另定免同意的情形。 -/
inductive ConsentRequirement where
  | ordinary
  | separate
  | written
  | exempt

def consentSatisfied (requirement : ConsentRequirement)
    (ordinary separate written : Bool) : Bool :=
  match requirement with
  | .ordinary => ordinary
  | .separate => separate
  | .written => written
  | .exempt => true

theorem writtenRequirementDependsOnWrittenConsent (ordinary separate written : Bool) :
    consentSatisfied .written ordinary separate written = written := by
  rfl

example : consentSatisfied .written false false true = true := by decide
example : consentSatisfied .written true true false = false := by decide
example : consentSatisfied .exempt false false false = true := by decide

/- 原文
第四十九条　本市建立网络安全和信息化专家咨询制度。网络安全和信息化的重大决策、规划编制、标准制定、重大项目建设，应当经过专家论证或者听取专家咨询意见。
-/

/- 网络安全和信息化专家咨询程序。对重大决策、规划编制、标准制定或重大项目建设，可以通过专家论证或听取专家咨询意见满足本条程序。 -/
def expertProcedureSatisfied (majorDecision planning standards majorProject reviewed consulted : Bool) : Bool :=
  !(majorDecision || planning || standards || majorProject) || reviewed || consulted

theorem consultationSufficesWithoutExpertReview
    (majorDecision standards majorProject consulted : Bool) :
    expertProcedureSatisfied majorDecision true standards majorProject false consulted = consulted := by
  cases majorDecision <;> rfl

example : expertProcedureSatisfied false false true false false true = true := by decide
example : expertProcedureSatisfied false false true false false false = false := by decide

end LocalLaw.«天津市».«天津市网络安全和信息化条例»


/- 《天津市网络安全和信息化条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-03-27，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
-/

namespace LocalLaw.«天津市».«本级».«天津市网络安全和信息化条例».Extra3

/- 原文
第三条　本市网络安全和信息化工作坚持中国共产党的领导，贯彻总体国家安全观，坚持网络安全与信息化发展并重，遵循统筹规划、融合创新、开放共享、保障安全、赋能发展的原则，提升网络安全保护能力和信息化发展水平。
-/

/- 网络安全与信息化统筹原则。坚持党领导，统筹规划、融合创新、开放共享、保障安全及赋能发展 -/
def networkInformationPlanningPrinciples (partyLeadership securityAndDevelopment integratedPlanning openSharing safetySafeguard : Bool) : Bool :=
  partyLeadership && securityAndDevelopment && integratedPlanning && openSharing && safetySafeguard

theorem networkInformationPlanningPrinciplesBoundary :
    networkInformationPlanningPrinciples true true true true true = true ∧ networkInformationPlanningPrinciples true true true true false = false := by decide

example : networkInformationPlanningPrinciples true true true true true = true := by decide
example : networkInformationPlanningPrinciples true true true true false = false := by decide

/- 原文
第四条　市和区人民政府应当将网络安全和信息化工作纳入国民经济和社会发展规划，制定并组织实施网络安全和信息化发展政策措施。
-/

/- 市区网络安全信息化规划。列入经济社会发展规划，制定组织实施有关政策 -/
def governmentNetworkInformatizationPlanning (cityOrDistrictGovernment includedInEconomicSocialPlan developsAndImplementsPolicy : Bool) : Bool :=
  cityOrDistrictGovernment && includedInEconomicSocialPlan && developsAndImplementsPolicy

theorem governmentNetworkInformatizationPlanningBoundary :
    governmentNetworkInformatizationPlanning true true true = true ∧ governmentNetworkInformatizationPlanning true true false = false := by decide

example : governmentNetworkInformatizationPlanning true true true = true := by decide
example : governmentNetworkInformatizationPlanning true true false = false := by decide

/- 原文
第七条　本市加强与北京市、河北省在信息化发展领域的合作，在网络互通、资源共享、服务协同等方面开展协同联动，加强网络安全和工业互联网等重点产业链分工协作，优化区域产业布局，以信息化、数智化赋能区域高质量发展。
-/

/- 京津冀信息化区域联动。与北京河北加强网络资源服务合作和重点产业分工 -/
def regionalDigitalCooperation (beijingPartner hebeiPartner regionalInformationCooperation resourceOrServiceCoordination : Bool) : Bool :=
  (beijingPartner || hebeiPartner) && regionalInformationCooperation && resourceOrServiceCoordination

theorem regionalDigitalCooperationBoundary :
    regionalDigitalCooperation true true true true = true ∧ regionalDigitalCooperation true true true false = false := by decide

example : regionalDigitalCooperation true true true true = true := by decide
example : regionalDigitalCooperation true true true false = false := by decide

/- 原文
第十条　本市建立健全网络安全保障工作体系，加强网络安全风险防范、监测预警、应急处置等工作，防范和处置网络安全风险，提升网络安全保护能力，保障网络、关键信息基础设施、重要信息基础设施和数据的安全。
-/

/- 网络安全治理职责。建立网络安全保障体系，开展风险防范监测预警和应急处置 -/
def networkRiskGovernanceDuties (securityGovernanceFramework riskPrevention monitoringAndWarning incidentResponse : Bool) : Bool :=
  securityGovernanceFramework && riskPrevention && monitoringAndWarning && incidentResponse

theorem networkRiskGovernanceDutiesBoundary :
    networkRiskGovernanceDuties true true true true = true ∧ networkRiskGovernanceDuties true true true false = false := by decide

example : networkRiskGovernanceDuties true true true true = true := by decide
example : networkRiskGovernanceDuties true true true false = false := by decide

/- 原文
第十九条　本市推进网络安全社会化服务体系建设，鼓励有关企业、机构依法开展网络安全认证、检测和风险评估等安全服务，提高网络安全保护水平。
-/

/- 社会化安全服务鼓励。鼓励机构企业依法开展网络安全认证、检测和风险评估 -/
def lawfulNetworkSecurityServices (enterprise institution lawfulService certification defensiveAssessment riskEvaluation : Bool) : Bool :=
  (enterprise || institution) && lawfulService && (certification || defensiveAssessment || riskEvaluation)

theorem lawfulNetworkSecurityServicesBoundary :
    lawfulNetworkSecurityServices true true true true true true = true ∧ lawfulNetworkSecurityServices true true false true true true = false := by decide

example : lawfulNetworkSecurityServices true true true true true true = true := by decide
example : lawfulNetworkSecurityServices true true false true true true = false := by decide

/- 原文
第二十条　本市加强网络信息安全保障，依法规范网络数据处理活动，强化个人信息保护和网络信息内容管理，深化网络生态治理。
-/

/- 网络数据依法治理和个资保护。加强安全保障、规范数据处理及个人信息保护 -/
def lawfulDataAndPersonalInformationGovernance (municipalOnlineGovernance lawfulDataProcessing personalInformationProtection : Bool) : Bool :=
  municipalOnlineGovernance && lawfulDataProcessing && personalInformationProtection

theorem lawfulDataAndPersonalInformationGovernanceBoundary :
    lawfulDataAndPersonalInformationGovernance true true true = true ∧ lawfulDataAndPersonalInformationGovernance true true false = false := by decide

example : lawfulDataAndPersonalInformationGovernance true true true = true := by decide
example : lawfulDataAndPersonalInformationGovernance true true false = false := by decide

/- 原文
第二十七条　本市深化网络信息内容生态治理，依法处置违法信息和不良信息，规范网络传播秩序，营造清朗网络空间。
-/

/- 网络有害信息的依法治理职责。对违法及不良信息依法处置、规范网络传播秩序 -/
def onlineInformationContentGovernance (onlineInformation illegalContent harmfulContent lawfulHandling : Bool) : Bool :=
  onlineInformation && (illegalContent || harmfulContent) && lawfulHandling

theorem onlineInformationContentGovernanceBoundary :
    onlineInformationContentGovernance true true true true = true ∧ onlineInformationContentGovernance true true true false = false := by decide

example : onlineInformationContentGovernance true true true true = true := by decide
example : onlineInformationContentGovernance true true true false = false := by decide

/- 原文
第三十条　本市推进信息化发展，以数字化、智能化转型升级为重点，推动信息技术在农业、制造业、服务业以及政务服务、社会民生等领域的应用场景建设和融合创新，培育壮大信息产业和数字经济，发挥信息化对经济社会发展的驱动引领作用，因地制宜发展新质生产力。
-/

/- 信息化数字转型的适用领域。推进农业制造服务政务民生等数字转型和创新 -/
def digitizationDevelopmentPolicy (digitizationProgram agriculture manufacturing services publicAdministration communityServices : Bool) : Bool :=
  digitizationProgram && (agriculture || manufacturing || services || publicAdministration || communityServices)

theorem digitizationDevelopmentPolicyBoundary :
    digitizationDevelopmentPolicy true true true true true true = true ∧ digitizationDevelopmentPolicy false true true true true true = false := by decide

example : digitizationDevelopmentPolicy true true true true true true = true := by decide
example : digitizationDevelopmentPolicy false true true true true true = false := by decide

/- 原文
第四十六条　市教育、科技、网信等部门应当支持高等学校、科研院所等加强网络安全和信息化基础研究、应用研究，促进高等学校、科研院所开展跨学科、跨专业研究，支持高等学校加强计算机科学与技术、网络空间安全、密码科学与技术、电子信息等网络安全和信息化基础学科建设，优化前沿交叉学科布局，搭建交叉学科发展平台，支持建设国家一流网络安全学院。
-/

/- 部门支持高校科研网络领域研究。教育科技网信等部门支持高校科研机构开展网络安全信息化研究及跨学科平台建设 -/
def publicSupportForNetworkResearch (listedMunicipalAuthority university researchInstitution foundationalResearch appliedResearch interdisciplinaryResearch : Bool) : Bool :=
  listedMunicipalAuthority && (university || researchInstitution) && (foundationalResearch || appliedResearch || interdisciplinaryResearch)

theorem publicSupportForNetworkResearchBoundary :
    publicSupportForNetworkResearch true true true true true true = true ∧ publicSupportForNetworkResearch false true true true true true = false := by decide

example : publicSupportForNetworkResearch true true true true true true = true := by decide
example : publicSupportForNetworkResearch false true true true true true = false := by decide

/- 原文
第四十八条　网络安全和信息化相关行业组织按照章程，加强行业自律，指导会员加强网络安全保护，推动信息技术应用，开展学术交流和科普教育，参与政策咨询和标准制定，促进行业健康发展。
-/

/- 行业组织自律和教育职责。依据章程自律、指导网络安全保护并开展交流科普政策咨询标准活动 -/
def informationIndustryBodySelfGovernance (networkInformationIndustryBody underCharter memberProtectionGuidance industrySelfGovernance : Bool) : Bool :=
  networkInformationIndustryBody && underCharter && memberProtectionGuidance && industrySelfGovernance

theorem informationIndustryBodySelfGovernanceBoundary :
    informationIndustryBodySelfGovernance true true true true = true ∧ informationIndustryBodySelfGovernance true true true false = false := by decide

example : informationIndustryBodySelfGovernance true true true true = true := by decide
example : informationIndustryBodySelfGovernance true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市网络安全和信息化条例».Extra3
