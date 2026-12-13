import Std

/- 《汕尾市矛盾纠纷预防化解条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2026-06-01，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市矛盾纠纷预防化解条例»

/- 原文
第四条　平安建设组织协调机构负责矛盾纠纷预防化解的组织协调、指导监督、分析评估等工作，建立健全滚动排查、动态管控、信息共享、风险预警和联动处理等工作机制，统筹推动社会治安综合治理中心规范化建设，督促指导重大矛盾纠纷化解，促进多种预防化解途径有效衔接。
-/

/- 工作机制与途径衔接。协调机构健全排查、管控、共享、预警、联动机制并促进各渠道衔接。 -/
def disputeCoordinationMechanisms (hasRecurringReview hasDynamicManagement sharesInformation hasEarlyWarnings coordinatesResponse linksChannels : Bool) : Bool :=
  hasRecurringReview && hasDynamicManagement && sharesInformation && hasEarlyWarnings && coordinatesResponse && linksChannels

theorem disputeCoordinationMechanisms_requirements (hasRecurringReview hasDynamicManagement sharesInformation hasEarlyWarnings coordinatesResponse linksChannels : Bool) :
    disputeCoordinationMechanisms hasRecurringReview hasDynamicManagement sharesInformation hasEarlyWarnings coordinatesResponse linksChannels = true ↔ (hasRecurringReview && hasDynamicManagement && sharesInformation && hasEarlyWarnings && coordinatesResponse && linksChannels) = true := Iff.rfl

example : disputeCoordinationMechanisms true true true true true true = true := by decide
example : disputeCoordinationMechanisms true true true true true false = false := by decide

/- 原文
第二十条　行政机关、司法机关、仲裁机构、公证机构和调解组织等矛盾纠纷化解主体在不违反法律法规、不违背公序良俗的前提下，可以立足于本地文化特色和风俗习惯，结合“金厝边”“夜谈悦好”“咸茶议事”“螺溪有道”等特色调解品牌，采取公众易于接受的形式化解矛盾纠纷。
-/

/- 地方特色调解许可。矛盾纠纷化解主体采用公众易于接受的地方特色形式，以符合法律法规及公序良俗为前提。 -/
def localMediationPermitted (isResolutionBody publicFriendly localTradition followsLaw observesPublicOrder : Bool) : Bool :=
  isResolutionBody && publicFriendly && localTradition && followsLaw && observesPublicOrder

theorem localMediationPermitted_requirements (isResolutionBody publicFriendly localTradition followsLaw observesPublicOrder : Bool) :
    localMediationPermitted isResolutionBody publicFriendly localTradition followsLaw observesPublicOrder = true ↔ (isResolutionBody && publicFriendly && localTradition && followsLaw && observesPublicOrder) = true := Iff.rfl

example : localMediationPermitted true true true true true = true := by decide
example : localMediationPermitted true true true true false = false := by decide

/- 原文
第二十二条　行政调解实行属地管理，由所在地行政机关对与其职能相关的矛盾纠纷依法进行调解。
公安、司法行政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、文化旅游、卫生健康、市场监督管理等行政调解需求较多的部门，应当确定专门机构负责本部门行政调解工作，承担相关调解工作。
行政机关开展行政调解工作，应当听取当事人陈述，向当事人讲解有关法律、法规和政策，收集当事人提交的证据或者依职权主动调查，在查明事实、分清责任的基础上，引导当事人达成调解协议；调解不成的，告知当事人依法通过行政裁决、行政复议或者诉讼等方式解决。
-/

/- 第三款行政调解程序。听取陈述、释明规范，收集提交证据或依职权调查，在查明事实及分清责任后引导达成协议，未成功时告知其他法定途径。 -/
def administrativeMediationProcedure (hearsParties explainsRules collectsEvidence investigates findsFacts distinguishesResponsibility guidesAgreement reachesAgreement explainsRemedies : Bool) : Bool :=
  hearsParties && explainsRules && (collectsEvidence || investigates) && findsFacts && distinguishesResponsibility && guidesAgreement && (reachesAgreement || explainsRemedies)

theorem administrativeMediationProcedure_requirements (hearsParties explainsRules collectsEvidence investigates findsFacts distinguishesResponsibility guidesAgreement reachesAgreement explainsRemedies : Bool) :
    administrativeMediationProcedure hearsParties explainsRules collectsEvidence investigates findsFacts distinguishesResponsibility guidesAgreement reachesAgreement explainsRemedies = true ↔ (hearsParties && explainsRules && (collectsEvidence || investigates) && findsFacts && distinguishesResponsibility && guidesAgreement && (reachesAgreement || explainsRemedies)) = true := Iff.rfl

example : administrativeMediationProcedure true true false true true true true false true = true := by decide
example : administrativeMediationProcedure true true false true true true true false false = false := by decide

/- 原文
第二十七条　社会治安综合治理中心应当充分发挥矛盾纠纷多元化解“一站式”平台的兜底协调作用，有效整合各类资源，推动有关部门、单位力量下沉，对矛盾纠纷实行一站式接收、一揽子调处、全链条解决。
-/

