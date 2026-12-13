import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第五条（节选）　市、县（市）区人民政府其他有关部门按照工作职责和治理任务，做好乡村人居环境治理工作。
明示办理依据和办理记录
-/
def check_89e75b2d1ba3_5 : Rule :=
  ⟨"市、县（市）区人民政府其他有关部门", .standard, "按照工作职责和治理任务", "做好乡村人居环境治理工作"⟩
theorem rule_89e75b2d1ba3_5 (e : Evidence) :
    review check_89e75b2d1ba3_5 e = .recorded ↔ e.scope check_89e75b2d1ba3_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_89e75b2d1ba3_5 e = .yes ∧ e.record check_89e75b2d1ba3_5.action = .yes ∧
      e.follows check_89e75b2d1ba3_5.basis check_89e75b2d1ba3_5.action = .yes :=
  recorded_iff check_89e75b2d1ba3_5 e
example : tests check_89e75b2d1ba3_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
