import Std

/- 《铜仁市红色遗址遗迹保护条例》
铜仁市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市红色遗址遗迹保护条例»

/- 原文
第二条　本市行政区域内红色遗址遗迹的保护管理和传承利用等活动适用本条例。
本条例所称红色遗址遗迹，是指中国共产党自成立以来，团结带领各族人民进行革命、建设、改革中，在本市行政区域内形成的具有历史价值、纪念意义、教育作用的旧址、发生地、场馆和纪念设施。包括：
（一）黔东特区革命委员会、苏维埃政府、红军指挥部等重要机构和枫香溪会议等重要会议的旧址；
（二）木黄会师等重要事件和甘溪、困牛山、梵净山等重大战斗的发生地；
（三）周逸群、旷继勋等英雄烈士故居、旧居、活动地；
（四）烈士陵园、烈士墓地、纪念塑像、纪念碑（塔）等纪念设施；
（五）红军、游击队、地下党组织驻地房屋以及反映其活动的桥梁、标语、文献资料；
（六）纪念馆、展陈馆、博物馆和爱国主义教育基地等场馆；
（七）万山汞矿工业建筑群等展现建设、改革成就的代表性史迹；
（八）其他具有保护价值的红色遗址遗迹。
-/

/- 地域和事项范围。本市行政区域内红色遗址遗迹保护管理、传承利用等活动适用 -/
def heritageActivityWithinScope (inCity protectionManagement inheritanceUse : Bool) : Bool :=
  inCity && (protectionManagement || inheritanceUse)

theorem activityOutsideCityIsOutsideScope (protect use : Bool) : heritageActivityWithinScope false protect use = false := by rfl

example : heritageActivityWithinScope true false true = true := by decide
example : heritageActivityWithinScope true false false = false := by decide

/- 原文
第六条　市人民政府文化主管部门设立由文物、党史、规划、建设、旅游、档案等方面专业人才组成的咨询专家库，为红色遗址遗迹保护、利用工作提供咨询、论证、评审和专业指导。
-/

/- 专家库服务。市文化主管部门设立专家库，为保护、利用提供咨询、论证、评审和专业指导 -/
inductive ExpertAssessmentIsPoolServiceItem where
  | consultation | expertAssessment | review | professionalGuidance | administrativeApproval
  deriving DecidableEq

def expertAssessmentIsPoolServiceListed (item : ExpertAssessmentIsPoolServiceItem) : Prop :=
  item ∈ ([.consultation, .expertAssessment, .review, .professionalGuidance] : List ExpertAssessmentIsPoolServiceItem)

theorem expertAssessmentIsPoolService : expertAssessmentIsPoolServiceListed .expertAssessment ∧ ¬ expertAssessmentIsPoolServiceListed .administrativeApproval := by
  unfold expertAssessmentIsPoolServiceListed
  decide

example : expertAssessmentIsPoolServiceListed .expertAssessment := by unfold expertAssessmentIsPoolServiceListed; decide
example : ¬ expertAssessmentIsPoolServiceListed .administrativeApproval := by unfold expertAssessmentIsPoolServiceListed; decide

/- 原文
第十二条　红色遗址遗迹按照类型和形态特点实施保护：
（一）重要机构、重要会议旧址，英雄烈士故居、旧居，红军、游击队、地下党组织驻地房屋，桥梁，场馆及其他建（构）筑物，应当加强原有格局、形制、外观的保护，以及附属建筑、庭院、屋场等历史空间和生活设施的保护；
（二）重要事件、重大战斗的发生地，应当加强建（构）筑物以及环境、景观特征的保护；
（三）烈士墓地、烈士陵园、纪念塑像、纪念碑（塔）等纪念设施，应当加强原有墓碑、石雕、石刻的保护；
（四）反映红军、游击队、地下党组织活动的标语、文献资料，应当根据存在形式、不同材质及制作方法开展专业保护。
-/

/- 分类型保护。分别保护旧址建筑的原有格局等、发生地的环境景观等、纪念设施的原有墓碑等，并对标语文献实施专业保护 -/
inductive SiteForm where
  | historicBuilding | eventLocation | memorialFacility | sloganOrDocument

inductive ProtectionObject where
  | originalLayoutFormAndAppearance | associatedSpacesAndFacilities
  | structuresAndLandscape | originalStonesAndInscriptions | professionalConservation
  deriving DecidableEq

def protectionObjects : SiteForm → List ProtectionObject
  | .historicBuilding => [.originalLayoutFormAndAppearance, .associatedSpacesAndFacilities]
  | .eventLocation => [.structuresAndLandscape]
  | .memorialFacility => [.originalStonesAndInscriptions]
  | .sloganOrDocument => [.professionalConservation]

