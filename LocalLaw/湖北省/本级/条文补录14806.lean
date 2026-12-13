import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十五条（节选）　省人民政府结合实际情况确定符合条件的专门学校，按照分校区、分班级等方式设置专门场所，实施专门矫治教育。
明示办理依据和办理记录
-/
def check_cfc90dae5a2f_45 : Rule :=
  ⟨"省人民政府结合实际情况确定符合条件的专门学校，", .standard, "按照分校区、分班级等方式", "设置专门场所，实施专门矫治教育"⟩
theorem rule_cfc90dae5a2f_45 (e : Evidence) :
    review check_cfc90dae5a2f_45 e = .recorded ↔ e.scope check_cfc90dae5a2f_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cfc90dae5a2f_45 e = .yes ∧ e.record check_cfc90dae5a2f_45.action = .yes ∧
      e.follows check_cfc90dae5a2f_45.basis check_cfc90dae5a2f_45.action = .yes :=
  recorded_iff check_cfc90dae5a2f_45 e
example : tests check_cfc90dae5a2f_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
