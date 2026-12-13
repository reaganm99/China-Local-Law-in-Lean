import Std

/- 《无锡市市容和环境卫生管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市市容和环境卫生管理条例»

/- 原文
第十二条　县级市、区城市管理部门或者镇人民政府、街道办事处应当将市容环卫责任区的具体范围和责任要求告知市容环卫责任人，对市容环卫责任人履行市容环卫责任开展监督检查，并提供支持和保障。
-/

/- 责任区告知和监督。对条文列明的机关检查告知范围、告知责任要求、监督检查、支持及保障五项事实 -/
structure ResponsibilityAreaAdministration where
  informedScope : Bool
  informedRequirements : Bool
  inspectedPerformance : Bool
  providedSupport : Bool
  providedSafeguards : Bool

def responsibilityAreaAdministrationComplete (actions : ResponsibilityAreaAdministration) : Bool :=
  actions.informedScope && actions.informedRequirements && actions.inspectedPerformance &&
  actions.providedSupport && actions.providedSafeguards

theorem missingRequirementsMeansIncomplete (actions : ResponsibilityAreaAdministration)
    (missing : actions.informedRequirements = false) :
    responsibilityAreaAdministrationComplete actions = false := by
  simp [responsibilityAreaAdministrationComplete, missing]

example : responsibilityAreaAdministrationComplete ⟨true, true, true, true, true⟩ = true := by decide
example : responsibilityAreaAdministrationComplete ⟨true, false, true, true, true⟩ = false := by decide

/- 原文
第十六条　沿街和公共广场周围建（构）筑物内的经营者应当按照市容环卫责任要求履行相应责任，不得违反市容环卫、道路通行等规定，擅自超出门窗、外墙进行店外占道经营、作业或者展示商品。
县级市、区、镇人民政府和街道办事处可以根据需要，确定并公布允许超出门窗、外墙进行店外经营、作业或者展示商品的区域范围、时段、业态，明确经营者的市容环卫责任等管理要求。
-/

/- 店外经营安排的公布要素。针对条文列明的机关依需要作出店外经营安排的情形，核对公布的区域、时段、业态及明确的管理要求 -/
def outdoorArrangementComplete (areaPublished hoursPublished businessTypesPublished
    managementRequirementsSpecified : Bool) : Bool :=
  areaPublished && hoursPublished && businessTypesPublished && managementRequirementsSpecified

theorem outdoorArrangementMissingHours (area business requirements : Bool) :
    outdoorArrangementComplete area false business requirements = false := by
  simp [outdoorArrangementComplete]

example : outdoorArrangementComplete true true true true = true := by decide
example : outdoorArrangementComplete true false true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市市容和环境卫生管理条例»


/- 《无锡市市容和环境卫生管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市市容和环境卫生管理条例».Extra3

/- 原文
第三条　市容环卫管理工作坚持以人为本、城乡统筹、绿色低碳、共治共享的理念，遵循统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 市容环卫管理理念和原则。分别登记四项管理理念和五项工作原则。将公众参与作为原则，将共治共享作为理念。 -/
inductive ManagementValue where
  | peopleCentered | urbanRuralCoordination | greenLowCarbon | sharedGovernance
  | unifiedLeadership | tieredResponsibility | territorialManagement
  | publicParticipation | societalOversight
  deriving DecidableEq

def managementConcepts : List ManagementValue :=
  [.peopleCentered, .urbanRuralCoordination, .greenLowCarbon, .sharedGovernance]

def managementPrinciples : List ManagementValue :=
  [.unifiedLeadership, .tieredResponsibility, .territorialManagement,
   .publicParticipation, .societalOversight]

theorem participationAndSharedGovernance :
    ManagementValue.publicParticipation ∈ managementPrinciples ∧
    ManagementValue.sharedGovernance ∈ managementConcepts := by
  decide

example : ManagementValue.greenLowCarbon ∈ managementConcepts := by decide
example : ManagementValue.greenLowCarbon ∉ managementPrinciples := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市市容和环境卫生管理条例».Extra3
