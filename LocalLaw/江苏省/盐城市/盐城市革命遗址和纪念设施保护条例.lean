import Std

/- 《盐城市革命遗址和纪念设施保护条例》
盐城市人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市革命遗址和纪念设施保护条例»

/- 原文
第二十一条　革命遗址和纪念设施的保护范围外，可以划出一定的建设控制地带。建设控制地带由市、县（市、区）人民政府文物主管部门、烈士褒扬主管部门会同城乡规划主管部门划定并公布。
在建设控制地带内进行工程建设，工程设计方案应当经相应的文物主管部门或者烈士褒扬主管部门同意后，报城乡规划主管部门批准。
-/

/- 第二款控制地带内工程建设。工程设计方案须先经相应文物主管部门或烈士褒扬主管部门同意，再由城乡规划主管部门批准 -/
def controlZoneProcedure (heritageConsentBeforeApproval memorialConsentBeforeApproval planningApproval : Bool) : Bool :=
  (heritageConsentBeforeApproval || memorialConsentBeforeApproval) && planningApproval

theorem controlZoneRequiresPriorConsent (planningApproval : Bool) :
    controlZoneProcedure false false planningApproval = false := by
  cases planningApproval <;> decide

example : controlZoneProcedure false true true = true := by decide
example : controlZoneProcedure true false false = false := by decide

/- 原文
第二十九条　革命遗址和纪念设施的修缮工程方案应当报相应的文物主管部门或者烈士褒扬主管部门批准。核定公布为文物保护单位的革命遗址和纪念设施的修缮，应当由取得文物保护工程资质证书的单位承担。
-/

/- 修缮方案审批与承担单位资质。修缮方案须由相应主管部门批准，核定公布为文物保护单位的还须由取得文物保护工程资质证书的单位承担 -/
def repairRequirements (listedProtectionUnit planApproved contractorCertified : Bool) : Bool :=
  planApproved && (!listedProtectionUnit || contractorCertified)

theorem listedRepairRequiresApprovalAndCertificate (planApproved contractorCertified : Bool) :
    repairRequirements true planApproved contractorCertified =
      (planApproved && contractorCertified) := by
  rfl

example : repairRequirements true true false = false := by decide
example : repairRequirements true true true = true := by decide
example : repairRequirements false true false = true := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市革命遗址和纪念设施保护条例»
