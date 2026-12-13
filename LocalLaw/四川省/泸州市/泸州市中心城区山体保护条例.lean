import Std

/- 《泸州市中心城区山体保护条例》
泸州市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市中心城区山体保护条例»

/- 原文
第八条　山体保护实行行政首长负责制和生态环境损害问责制。
市、区人民政府是山体保护工作的责任主体，其主要负责人是辖区内山体保护工作的责任人。
-/

/- 市、区人民政府及主要负责人。市、区政府承担山体保护工作主体责任，主要负责人承担辖区保护工作责任。 -/
inductive MountainActor where
  | cityGovernment | districtGovernment | cityPrincipal | districtPrincipal | other
  deriving DecidableEq

def mountainProtectionResponsible : MountainActor → Bool
  | .other => false
  | _ => true

def principalOf : MountainActor → MountainActor
  | .cityGovernment => .cityPrincipal
  | .districtGovernment => .districtPrincipal
  | _ => .other

theorem mountainResponsibilityIncludesPrincipal (actor : MountainActor)
    (h : actor = .cityGovernment ∨ actor = .districtGovernment) :
    mountainProtectionResponsible (principalOf actor) = true := by
  rcases h with rfl | rfl <;> rfl

example : mountainProtectionResponsible (principalOf .districtGovernment) = true := rfl
example : mountainProtectionResponsible .other = false := rfl

/- 原文
第九条　市人民政府自然资源和规划行政主管部门是中心城区山体保护的主管部门，负责对中心城区山体保护工作进行综合监督管理；对擅自改变山体土地用途性质或者超出批准范围占用山体的行为进行查处；履行本条例规定的其他职责。
-/

/- 市自然资源和规划行政主管部门的查处事项。擅自改变山体土地用途性质或者超出批准范围占用山体，任一情形均属于明列的查处事项。 -/
def mountainInvestigationDuty (unauthorizedLandUseChange excessOccupation : Bool) : Bool :=
  unauthorizedLandUseChange || excessOccupation

theorem excessOccupationTriggersInvestigation (changed : Bool) :
    mountainInvestigationDuty changed true = true := by
  cases changed <;> rfl

example : mountainInvestigationDuty true false = true := rfl
example : mountainInvestigationDuty false false = false := rfl

/- 原文
第二十四条　山体一级保护区范围内除可以规划建设消防、供水、电力、通信、气象、地震监测等公共基础设施，以及为保护山体所需的公共基础设施外，禁止其他建设行为。
山体二级保护区范围内除前款规定的设施外，可以规划建设对社会开放的游园及配套服务设施和农村村民必要的生产、生活设施，禁止其他建设行为。
-/

/- 山体一级、二级保护区可规划建设的设施类别。两级均可规划公共基础设施，二级另可规划开放游园及配套服务设施、村民必要生产生活设施。 -/
inductive MountainFacility where
  | listedPublicInfrastructure | protectionInfrastructure
  | openParkAndServices | essentialRuralFacilities | other
  deriving DecidableEq

def mountainConstructionCategoryAllowed (secondaryZone : Bool) : MountainFacility → Bool
  | .listedPublicInfrastructure | .protectionInfrastructure => true
  | .openParkAndServices | .essentialRuralFacilities => secondaryZone
  | .other => false

theorem primaryPermissionImpliesSecondary (facility : MountainFacility)
    (h : mountainConstructionCategoryAllowed false facility = true) :
    mountainConstructionCategoryAllowed true facility = true := by
  cases facility <;> simp_all [mountainConstructionCategoryAllowed]

example : mountainConstructionCategoryAllowed true .openParkAndServices = true := rfl
example : mountainConstructionCategoryAllowed false .openParkAndServices = false := rfl

/- 原文
第二十五条　山体保护范围内按照本条例第二十四条规定可以建设的建（构）筑物，在建筑风格、建筑色彩、建筑高度、建筑密度、容积率等方面应当符合相关规划要求。
-/

/- 山体保护范围内可建设建构筑物的规划要求。风格、色彩、高度、密度、容积率及其他适用方面均须符合规划。 -/
def mountainPlanningCompliance (style color height density floorAreaRatio other : Bool) : Bool :=
  style && color && height && density && floorAreaRatio && other

theorem heightFailurePrecludesMountainPlanningCompliance
    (style color density floorAreaRatio other : Bool) :
    mountainPlanningCompliance style color false density floorAreaRatio other = false := by
  simp [mountainPlanningCompliance]

example : mountainPlanningCompliance true true true true true true = true := rfl
example : mountainPlanningCompliance true true false true true true = false := rfl

end LocalLaw.«四川省».«泸州市».«泸州市中心城区山体保护条例»
