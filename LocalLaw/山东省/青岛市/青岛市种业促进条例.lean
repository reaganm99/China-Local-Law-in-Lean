import Std

/- 《青岛市种业促进条例》
青岛市人民代表大会常务委员会 · 索引公布日 2024-11-20，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市种业促进条例»

/- 原文
第二条　本市行政区域内农作物、畜禽、水产、林草、农业微生物等领域种业发展促进工作，适用本条例。
前款所列领域种业相关的品种管理、生产经营以及监督管理等，依照有关法律法规的规定执行。
-/

/- 本市种业促进工作的适用范围及转介。在本市所列等领域的种业促进工作适用本条例，相关品种管理、生产经营及监管事项依有关法律法规执行 -/
inductive SeedMatter where
  | promotion | varietyAdministration | productionAndBusiness | supervision

def localPromotionRules (withinCity withinScope : Bool) (matter : SeedMatter) : Bool :=
  match matter with
  | .promotion => withinCity && withinScope
  | _ => false

def refersToOtherRules (withinCity withinScope : Bool) (matter : SeedMatter) : Bool :=
  match matter with
  | .promotion => false
  | _ => withinCity && withinScope

theorem managementUsesOtherRules :
    refersToOtherRules true true .varietyAdministration = true := rfl

example : localPromotionRules true true .promotion = true := rfl
example : localPromotionRules false true .promotion = false := rfl

/- 原文
第三条　本市按照国家种业振兴决策部署和种业发展相关规划要求，加强种质资源保护，激励种业自主创新，强化企业主体作用，优化种业发展环境，加快构建现代种业体系，促进种业科技自立自强、种源自主可控。
-/

/- 国家部署及种业发展规划的对接。将国家决策部署及相关规划作为本市制定种业促进工作的两个依据 -/
def promotionAligned (nationalDecisions relevantPlans : Bool) : Bool :=
  nationalDecisions && relevantPlans

theorem planningAlignmentNeeded (nationalDecisions : Bool) :
    promotionAligned nationalDecisions false = false := by
  simp [promotionAligned]

example : promotionAligned true true = true := by decide
example : promotionAligned false true = false := by decide

/- 原文
第七条　种质资源保护区（地）、种质资源库（圃）、畜禽遗传资源保种场、水产原良种场等的种质资源保护单位，应当按照职责或者服务协议，开展种质资源收集、整理、鉴定、登记、保存、评价、更新、交流、利用等工作。
鼓励种质资源保护单位开展或者与科研院所、高等院校、种业企业合作开展种质资源保护利用科学技术研究，筛选、创制优异种质，培育本地优势特色品种。
-/

/- 第一款行政分工。保护单位按职责或者服务协议承担相关工作，具体生物工作及第二款技术内容留在原文 -/
def protectionWorkAssigned (byDuty byServiceAgreement : Bool) : Bool :=
  byDuty || byServiceAgreement

theorem serviceAgreementSuffices (byDuty : Bool) :
    protectionWorkAssigned byDuty true = true := by
  simp [protectionWorkAssigned]

example : protectionWorkAssigned true false = true := by decide
example : protectionWorkAssigned false false = false := by decide

/- 原文
第十条　支持科研院所、高等院校、种业企业加强种业基础性、前沿性研究和应用技术研究以及生物育种技术研究，加强关键核心技术攻关和前沿技术突破，培育具有自主知识产权的优良品种。
鼓励将常规育种和生物育种有机结合开展育种创新，支持设立生物育种研发机构，支持生物技术企业提供基因测序、数据分析、基因编辑等育种服务，促进生物育种技术推广应用。
-/

/- 第一款获得支持的组织范围。按第一款列明科研院所、高等院校及种业企业三个组织类别 -/
inductive ResearchOrganisation where
  | institute | university | seedEnterprise | other

def listedResearchOrganisation : ResearchOrganisation → Bool
  | .institute | .university | .seedEnterprise => true
  | .other => false

theorem universityListed : listedResearchOrganisation .university = true := rfl

example : listedResearchOrganisation .seedEnterprise = true := rfl
example : listedResearchOrganisation .other = false := rfl

/- 原文
第十一条　支持种业企业创建重点实验室、技术创新中心、研发中心等各类育种研发机构和平台，鼓励种业企业与科研院所、高等院校组建创新联合体、共建实验室和种业创新研发中心，开展育种联合攻关、集中攻关等创新合作，建立商业化育种体系。
-/

/- 企业创建研发机构和平台的支持对象。依据条文判断企业创建明确列举的机构或平台是否落入本条列举范围 -/
inductive ResearchPlatform where
  | keyLaboratory | technologyInnovationCentre | researchCentre | other

def listedPlatformSupport (seedEnterprise : Bool) (platform : ResearchPlatform) : Bool :=
  match platform with
  | .keyLaboratory | .technologyInnovationCentre | .researchCentre => seedEnterprise
  | .other => false

theorem innovationCentreListed :
    listedPlatformSupport true .technologyInnovationCentre = true := rfl

example : listedPlatformSupport true .keyLaboratory = true := rfl
example : listedPlatformSupport false .researchCentre = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市种业促进条例»
