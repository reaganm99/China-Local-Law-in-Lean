import Std

/- 《乌鲁木齐市高新技术产业开发区管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d6739fb99606a
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市高新技术产业开发区管理条例»

/- 原文
第二十条　在高新区投资兴办各类企、事业项目或从事高新技术企业，应当向管委会提出申请，按规定权限审查批准后，依法办理工商登记和税务登记等手续。
-/

/- 高新区项目办理登记。在高新区投资兴办企事业项目或从事高新技术企业，应向管委会申请并按规定权限获批后依法办理登记。 -/
def registrationStage (inZone establishesProject conductsHighTechBusiness
    appliesToCommittee approvedWithinAuthority : Bool) : Bool :=
  inZone && (establishesProject || conductsHighTechBusiness) &&
    appliesToCommittee && approvedWithinAuthority

theorem registrationStage_of_project_and_approval
    (appliesToCommittee approvedWithinAuthority : Bool)
    (application : appliesToCommittee = true) (approval : approvedWithinAuthority = true) :
    registrationStage true true false appliesToCommittee approvedWithinAuthority = true := by
  simp [registrationStage, application, approval]

example : registrationStage true false true true true = true := by decide
example : registrationStage true true false true false = false := by decide
example : registrationStage false true false true true = false := by decide

/- 原文
第二十三条　禁止在高新区兴办法律、法规禁止的或污染环境又无有效治理措施和技术落后的项目。
-/

/- 高新区禁止兴办项目。在高新区，法律法规禁止的项目禁止兴办。对同时污染环境、无有效治理措施且技术落后的项目亦适用禁令。 -/
def projectProhibition (inZone prohibitedByLaw polluting effectiveControl
    technologicallyBackward : Bool) : Bool :=
  inZone && (prohibitedByLaw || (polluting && !effectiveControl && technologicallyBackward))

theorem projectProhibition_of_environmental_and_technical_conditions
    (prohibitedByLaw : Bool) :
    projectProhibition true prohibitedByLaw true false true = true := by
  simp [projectProhibition]

example : projectProhibition true false true false true = true := by decide
example : projectProhibition false false true false true = false := by decide
example : projectProhibition true true false true false = true := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市高新技术产业开发区管理条例»
