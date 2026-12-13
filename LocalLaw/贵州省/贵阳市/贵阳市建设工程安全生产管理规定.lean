import Std

/- 《贵阳市建设工程安全生产管理规定》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市建设工程安全生产管理规定»

/- 原文
第九条　建设工程安全生产监督管理机构应当对施工现场使用的机械设备、安全防护用具以及其他安全生产条件进行监督检查，发现不符合安全生产要求的，应当责令施工单位限期整改。
-/

/- 施工现场监督及整改。监督管理机构须检查设备、防护用具及其他条件，发现不符合要求须责令施工单位限期整改。 -/
def siteSafetyOversight (examinesMachinery examinesProtectiveGear examinesOtherConditions noncomplianceFound
    ordersCorrectionByDeadline : Bool) : Bool :=
  examinesMachinery && examinesProtectiveGear && examinesOtherConditions &&
    (!noncomplianceFound || ordersCorrectionByDeadline)
theorem constructionSafetyCorrectionRequired (examinesMachinery examinesProtectiveGear
    examinesOtherConditions ordersCorrectionByDeadline : Bool) :
    siteSafetyOversight examinesMachinery examinesProtectiveGear examinesOtherConditions true
      ordersCorrectionByDeadline = true ↔
    examinesMachinery = true ∧ examinesProtectiveGear = true ∧ examinesOtherConditions = true ∧
    ordersCorrectionByDeadline = true := by
  simp [siteSafetyOversight, Bool.and_eq_true, and_assoc]
example : siteSafetyOversight true true true true true = true := by decide
example : siteSafetyOversight true true true true false = false := by decide

/- 原文
第十六条　建设工程施工现场使用的安全网、安全帽、安全带等安全防护用品质量应当符合国家标准或者行业标准，经施工、监理单位查验合格后，方可使用。
-/

/- 防护用品准用条件。防护用品须符合国家或行业标准，并经施工与监理单位查验合格方可使用。 -/
def protectiveEquipmentAdmitted (nationalStandard industryStandard constructionApproved
    supervisorApproved : Bool) : Bool :=
  (nationalStandard || industryStandard) && constructionApproved && supervisorApproved
theorem protectiveEquipmentAdmissionIff (nationalStandard industryStandard constructionApproved supervisorApproved : Bool) :
    protectiveEquipmentAdmitted nationalStandard industryStandard constructionApproved supervisorApproved = true ↔
    (nationalStandard = true ∨ industryStandard = true) ∧ constructionApproved = true ∧ supervisorApproved = true := by
  simp [protectiveEquipmentAdmitted, Bool.and_eq_true, Bool.or_eq_true, and_assoc]
example : protectiveEquipmentAdmitted false true true true = true := by decide
example : protectiveEquipmentAdmitted true false true false = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市建设工程安全生产管理规定»
