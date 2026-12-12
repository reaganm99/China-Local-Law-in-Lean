import Std

/- 《南京城墙保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2015-01-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
-/

namespace LocalLaw.«江苏省».«南京市».«南京城墙保护条例»

/- 原文
第十七条　城墙保护应当设立保护标志，载明城墙的名称、修筑年代、保护级别、保护范围、建设控制地带等。
城墙遗址应当设置永久性标志，城墙遗迹的土芯夯土层应当保持稳固。
-/

/- 城墙保护标志及遗存维护。保护标志需载明所列五项信息，城墙遗址须另满足永久性标志要求，城墙遗迹的土芯夯土层须稳固。 -/
def wallMarkingMeetsListedRequirements
    (hasName hasEra hasProtectionLevel hasProtectionArea hasControlZone
      isSite permanentMarker isRemains stableRammedEarth : Bool) : Bool :=
  hasName && hasEra && hasProtectionLevel && hasProtectionArea && hasControlZone &&
    (!isSite || permanentMarker) && (!isRemains || stableRammedEarth)

theorem siteAndRemainsRequireBothSafeguards
    (hasName hasEra hasProtectionLevel hasProtectionArea hasControlZone
      permanentMarker stableRammedEarth : Bool)
    (h : wallMarkingMeetsListedRequirements hasName hasEra hasProtectionLevel
      hasProtectionArea hasControlZone true permanentMarker true stableRammedEarth = true) :
    permanentMarker = true ∧ stableRammedEarth = true := by
  simp [wallMarkingMeetsListedRequirements, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : wallMarkingMeetsListedRequirements true true true true true true true true true = true := by decide
example : wallMarkingMeetsListedRequirements true true true true true true false true true = false := by decide
example : wallMarkingMeetsListedRequirements true true true true true false false true false = false := by decide

/- 原文
第三十一条　城墙修缮应当最大限度使用原材料、原工艺，保留历史信息，保持原有位置和形制。城墙修复部分应当与原城墙风格相协调，并可识别。
城墙保护管理机构应当对城墙修复部分制作记录档案，设置永久性年代标志。
-/

/- 城墙修复部分的风格、可识别性与留档标志。修复部分须协调且可识别，城墙保护管理机构须制作修复记录档案并设置永久性年代标志。 -/
def restoredPartMeetsRequirements
    (harmonizes identifiable hasArchive hasPermanentDateMarker : Bool) : Bool :=
  harmonizes && identifiable && hasArchive && hasPermanentDateMarker

theorem restorationRequiresIdentificationAndRecords
    (harmonizes identifiable hasArchive hasPermanentDateMarker : Bool)
    (h : restoredPartMeetsRequirements harmonizes identifiable hasArchive hasPermanentDateMarker = true) :
    identifiable = true ∧ hasArchive = true ∧ hasPermanentDateMarker = true := by
  simp [restoredPartMeetsRequirements, Bool.and_eq_true] at h
  exact ⟨h.1.1.2, h.1.2, h.2⟩

example : restoredPartMeetsRequirements true true true true = true := by decide
example : restoredPartMeetsRequirements true true true false = false := by decide
example : restoredPartMeetsRequirements true false true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京城墙保护条例»
