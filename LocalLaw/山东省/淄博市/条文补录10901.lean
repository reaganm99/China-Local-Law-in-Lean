import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第四十四条（节选）　本条例第二章规定的地下管线工程档案的管理，依照《淄博市地下管线管理条例》执行。
明示办理依据和办理记录
-/
def check_acc2d22a4989_44 : Rule :=
  ⟨"本条例第二章规定的地下管线工程档案的管理，", .standard, "依照《淄博市地下管线管理条例》", "执行"⟩
theorem rule_acc2d22a4989_44 (e : Evidence) :
    review check_acc2d22a4989_44 e = .recorded ↔ e.scope check_acc2d22a4989_44.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_acc2d22a4989_44 e = .yes ∧ e.record check_acc2d22a4989_44.action = .yes ∧
      e.follows check_acc2d22a4989_44.basis check_acc2d22a4989_44.action = .yes :=
  recorded_iff check_acc2d22a4989_44 e
example : tests check_acc2d22a4989_44 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
