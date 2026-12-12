import Std

/- 《无锡市城市照明条例》
无锡市人民代表大会常务委员会 · 索引公布日 2014-07-25，施行日 2014-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市城市照明条例»

/- 原文
第十五条　新建、改建、扩建工程项目需要配套建设城市照明设施的，应当与主体工程同步设计、施工、验收，所需费用纳入建设成本。
-/

/- 第十五条配套照明设施建设。新建、改建、扩建项目需要配套建设城市照明设施时，设计、施工和验收须与主体工程同步，费用纳入建设成本。 -/
inductive LightingProjectKind where
  | newConstruction | renovation | expansion | other

def checksSupportingLighting (kind : LightingProjectKind)
    (requiresLighting syncDesign syncConstruction syncAcceptance costsIncluded : Bool) : Bool :=
  match kind with
  | .newConstruction | .renovation | .expansion =>
      !requiresLighting || (syncDesign && syncConstruction && syncAcceptance && costsIncluded)
  | .other => true

theorem requiredExpansionLighting_checks_cost (costsIncluded : Bool) :
    checksSupportingLighting .expansion true true true true costsIncluded = costsIncluded := by
  cases costsIncluded <;> decide

example : checksSupportingLighting .renovation true true true true true = true := by decide
example : checksSupportingLighting .newConstruction true true true false true = false := by decide
example : checksSupportingLighting .expansion false false false false false = true := by decide

/- 原文
第二十一条　城市照明设施符合下列条件的，可以移交相应城市照明管理机构管理：
（一）符合城市照明专项规划以及有关标准；
（二）设施完好并正常运行；
（三）提供必要的维护、运行条件；
（四）提供完整的竣工验收备案资料；
（五）市、县级市、区人民政府规定的其他条件。
符合前款规定条件的，相应的城市照明管理机构应当予以接收。
-/

/- 第二十一条设施移交与接收。将规划与标准、完好与正常运行、维护运行条件、完整备案资料和政府规定的其他条件作为移交条件。 -/
def transferLighting (conforms intactAndRunning maintenanceConditions completeRecords
    otherGovernmentConditions : Bool) : Bool :=
  conforms && intactAndRunning && maintenanceConditions && completeRecords &&
    otherGovernmentConditions

theorem transferLighting_requires_records :
    transferLighting true true true false true = false := by decide

example : transferLighting true true true true true = true := by decide
example : transferLighting true false true true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市城市照明条例»
