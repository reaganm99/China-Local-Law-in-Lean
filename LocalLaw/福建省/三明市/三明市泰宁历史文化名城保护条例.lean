import Std

/- 《三明市泰宁历史文化名城保护条例》
三明市人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
-/

namespace LocalLaw.«福建省».«三明市».«三明市泰宁历史文化名城保护条例»

/- 原文
第十三条　在历史城区内开展的建设活动，应当符合名城保护规划的要求，不符合名城保护规划要求或者与传统格局和整体风貌不协调的建（构）筑物，应当依法逐步整治、改造。
对历史城区内建（构）筑物的高度、风格、空间尺度和色彩进行控制，建筑风格应当体现“杉阳明韵”特色，广场、人行道、传统街巷的地面铺装应当采用体现历史风貌的建筑材料和形式。
-/

/- 第十三条第一款后段。历史城区内不符合保护规划或与传统格局和整体风貌不协调的建（构）筑物，应依法逐步整治、改造 -/
def requiresRectification (inHistoricDistrict conformsToPlan fitsHistoricCharacter : Bool) : Bool :=
  inHistoricDistrict && (!conformsToPlan || !fitsHistoricCharacter)

theorem rectificationForIncompatibleStructure (conformsToPlan fitsHistoricCharacter : Bool)
    (h : conformsToPlan = false ∨ fitsHistoricCharacter = false) :
    requiresRectification true conformsToPlan fitsHistoricCharacter = true := by
  rcases h with h | h
  · simp [requiresRectification, h]
  · simp [requiresRectification, h]

example : requiresRectification true true false = true := by decide
example : requiresRectification true true true = false := by decide
example : requiresRectification false false false = false := by decide

/- 原文
第二十九条　历史建筑和传统风貌建筑实行原址保护的原则。因公共利益需要进行建设活动，对历史建筑和传统风貌建筑无法实施原址保护，必须迁移异地保护的，应当进行评估论证，广泛听取相关部门和公众意见，并依法报请批准。
-/

/- 第二十九条异地保护程序。公共利益建设中，历史建筑或传统风貌建筑确实无法原址保护且必须迁移异地保护时，应评估论证、广泛征求相关部门和公众意见并依法报请批准 -/
def compliesWithRelocationProcedure
    (protectedBuilding publicInterestConstruction cannotPreserveOnSite mustRelocate
      assessed consultedDepartments consultedPublic appliedForApproval : Prop) : Prop :=
  (protectedBuilding ∧ publicInterestConstruction ∧ cannotPreserveOnSite ∧ mustRelocate) →
    assessed ∧ consultedDepartments ∧ consultedPublic ∧ appliedForApproval

theorem relocationRequiresAllProcedures
    {protectedBuilding publicInterestConstruction cannotPreserveOnSite mustRelocate
      assessed consultedDepartments consultedPublic appliedForApproval : Prop}
    (h : compliesWithRelocationProcedure protectedBuilding publicInterestConstruction
      cannotPreserveOnSite mustRelocate assessed consultedDepartments consultedPublic appliedForApproval)
    (hb : protectedBuilding) (hi : publicInterestConstruction)
    (hc : cannotPreserveOnSite) (hm : mustRelocate) :
    assessed ∧ consultedDepartments ∧ consultedPublic ∧ appliedForApproval :=
  h ⟨hb, hi, hc, hm⟩

example : compliesWithRelocationProcedure True True True True True True True True :=
  fun _ => ⟨trivial, trivial, trivial, trivial⟩

example : ¬ compliesWithRelocationProcedure True True True True True True False True :=
  fun h => (h ⟨trivial, trivial, trivial, trivial⟩).2.2.1

example : compliesWithRelocationProcedure True True False True False False False False :=
  fun h => h.2.2.1.elim

end LocalLaw.«福建省».«三明市».«三明市泰宁历史文化名城保护条例»