theorem differentFormsReceiveDifferentProtection :
    ProtectionObject.structuresAndLandscape ∈ protectionObjects .eventLocation ∧
      ProtectionObject.professionalConservation ∈ protectionObjects .sloganOrDocument := by
  decide

example : ProtectionObject.associatedSpacesAndFacilities ∈ protectionObjects .historicBuilding := by decide
example : ProtectionObject.originalStonesAndInscriptions ∉ protectionObjects .sloganOrDocument := by decide

/- 原文
第十三条　县级人民政府文化主管部门会同规划、退役军人事务、住房城乡建设等主管部门及乡镇人民政府、街道办事处，根据红色遗址遗迹保护需要和现状，按照程序划定必要的保护范围和建设控制地带，报县级人民政府批准后予以公布。
红色遗址遗迹实行原址保护。建设项目选址应当避让红色遗址遗迹保护范围和建设控制地带，确因公共利益需要进行建设不能避让的，应当依法办理有关审批手续。
重要事件和重大战斗等发生地，不得迁移。
-/

/- 涉及保护范围或建设控制地带的建设审批。建设选址原则上避让保护范围和建设控制地带，确因公共利益需要进行建设且不能避让的应依法办理有关审批 -/
def exceptionalConstructionApprovalRequired (overlapsZone publicInterest unavoidable : Bool) : Bool :=
  overlapsZone && publicInterest && unavoidable

theorem publicInterestRequiredForException (overlap unavoidable : Bool) : exceptionalConstructionApprovalRequired overlap false unavoidable = false := by cases overlap <;> rfl

example : exceptionalConstructionApprovalRequired true true true = true := by decide
example : exceptionalConstructionApprovalRequired true true false = false := by decide

/- 原文
第十五条　保护责任人应当做好红色遗址遗迹日常维护和安全防护，保持环境卫生整洁，发现问题和隐患及时向县级人民政府有关主管部门或者所在地乡镇人民政府、街道办事处报告。
县级人民政府文化、退役军人事务、住房城乡建设等主管部门应当为保护责任人提供技术指导、安全培训，提高保护责任人的保护管理能力。
-/

/- 问题与隐患报告对象。保护责任人发现问题和隐患及时向县级有关主管部门或所在地乡镇政府、街道办报告 -/
inductive LocalSubdistrictReceivesReportsItem where
  | countyCompetentDepartment | localTownshipGovernment | localSubdistrictOffice | expertPool
  deriving DecidableEq

def localSubdistrictReceivesReportsListed (item : LocalSubdistrictReceivesReportsItem) : Prop :=
  item ∈ ([.countyCompetentDepartment, .localTownshipGovernment, .localSubdistrictOffice] : List LocalSubdistrictReceivesReportsItem)

theorem localSubdistrictReceivesReports : localSubdistrictReceivesReportsListed .localSubdistrictOffice ∧ ¬ localSubdistrictReceivesReportsListed .expertPool := by
  unfold localSubdistrictReceivesReportsListed
  decide

example : localSubdistrictReceivesReportsListed .localSubdistrictOffice := by unfold localSubdistrictReceivesReportsListed; decide
example : ¬ localSubdistrictReceivesReportsListed .expertPool := by unfold localSubdistrictReceivesReportsListed; decide

/- 原文
第二十九条　违反本条例第二十三条第三款规定的，由县级以上人民政府文化或者退役军人事务等主管部门给予批评教育、责令改正；有违反治安管理行为的，由县级以上人民政府公安机关依法给予处罚。
-/

/- 治安管理处罚分支。违反第二十三条第三款的行为如有违反治安管理行为，由县级以上公安机关依法处罚 -/
def policePenaltyBranchApplies (citedParagraphViolated publicSecurityViolation : Bool) : Bool :=
  citedParagraphViolated && publicSecurityViolation

theorem publicSecurityViolationRequiredForPoliceBranch (violated : Bool) : policePenaltyBranchApplies violated false = false := by cases violated <;> rfl

example : policePenaltyBranchApplies true true = true := by decide
example : policePenaltyBranchApplies true false = false := by decide

/- 原文
第三十条　有关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 主管部门相关人员处分。违反本条例且有玩忽职守、滥用职权或徇私舞弊，尚不构成犯罪的，依法处分直接责任人员 -/
def heritageDisciplineApplies (violatesRegulation neglect abuse favoritism crime : Bool) : Bool :=
  violatesRegulation && (neglect || abuse || favoritism) && !crime

theorem abuseOfAuthorityTriggersDiscipline (neglect favoritism : Bool) : heritageDisciplineApplies true neglect true favoritism false = true := by cases neglect <;> rfl

example : heritageDisciplineApplies true false true false false = true := by decide
example : heritageDisciplineApplies true false true false true = false := by decide

end LocalLaw.«贵州省».«铜仁市».«铜仁市红色遗址遗迹保护条例»
