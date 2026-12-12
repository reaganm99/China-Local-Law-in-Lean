import Std

/- 《广西壮族自治区水文条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区水文条例»

/- 原文
第十二条　申请在国家基本水文测站覆盖区域设立专用水文测站的，应当提交下列材料：
（一）申请文件；
（二）设立专用水文测站基本情况的说明；
（三）国家和自治区规定的其他材料。
-/

/- 国家基本水文测站覆盖区域内的专用水文测站设立申请。应提交申请文件、设站基本情况说明及国家和自治区规定的其他材料。 -/
def applicationMaterials (application stationDescription otherRequired : Bool) : Bool :=
  application && stationDescription && otherRequired

theorem applicationMaterialsComponents (application stationDescription otherRequired : Bool)
    (h : applicationMaterials application stationDescription otherRequired = true) :
    application = true ∧ stationDescription = true ∧ otherRequired = true := by
  cases application <;> cases stationDescription <;> cases otherRequired <;>
    simp_all [applicationMaterials]

example : applicationMaterials true true true = true := by decide
example : applicationMaterials true false true = false := by decide

/- 原文
第十五条　专用水文测站开展监测工作应当具备以下条件：
（一）具有开展水文监测工作必要的场地和基础设施；
（二）具有必需的水文监测专用技术装备和计量器具；
（三）具有相应专业的技术人员。
-/

/- 专用水文测站开展监测工作的条件。应具备必要场地和基础设施、必需技术装备和计量器具以及相应专业技术人员。 -/
def monitoringConditions (site infrastructure equipment instruments personnel : Bool) : Bool :=
  site && infrastructure && equipment && instruments && personnel

theorem monitoringWithoutMeasuringInstruments (site infrastructure equipment personnel : Bool) :
    monitoringConditions site infrastructure equipment false personnel = false := by
  simp [monitoringConditions]

example : monitoringConditions true true true true true = true := by decide
example : monitoringConditions true true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区水文条例»
