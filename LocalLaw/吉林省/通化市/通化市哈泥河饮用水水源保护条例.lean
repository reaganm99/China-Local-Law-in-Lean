import Std

/- 《通化市哈泥河饮用水水源保护条例》
通化市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
-/

namespace LocalLaw.«吉林省».«通化市».«通化市哈泥河饮用水水源保护条例»

/- 原文
第十二条　市人民政府应当按照下列规定，在保护区和准保护区设立标志和设施：
（一）在一级保护区陆域边界设置隔离、监控设施；
（二）在二级保护区人员能够进入的陆域区域设置围栏；
（三）在一级保护区、二级保护区和准保护区的陆域边界，设置明确的地理界标和明显的警示标志。
任何组织和个人不得侵占、损毁、涂改或者擅自移动前款规定的标志和设施。
-/

/- 保护区陆域边界的地理界标与警示标志。一级保护区、二级保护区及准保护区的陆域边界均须设置明确的地理界标与明显的警示标志。本模型限于第三项。 -/
inductive SourceProtectionZone where
  | primary
  | secondary
  | buffer

def BoundarySignsCompliant
    (_zone : SourceProtectionZone) (landBoundary clearMarker conspicuousWarning : Bool) : Prop :=
  landBoundary = true → clearMarker = true ∧ conspicuousWarning = true

theorem landBoundaryMarkerStillRequiresWarning (zone : SourceProtectionZone)
    (conspicuousWarning : Bool) :
    BoundarySignsCompliant zone true true conspicuousWarning ↔ conspicuousWarning = true := by
  constructor
  · intro h
    exact (h rfl).2
  · intro h _
    exact ⟨rfl, h⟩

example : BoundarySignsCompliant .buffer true true true := by
  unfold BoundarySignsCompliant
  decide

example : ¬ BoundarySignsCompliant .secondary true true false := by
  unfold BoundarySignsCompliant
  decide

end LocalLaw.«吉林省».«通化市».«通化市哈泥河饮用水水源保护条例»
