import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第五条（节选）　水行政主管部门和城市排水主管部门在本级人民政府的领导下，按照职责分工，分别负责本行政区域内城市防洪和城市排涝工作的组织、协调、监督、指导等日常工作。
授权范围和办理记录
-/
def check_1d6a08926a99_5 : Rule :=
  ⟨"水行政主管部门和城市排水主管部门在本级人民政府的领导下，", .authorization, "按照职责分工", "分别负责本行政区域内城市防洪和城市排涝工作的组织、协调、监督、指导等日常工作"⟩
theorem rule_1d6a08926a99_5 (e : Evidence) :
    review check_1d6a08926a99_5 e = .recorded ↔ e.scope check_1d6a08926a99_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1d6a08926a99_5 e = .yes ∧ e.record check_1d6a08926a99_5.action = .yes ∧
      e.follows check_1d6a08926a99_5.basis check_1d6a08926a99_5.action = .yes :=
  recorded_iff check_1d6a08926a99_5 e
example : tests check_1d6a08926a99_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