/- 一站式纠纷化解。综治中心整合资源并推动力量下沉，实行一站接收、一揽子调处和全链条解决。 -/
def oneStopDisputeResolution (integratesResources deploysLocalStaff unifiedIntake coordinatedMediation followsThroughResolution : Bool) : Bool :=
  integratesResources && deploysLocalStaff && unifiedIntake && coordinatedMediation && followsThroughResolution

theorem oneStopDisputeResolution_requirements (integratesResources deploysLocalStaff unifiedIntake coordinatedMediation followsThroughResolution : Bool) :
    oneStopDisputeResolution integratesResources deploysLocalStaff unifiedIntake coordinatedMediation followsThroughResolution = true ↔ (integratesResources && deploysLocalStaff && unifiedIntake && coordinatedMediation && followsThroughResolution) = true := Iff.rfl

example : oneStopDisputeResolution true true true true true = true := by decide
example : oneStopDisputeResolution true true true true false = false := by decide

/- 原文
第二十九条　市社会治安综合治理中心应当统筹调度县级、镇（街道）社会治安综合治理中心、村（社区）社会治安综合治理工作站的规范化建设和实战化运行，组织协调有关部门、单位处理跨区域、跨部门、跨行业和涉及人数众多、社会影响较大的重大疑难复杂案事件。根据工作需要，有关部门可以安排人员进驻，共同开展工作。
-/

/- 第二句进驻许可。根据工作需要，有关部门可以安排人员进驻并共同开展工作。 -/
def disputeCenterStaffPlacementPermitted (relevantDepartment workRequiresPlacement jointWork : Bool) : Bool :=
  relevantDepartment && workRequiresPlacement && jointWork

theorem disputeCenterStaffPlacementPermitted_requirements (relevantDepartment workRequiresPlacement jointWork : Bool) :
    disputeCenterStaffPlacementPermitted relevantDepartment workRequiresPlacement jointWork = true ↔ (relevantDepartment && workRequiresPlacement && jointWork) = true := Iff.rfl

example : disputeCenterStaffPlacementPermitted true true true = true := by decide
example : disputeCenterStaffPlacementPermitted true false true = false := by decide

/- 原文
第三十一条　村（社区）社会治安综合治理工作站应当组织村（社区）干部、驻村（社区）干部、驻村（社区）民（辅）警、网格员、驻村（社区）法律顾问等力量，常态化开展矛盾纠纷排查，协助处理信访事项和协调化解矛盾纠纷。
-/

/- 工作站组织职责。组织基层力量常态排查，协助信访处理及协调纠纷化解。 -/
def communityDisputeStationDuties (organizesLocalPersonnel routinelyReviewsDisputes assistsPetitionHandling coordinatesDisputeResolution : Bool) : Bool :=
  organizesLocalPersonnel && routinelyReviewsDisputes && assistsPetitionHandling && coordinatesDisputeResolution

theorem communityDisputeStationDuties_requirements (organizesLocalPersonnel routinelyReviewsDisputes assistsPetitionHandling coordinatesDisputeResolution : Bool) :
    communityDisputeStationDuties organizesLocalPersonnel routinelyReviewsDisputes assistsPetitionHandling coordinatesDisputeResolution = true ↔ (organizesLocalPersonnel && routinelyReviewsDisputes && assistsPetitionHandling && coordinatesDisputeResolution) = true := Iff.rfl

example : communityDisputeStationDuties true true true true = true := by decide
example : communityDisputeStationDuties true true true false = false := by decide

/- 原文
第三十三条　社会治安综合治理中心应当用好“粤平安”综治中心业务系统和市“民情地图”信息化系统，加强“粤平安”综治中心业务系统与公安基础管控中心、12345政务服务便民热线的信息联动、数据共享，为预防化解矛盾纠纷提供便捷高效的信息化服务。
-/

/- 信息化协同。综治中心使用粤平安和民情地图，加强粤平安与公安基础管控中心及12345热线的信息联动和共享。 -/
def disputeResolutionInformationServices (usesProvincialSystem usesMunicipalMap linksPoliceCenter linksServiceHotline sharesData : Bool) : Bool :=
  usesProvincialSystem && usesMunicipalMap && linksPoliceCenter && linksServiceHotline && sharesData

theorem disputeResolutionInformationServices_requirements (usesProvincialSystem usesMunicipalMap linksPoliceCenter linksServiceHotline sharesData : Bool) :
    disputeResolutionInformationServices usesProvincialSystem usesMunicipalMap linksPoliceCenter linksServiceHotline sharesData = true ↔ (usesProvincialSystem && usesMunicipalMap && linksPoliceCenter && linksServiceHotline && sharesData) = true := Iff.rfl

example : disputeResolutionInformationServices true true true true true = true := by decide
example : disputeResolutionInformationServices true true true true false = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市矛盾纠纷预防化解条例»
