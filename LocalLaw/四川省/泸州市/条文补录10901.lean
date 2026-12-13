import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第四十条（节选）　对文物建筑、历史建筑实施迁移异地保护或者拆除的，依照有关法律法规规定的程序办理。
明示办理依据和办理记录
-/
def check_05671ee0ffd9_40 : Rule :=
  ⟨"对文物建筑、历史建筑实施迁移异地保护或者拆除的，", .standard, "依照有关法律法规规定的程序", "办理"⟩
theorem rule_05671ee0ffd9_40 (e : Evidence) :
    review check_05671ee0ffd9_40 e = .recorded ↔ e.scope check_05671ee0ffd9_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_05671ee0ffd9_40 e = .yes ∧ e.record check_05671ee0ffd9_40.action = .yes ∧
      e.follows check_05671ee0ffd9_40.basis check_05671ee0ffd9_40.action = .yes :=
  recorded_iff check_05671ee0ffd9_40 e
example : tests check_05671ee0ffd9_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
