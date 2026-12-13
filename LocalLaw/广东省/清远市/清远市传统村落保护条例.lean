import Std

/- 《清远市传统村落保护条例》
清远市人民代表大会常务委员会 · 索引公布日 2025-06-10，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
-/

namespace LocalLaw.«广东省».«清远市».«清远市传统村落保护条例»

/- 原文
第九条　根据传统村落不同地段的保护和利用现状，将传统村落保护范围划分为核心保护范围和建设控制地带，实行分区保护。
-/

/- 传统村落保护范围分区。以核心保护范围和建设控制地带作为区段保护类别。 -/
inductive VillageZone where
  | core
  | constructionControl
  | outsideProtectionScope

def subjectToZoneProtection : VillageZone → Bool
  | .core | .constructionControl => true
  | .outsideProtectionScope => false

theorem bothDesignatedZonesProtected :
    subjectToZoneProtection .core = true ∧
    subjectToZoneProtection .constructionControl = true := by decide

example : subjectToZoneProtection .constructionControl = true := by decide
example : subjectToZoneProtection .outsideProtectionScope = false := by decide

end LocalLaw.«广东省».«清远市».«清远市传统村落保护条例»
