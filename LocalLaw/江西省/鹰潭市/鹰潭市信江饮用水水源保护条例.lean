import Std

/- 《鹰潭市信江饮用水水源保护条例》
鹰潭市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市信江饮用水水源保护条例»

/- 原文
第八条　市、区（市）人民政府（管委会）应当建设应急备用水源工程或者联网供水，建立健全应急水源保护措施，并制定城乡饮用水安全应急预案。
-/

/- 应急供水与预案。相应政府应当建设应急备用水源工程或者联网供水，并建立健全应急水源保护措施及制定城乡饮用水安全应急预案。 -/
def emergencyWaterRequirements (backup connected protection plan : Bool) : Bool :=
  (backup || connected) && protection && plan

theorem interconnectedSupplySatisfiesSupplyRequirement (backup : Bool) :
    emergencyWaterRequirements backup true true true = true := by
  cases backup <;> rfl

example : emergencyWaterRequirements false true true true = true := rfl
example : emergencyWaterRequirements true false true false = false := rfl

/- 原文
第十七条　在信江饮用水水源二级保护区内除适用本条例第十五条、第十六条的规定外，还禁止下列行为:
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）使用农药；
（四）从事水上餐饮、水上娱乐或者洲滩野炊、露营；
（五）船舶排放含油污水、生活污水，或进行危害性货物过驳作业；
（六）开垦种植蔬菜等农作物；
（七）法律、法规禁止的其他行为。
-/

/- 第二级保护区内第四项列举的活动。二级保护区内禁止从事水上餐饮、水上娱乐或者洲滩野炊、露营。 -/
def secondaryZoneActivityProhibition
    (inZone dining recreation sandbarPicnic sandbarCamping : Prop) : Prop :=
  inZone ∧ (dining ∨ recreation ∨ sandbarPicnic ∨ sandbarCamping)

theorem secondaryZoneListedActivityTriggersProhibition
    {inZone dining recreation sandbarPicnic sandbarCamping : Prop}
    (location : inZone) (activity : dining ∨ recreation ∨ sandbarPicnic ∨ sandbarCamping) :
    secondaryZoneActivityProhibition inZone dining recreation sandbarPicnic sandbarCamping :=
  ⟨location, activity⟩

example : secondaryZoneActivityProhibition True False False True False := by
  exact ⟨trivial, Or.inr (Or.inr (Or.inl trivial))⟩
example : ¬ secondaryZoneActivityProhibition False True False False False := by
  intro prohibited
  exact prohibited.1

end LocalLaw.«江西省».«鹰潭市».«鹰潭市信江饮用水水源保护条例»


/- 《鹰潭市信江饮用水水源保护条例》
鹰潭市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市信江饮用水水源保护条例».Extra5

/- 原文
第五条　生态环境主管部门对信江饮用水水源保护实施统一监督管理，市、区（市）人民政府（管委会）水行政、农业、林业、自然资源、城乡建设、城市管理、工业和信息化、公安、交通、海事、应急管理等部门按照法定职责，做好相关保护工作。
-/

/- 信江饮用水水源保护的部门分工。生态环境主管部门统一监督管理。市、区（市）人民政府（管委会）相关部门按照法定职责开展相关保护工作。 -/
inductive ProtectionDepartment where
  | ecologicalEnvironment | relevantLocalDepartment | other
inductive ProtectionRole where
  | unifiedSupervision | protectionWithinStatutoryDuties
  deriving DecidableEq

def protectionRole : ProtectionDepartment → Bool → Option ProtectionRole
  | .ecologicalEnvironment, _ => some .unifiedSupervision
  | .relevantLocalDepartment, true => some .protectionWithinStatutoryDuties
  | _, _ => none

theorem relatedProtectionRequiresStatutoryDuty :
    protectionRole .relevantLocalDepartment true = some .protectionWithinStatutoryDuties ∧
    protectionRole .relevantLocalDepartment false = none := by decide

example : protectionRole .ecologicalEnvironment true = some .unifiedSupervision := by decide
example : protectionRole .other true = none := by decide

/- 原文
第十四条　信江饮用水水源一级保护区内水质适用国家《地表水环境质量标准》Ⅱ类标准，二级保护区和准保护区内水质适用国家《地表水环境质量标准》Ⅲ类标准。
-/

/- 信江饮用水水源保护分区的水质标准。一级保护区适用国家《地表水环境质量标准》Ⅱ类标准，二级保护区和准保护区适用Ⅲ类标准。 -/
inductive SourceProtectionZone where
  | primary | secondary | quasi
inductive SurfaceWaterQualityClass where
  | classII | classIII
  deriving DecidableEq

def applicableSurfaceWaterClass : SourceProtectionZone → SurfaceWaterQualityClass
  | .primary => .classII
  | .secondary | .quasi => .classIII

theorem secondaryAndQuasiZonesUseClassThree :
    applicableSurfaceWaterClass .secondary = .classIII ∧
    applicableSurfaceWaterClass .quasi = .classIII := by decide

example : applicableSurfaceWaterClass .primary = .classII := by decide
example : applicableSurfaceWaterClass .secondary ≠ .classII := by decide

/- 原文
第二十六条　市、区（市）人民政府（管委会）应当指定有关部门，对穿越信江饮用水水源保护区的主要道路桥梁建设防护隔离设施和事故应急处置设施。公安部门应当在信江饮用水水源保护区及准保护区划定装载危险化学品车辆的禁行区域，设置禁行标志。
-/

/- 第一句的部门指定及设施建设义务。市、区（市）人民政府（管委会）应指定部门，为穿越信江饮用水水源保护区的主要道路桥梁建设防护隔离和事故应急处置设施。 -/
inductive CrossingInfrastructure where
  | mainRoadOrBridge | other
inductive FacilityPurpose where
  | protectiveIsolation | incidentResponse

def mustDesignateDepartment :
    CrossingInfrastructure → Bool → FacilityPurpose → Bool
  | .mainRoadOrBridge, true, _ => true
  | _, _, _ => false

theorem crossingMainRoadsAndBridgesRequireDesignation :
    mustDesignateDepartment .mainRoadOrBridge true .protectiveIsolation = true ∧
    mustDesignateDepartment .mainRoadOrBridge true .incidentResponse = true := by decide

example : mustDesignateDepartment .mainRoadOrBridge true .incidentResponse = true := by decide
example : mustDesignateDepartment .mainRoadOrBridge false .incidentResponse = false := by decide
example : mustDesignateDepartment .other true .protectiveIsolation = false := by decide

end LocalLaw.«江西省».«鹰潭市».«鹰潭市信江饮用水水源保护条例».Extra5
