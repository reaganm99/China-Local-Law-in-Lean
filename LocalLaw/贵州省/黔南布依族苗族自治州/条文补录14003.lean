import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第六条（节选）　涟江流域保护与管理实行河长制，落实河道保护与管理主体责任，按照各自职责开展流域保护与管理工作。
授权范围和办理记录
-/
def check_045539edf29e_6 : Rule :=
  ⟨"涟江流域保护与管理实行河长制，落实河道保护与管理主体责任，", .authorization, "按照各自职责", "开展流域保护与管理工作"⟩
theorem rule_045539edf29e_6 (e : Evidence) :
    review check_045539edf29e_6 e = .recorded ↔ e.scope check_045539edf29e_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_045539edf29e_6 e = .yes ∧ e.record check_045539edf29e_6.action = .yes ∧
      e.follows check_045539edf29e_6.basis check_045539edf29e_6.action = .yes :=
  recorded_iff check_045539edf29e_6 e
example : tests check_045539edf29e_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
