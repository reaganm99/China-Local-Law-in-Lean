import Std

/- 《徐州市城市地下空间开发利用管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2024-01-22，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城市地下空间开发利用管理条例»

/- 原文
第二十四条　城市地下空间建设应当依法办理规划许可和施工许可。禁止擅自进行地下空间建设。
城市地下空间建设项目经竣工验收合格后方可投入使用。
-/

/- 城市地下空间建设和投用。建设需要规划许可和施工许可，投用需要竣工验收合格 -/
def constructionLicensed (planningPermit constructionPermit : Bool) : Bool :=
  planningPermit && constructionPermit

def readyForUseUnderArticle24 (planningPermit constructionPermit passedAcceptance : Bool) : Bool :=
  constructionLicensed planningPermit constructionPermit && passedAcceptance

theorem use_requires_passed_acceptance (p c a : Bool)
    (h : readyForUseUnderArticle24 p c a = true) : a = true := by
  cases a <;> simp_all [readyForUseUnderArticle24]

example : readyForUseUnderArticle24 true true true = true := by decide
example : readyForUseUnderArticle24 true true false = false := by decide
example : readyForUseUnderArticle24 false true true = false := by decide

/- 原文
第四十条　具备城市市政基础设施功能，符合国家相关技术标准的地下空间建设项目应当纳入城市市政基础设施管理目录，按照规定向市和县（市、区）人民政府确定的主管部门、管理维护单位办理移交手续。相关主管部门、管理维护单位应当做好监督管理、保养维护工作。
-/

/- 地下空间建设项目纳入目录和办理移交。具备城市市政基础设施功能且符合国家相关技术标准的项目须纳入目录并办理移交 -/
def fulfillsListingAndTransfer (municipalFunction meetsStandards listed transferred : Bool) : Bool :=
  !(municipalFunction && meetsStandards) || (listed && transferred)

theorem required_listing_and_transfer (listed transferred : Bool)
    (h : fulfillsListingAndTransfer true true listed transferred = true) :
    listed = true ∧ transferred = true := by
  cases listed <;> cases transferred <;> simp_all [fulfillsListingAndTransfer]

example : fulfillsListingAndTransfer true true true true = true := by decide
example : fulfillsListingAndTransfer true true true false = false := by decide
example : fulfillsListingAndTransfer true false false false = true := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市城市地下空间开发利用管理条例»


/- 《徐州市城市地下空间开发利用管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2024-01-22，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城市地下空间开发利用管理条例».Extra37

/- 原文
第三十七条　地下空间建设项目推广标准化设计、工厂化生产、装配化施工。
在城市交通繁忙区域和环境敏感性区域的地下空间建设项目一般采用非开挖技术施工。
-/

/- 第二款。交通繁忙或环境敏感区域地下空间项目一般采用非开挖施工。 -/
def undergroundConstructionPreference37 (undergroundConstruction busyTrafficArea sensitiveEnvironment trenchlessConstruction : Bool) : Bool := undergroundConstruction && (busyTrafficArea || sensitiveEnvironment) && trenchlessConstruction
theorem undergroundConstructionPreference37Positive : undergroundConstructionPreference37 true false true true = true := rfl
example : undergroundConstructionPreference37 true false true true = true := rfl
example : undergroundConstructionPreference37 true false false true = false := rfl

/- 原文
第四十七条　因国防、人民防空、防灾减灾以及城市基础设施和公共服务设施建设管理等需要，地下空间管理维护责任人应当依法提供便利、协助。
具有人民防空功能的地下空间，应当确保战时能迅速向相关部门和单位提供。
-/

/- 第一款。因法定公共需要，地下空间管理维护责任人依法提供便利协助。 -/
def undergroundCooperationDuty47 (managementResponsible lawfulNeed nationalDefenseOrCivilDefense disasterRiskReduction urbanFacilities publicServices : Bool) : Bool := managementResponsible && lawfulNeed && (nationalDefenseOrCivilDefense || disasterRiskReduction || urbanFacilities || publicServices)
theorem undergroundCooperationDuty47Positive : undergroundCooperationDuty47 true true false false false true = true := rfl
example : undergroundCooperationDuty47 true true false false false true = true := rfl
example : undergroundCooperationDuty47 false true false false false true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市城市地下空间开发利用管理条例».Extra37
