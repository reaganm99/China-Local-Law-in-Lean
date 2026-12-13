import Std

/- 《南京市社会治理促进条例》
南京市人民代表大会常务委员会 · 索引公布日 2021-02-02，施行日 2021-03-10
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
-/

namespace LocalLaw.«江苏省».«南京市».«南京市社会治理促进条例»

/- 原文
第四十六条　镇人民政府（街道办事处）应当加强对规模较小、组织较为松散的社区服务类、文化体育类村（居）民活动团体的服务和管理，促进村（居）民情感共同体建设。
鼓励和支持社会组织在社区开展服务，支持党组织健全、公益性质明确、管理规范的社会组织参与社区公益服务，优先承接社区公共服务项目。
-/

/- 第二款社会组织优先承接社区公共服务项目。以党组织健全、公益性质明确、管理规范为触发优先支持的三个并列条件 -/
def communityServicePrioritySupport (soundPartyOrganization clearPublicBenefit
    standardizedManagement prioritySupported : Bool) : Bool :=
  !(soundPartyOrganization && clearPublicBenefit && standardizedManagement)
    || prioritySupported

theorem prioritySupportMissingWhenCriteriaMet :
    communityServicePrioritySupport true true true false = false := by decide

example : communityServicePrioritySupport true true true true = true := by decide
example : communityServicePrioritySupport true true false false = true := by decide

/- 原文
第五十一条　专职网格员是社区工作者的组成部分，在村（居）民委员会的安排下，做好网格日常走访巡查、村（居）民意见收集、协助排查处置网格内民间纠纷、排查上报网格内社会治安问题和公共安全隐患等工作。
镇人民政府（街道办事处）应当统筹协调处理网格员收集的事件信息，按照法律规定实施相对集中行政处罚权以及相关行政强制措施。对于不属于镇人民政府（街道办事处）职责范围的事项，应当统筹协调区级有关职能部门开展专项执法或者联合执法。
-/

/- 第二款职责范围外事项的协调执法。对不属于镇人民政府或街道办事处职责范围的事项，应当统筹协调区级有关职能部门开展专项执法或者联合执法 -/
def gridMatterCoordination (withinTownOrSubdistrictScope districtSpecialEnforcement
    districtJointEnforcement : Bool) : Bool :=
  withinTownOrSubdistrictScope || districtSpecialEnforcement || districtJointEnforcement

theorem outsideScopeRequiresDistrictCoordination (special joint : Bool) :
    gridMatterCoordination false special joint = true ↔
      special = true ∨ joint = true := by
  cases special <;> cases joint <;> decide

example : gridMatterCoordination false false true = true := by decide
example : gridMatterCoordination false true false = true := by decide
example : gridMatterCoordination false false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市社会治理促进条例»


/- 《南京市社会治理促进条例》
南京市人民代表大会常务委员会 · 索引公布日 2021-02-02，施行日 2021-03-10
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
-/

namespace LocalLaw.«江苏省».«南京市».«南京市社会治理促进条例».Extra4

/- 原文
第四条　坚持和完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，提高社会治理社会化、法治化、智能化、专业化水平。
-/

/- 体系组成。社会治理体系同时具备七项制度要素。 -/
def governanceStructure4 (partyLeadership governmentResponsibility consultation socialCoordination publicParticipation legalSupport techSupport : Bool) : Bool := partyLeadership && governmentResponsibility && consultation && socialCoordination && publicParticipation && legalSupport && techSupport
theorem governanceStructure4Positive : governanceStructure4 true true true true true true true = true := rfl
example : governanceStructure4 true true true true true true true = true := rfl
example : governanceStructure4 true true true true false true true = false := rfl

/- 原文
第九条　加强与长三角区域和南京都市圈社会治理工作的合作交流，推动市域社会治理平台互联互通、生态环境共保联治、公共服务便利共享，对跨市域重大灾害事故和传染病疫情联防联控，促进区域社会治理一体化建设。
-/

/- 区域协作事项节选。在长三角区域和南京都市圈推进治理平台互联、环境共保和公共服务共享。 -/
def regionalCooperation9 (deltaRegion nanjingMetro platformInterop sharedEnvironment sharedPublicServices : Bool) : Bool := (deltaRegion || nanjingMetro) && platformInterop && sharedEnvironment && sharedPublicServices
theorem regionalCooperation9Positive : regionalCooperation9 false true true true true = true := rfl
example : regionalCooperation9 false true true true true = true := rfl
example : regionalCooperation9 false false true true true = false := rfl

/- 原文
第二十五条　社会治安防控工作应当坚持预防为主、打防并举、专群结合、群防群治的原则，形成城乡统筹布局、网上网下融合、人技物防结合、打防管控一体的大防控工作格局。
-/

/- 原则部分。社会治安防控须实行预防为主、打防并举、专群结合和群防群治。 -/
def publicSafetyPrinciples25 (preventionFirst enforcementAndPrevention specialistAndPublic collectivePrevention : Bool) : Bool := preventionFirst && enforcementAndPrevention && specialistAndPublic && collectivePrevention
theorem publicSafetyPrinciples25Positive : publicSafetyPrinciples25 true true true true = true := rfl
example : publicSafetyPrinciples25 true true true true = true := rfl
example : publicSafetyPrinciples25 false true true true = false := rfl

/- 原文
第三十条　公安机关、人民检察院、人民法院应当依据法律、行政法规和国家有关规定，依法惩处黑恶势力犯罪、严重暴力犯罪和侵财型犯罪等，有效治理通讯网络诈骗、金融诈骗、非法集资、传销、危害食品药品安全等违法犯罪活动。
-/

/- 全文。公安机关、检察机关、人民法院依据法定规范治理所列违法犯罪。 -/
def enforcementDuty30 (police procuratorate court coveredConduct lawfulBasis : Bool) : Bool := (police || procuratorate || court) && coveredConduct && lawfulBasis
theorem enforcementDuty30Positive : enforcementDuty30 false true false true true = true := rfl
example : enforcementDuty30 false true false true true = true := rfl
example : enforcementDuty30 false true false true false = false := rfl

/- 原文
第三十九条　构建预防和应对突发事件的公共空间和集疏运体系，开展防灾减灾、冗余设施和空间的复合利用，完善体育场馆、会展场馆、公园绿地和对外交通干线及设施等应急使用功能建设，提高应急处置能力。
-/

/- 全文。应急建设包括公共空间、集疏运体系、防灾减灾、冗余资源复用和设施应急功能。 -/
def emergencyPlanning39 (publicSpace distributionNetwork disasterReduction redundantCapacity emergencyFacilityFunctions : Bool) : Bool := publicSpace && distributionNetwork && disasterReduction && redundantCapacity && emergencyFacilityFunctions
theorem emergencyPlanning39Positive : emergencyPlanning39 true true true true true = true := rfl
example : emergencyPlanning39 true true true true true = true := rfl
example : emergencyPlanning39 true true true false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市社会治理促进条例».Extra4
