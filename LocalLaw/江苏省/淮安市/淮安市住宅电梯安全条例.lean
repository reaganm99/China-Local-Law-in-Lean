import Std

/- 《淮安市住宅电梯安全条例》
淮安市人民代表大会常务委员会 · 索引公布日 2020-12-12，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市住宅电梯安全条例»

/- 原文
第十一条　住宅电梯安装、改造、重大修理竣工并且经监督检验合格，电梯施工单位应当将钥匙、相关技术资料和文件移交给电梯使用单位。
新建住宅安装电梯的，在物业服务企业承接物业前，建设单位与物业服务企业应当共同对电梯进行承接查验。
-/

/- 住宅电梯施工后的移交，以及新建住宅电梯的承接查验。竣工且监督检验合格时须向使用单位移交钥匙、技术资料及文件；新建住宅电梯还须在物业承接前由建设单位与物业服务企业共同查验。 -/
def handoverAndAcceptanceRequirementsMet
    (relevantWorkCompleted supervisoryInspectionPassed keysHandedToUser
      technicalMaterialsHandedToUser filesHandedToUser newResidentialInstallation
      jointlyCheckedBeforeAcceptance : Bool) : Bool :=
  (!(relevantWorkCompleted && supervisoryInspectionPassed) ||
    (keysHandedToUser && technicalMaterialsHandedToUser && filesHandedToUser)) &&
  (!newResidentialInstallation || jointlyCheckedBeforeAcceptance)
theorem jointInspectionStillRequiredAfterHandover :
    handoverAndAcceptanceRequirementsMet true true true true true true false = false := by decide
example : handoverAndAcceptanceRequirementsMet true true true true true true true = true := by decide
example : handoverAndAcceptanceRequirementsMet true true true true false false false = false := by decide
example : handoverAndAcceptanceRequirementsMet true false false false false false false = true := by decide

/- 原文
第二十六条　住宅电梯实行定期检验制度。未经定期检验或者检验不合格的住宅电梯，不得继续使用。
住宅电梯检验应当由依法核准的电梯检验检测机构进行。
-/

/- 住宅电梯继续使用所涉定期检验要求。住宅电梯须已由依法核准的电梯检验检测机构进行定期检验并合格，才符合该条的检验要求。 -/
def periodicInspectionRequirementsMet
    (periodicallyInspected inspectionPassed inspectingBodyApproved : Bool) : Bool :=
  periodicallyInspected && inspectionPassed && inspectingBodyApproved
theorem unapprovedInspectionBodyFails (inspected passed : Bool) :
    periodicInspectionRequirementsMet inspected passed false = false := by
  simp [periodicInspectionRequirementsMet]
example : periodicInspectionRequirementsMet true true true = true := by decide
example : periodicInspectionRequirementsMet true false true = false := by decide
example : periodicInspectionRequirementsMet false false true = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市住宅电梯安全条例»
