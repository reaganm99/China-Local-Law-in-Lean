import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第五条（节选）　县（市、区）人民政府、咸宁高新技术产业开发区管理委员会按照管理权限负责组织实施山体保护工作。
授权范围和办理记录
-/
def check_a8a6ce332521_5 : Rule :=
  ⟨"县（市、区）人民政府、咸宁高新技术产业开发区管理委员会", .authorization, "按照管理权限", "负责组织实施山体保护工作"⟩
theorem rule_a8a6ce332521_5 (e : Evidence) :
    review check_a8a6ce332521_5 e = .recorded ↔ e.scope check_a8a6ce332521_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a8a6ce332521_5 e = .yes ∧ e.record check_a8a6ce332521_5.action = .yes ∧
      e.follows check_a8a6ce332521_5.basis check_a8a6ce332521_5.action = .yes :=
  recorded_iff check_a8a6ce332521_5 e
example : tests check_a8a6ce332521_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
