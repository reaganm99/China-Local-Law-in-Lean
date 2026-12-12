import Std

/- 《苏州市智能车联网发展促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2023-10-09，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市智能车联网发展促进条例»

/- 原文
第二十五条　智能车联网相关主体可以根据特定应用场景需要，向公安、交通运输、城市管理等部门申请在其管理的公用基础设施上搭建车联网相关设施设备，相关部门应当依法予以支持。
-/

/- 相关部门的依法支持职责。相关主体因特定应用场景需要提出在相关部门管理的公用基础设施上搭建设施设备的申请，相关部门应依法支持 -/
def requiresLawfulSupport (relevantApplicant specificScenario applied managedPublicSite : Bool) :
    Bool :=
  relevantApplicant && specificScenario && applied && managedPublicSite

theorem applicationRequiredForSupportDuty (relevantApplicant specificScenario managedPublicSite : Bool) :
    requiresLawfulSupport relevantApplicant specificScenario false managedPublicSite = false := by
  simp [requiresLawfulSupport]

example : requiresLawfulSupport true true true true = true := by decide
example : requiresLawfulSupport true true true false = false := by decide

/- 原文
第四十三条　智能网联汽车在道路测试、示范应用、商业化应用过程中发生道路交通安全违法行为的，由公安机关交通管理部门依照有关法律、法规进行处理。
-/

/- 道路交通违法行为处理职责。在道路测试、示范应用或商业化应用过程中发生道路交通安全违法行为的，公安机关交通管理部门依法处理 -/
inductive ApplicationStage where
  | roadTesting | demonstration | commercial | other

def trafficAuthorityMustHandle (stage : ApplicationStage) (trafficViolation : Bool) : Bool :=
  match stage with
  | .roadTesting | .demonstration | .commercial => trafficViolation
  | .other => false

theorem commercialViolationRequiresHandling :
    trafficAuthorityMustHandle .commercial true = true := by decide

example : trafficAuthorityMustHandle .roadTesting true = true := by decide
example : trafficAuthorityMustHandle .demonstration false = false := by decide
example : trafficAuthorityMustHandle .other true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市智能车联网发展促进条例»
