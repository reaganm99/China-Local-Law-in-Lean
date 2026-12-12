import Std

/- 《无锡市发展规划条例》
无锡市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市发展规划条例»

/- 原文
第二十条　发展改革部门在衔接审查时，重点审查是否与本级发展规划明确的经济和社会发展方向、目标任务、指标体系、生产力和空间布局要求、基础设施、重要资源开发利用保护以及相关政策措施等相符合。
县级市、区发展规划草案与市发展规划以及相关重点专项规划相抵触的，专项规划、区域规划草案与同级发展规划、相关上位规划相抵触的，应当修改。
-/

/- 第二款的规划草案抵触与修改。县级市、区发展规划草案以市发展规划与相关重点专项规划为参照，专项、区域规划草案以同级发展规划与相关上位规划为参照。草案与适用规划相抵触，应当修改。 -/
inductive DraftKind where
  | countyOrDistrictDevelopment | specialOrRegional

def draftRequiresRevision (kind : DraftKind)
    (cityDevelopment keySpecial sameLevelDevelopment higherLevel : Bool) : Bool :=
  match kind with
  | .countyOrDistrictDevelopment => cityDevelopment || keySpecial
  | .specialOrRegional => sameLevelDevelopment || higherLevel

theorem draftRevisionFollowsConflict (kind : DraftKind)
    (cityDevelopment keySpecial sameLevelDevelopment higherLevel : Bool) :
    draftRequiresRevision kind cityDevelopment keySpecial sameLevelDevelopment higherLevel = true ↔
      (kind = .countyOrDistrictDevelopment ∧ (cityDevelopment = true ∨ keySpecial = true)) ∨
      (kind = .specialOrRegional ∧ (sameLevelDevelopment = true ∨ higherLevel = true)) := by
  cases kind <;> simp [draftRequiresRevision, Bool.or_eq_true]

example : draftRequiresRevision .countyOrDistrictDevelopment false true false false = true := rfl
example : draftRequiresRevision .specialOrRegional false false false true = true := rfl
example : draftRequiresRevision .specialOrRegional true true false false = false := rfl

/- 原文
第三十五条　市、县级市、区人民政府以及有关部门应当加强对发展规划以及专项规划、区域规划编制和实施的监督检查。除法律、法规另有规定或者涉及国家秘密外，监督检查情况应当依法公开。
-/

/- 监督检查情况的公开义务。监督检查情况应当依法公开，法律、法规另有规定或者涉及国家秘密的情形除外。 -/
def inspectionDisclosureRequired (otherLegalRule involvesStateSecrets : Bool) : Bool :=
  !otherLegalRule && !involvesStateSecrets

theorem inspectionDisclosureAbsentExceptions (otherLegalRule involvesStateSecrets : Bool) :
    inspectionDisclosureRequired otherLegalRule involvesStateSecrets = true ↔
      otherLegalRule = false ∧ involvesStateSecrets = false := by
  cases otherLegalRule <;> cases involvesStateSecrets <;> decide

example : inspectionDisclosureRequired false false = true := rfl
example : inspectionDisclosureRequired true false = false := rfl
example : inspectionDisclosureRequired false true = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市发展规划条例»
