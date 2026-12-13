import Std

/- 《呼伦贝尔市绿色矿山建设管理条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2024-04-09，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市绿色矿山建设管理条例»

/- 原文
第三条　本条例所称矿山，是指固态、液态、气态矿产资源开采场所的总称。
绿色矿山是指在矿产资源开发全过程中，实施科学有序开采，对矿区及周边生态环境扰动控制在可控范围内，实现矿区环境生态化、开采方式科学化、生产工艺环保化、资源利用高效化、企业管理规范化和矿区社区和谐化的矿山。
-/

/- 绿色矿山认定要素。资源开发全过程须满足有序开采、生态扰动可控及六项成效 -/
def meetsGreenMineDefinition
    (isMine orderlyExtraction disturbanceControlled ecologicalSite scientificMethod
      cleanProcess efficientUse standardizedManagement harmoniousCommunity : Bool) : Bool :=
  isMine && orderlyExtraction && disturbanceControlled && ecologicalSite &&
    scientificMethod && cleanProcess && efficientUse && standardizedManagement &&
    harmoniousCommunity

theorem uncontrolledDisturbancePreventsGreenMine
    (isMine orderlyExtraction ecologicalSite scientificMethod cleanProcess
      efficientUse standardizedManagement harmoniousCommunity : Bool) :
    meetsGreenMineDefinition isMine orderlyExtraction false ecologicalSite scientificMethod
      cleanProcess efficientUse standardizedManagement harmoniousCommunity = false := by
  cases isMine <;> cases orderlyExtraction <;> rfl

example : meetsGreenMineDefinition true true true true true true true true true = true := by decide
example : meetsGreenMineDefinition true true true true true true true true false = false := by decide

/- 原文
第二十六条　矿区应当按照生产区、管理区、生活区和生态区进行功能分区，各功能分区应当布局合理、运行有序、管理规范。
矿区生产、生活、标牌等配套基础设施应当齐全、完善、整洁，设备、物资等材料应当管理规范。
-/

/- 矿区功能分区。矿区须有生产、管理、生活和生态分区，各区均须满足布局、运行及管理要求 -/
inductive MineZone where
  | production
  | management
  | living
  | ecological

structure ZoneConditions where
  rationalLayout : Bool
  orderlyOperation : Bool
  standardizedManagement : Bool

def zoneMeetsRequirements (conditions : Option ZoneConditions) : Bool :=
  match conditions with
  | none => false
  | some zone =>
    zone.rationalLayout && zone.orderlyOperation && zone.standardizedManagement

def functionalZoningCompliant (zones : MineZone → Option ZoneConditions) : Bool :=
  zoneMeetsRequirements (zones .production) && zoneMeetsRequirements (zones .management) &&
    zoneMeetsRequirements (zones .living) && zoneMeetsRequirements (zones .ecological)

theorem missingEcologicalZoneFails (zones : MineZone → Option ZoneConditions)
    (missing : zones .ecological = none) : functionalZoningCompliant zones = false := by
  simp [functionalZoningCompliant, missing, zoneMeetsRequirements]

example : functionalZoningCompliant (fun _ => some ⟨true, true, true⟩) = true := by decide
example : functionalZoningCompliant (fun
    | .ecological => none
    | _ => some ⟨true, true, true⟩) = false := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市绿色矿山建设管理条例»
