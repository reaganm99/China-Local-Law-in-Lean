import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四十八条（节选）　邯郸经济技术开发区、冀南新区依据本条例，负责托管区域内的城市更新工作。
明示办理依据和办理记录
-/
def check_6e7ba13f4f1d_48 : Rule :=
  ⟨"邯郸经济技术开发区、冀南新区", .standard, "依据本条例", "负责托管区域内的城市更新工作"⟩
theorem rule_6e7ba13f4f1d_48 (e : Evidence) :
    review check_6e7ba13f4f1d_48 e = .recorded ↔ e.scope check_6e7ba13f4f1d_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e7ba13f4f1d_48 e = .yes ∧ e.record check_6e7ba13f4f1d_48.action = .yes ∧
      e.follows check_6e7ba13f4f1d_48.basis check_6e7ba13f4f1d_48.action = .yes :=
  recorded_iff check_6e7ba13f4f1d_48 e
example : tests check_6e7ba13f4f1d_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第二十九条（节选）　邯郸经济技术开发区、冀南新区管委会根据本条例，负责托管区域内的爱国卫生工作。
明示办理依据和办理记录
-/
def check_6106e8ddad70_29 : Rule :=
  ⟨"邯郸经济技术开发区、冀南新区管委会", .standard, "根据本条例", "负责托管区域内的爱国卫生工作"⟩
theorem rule_6106e8ddad70_29 (e : Evidence) :
    review check_6106e8ddad70_29 e = .recorded ↔ e.scope check_6106e8ddad70_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6106e8ddad70_29 e = .yes ∧ e.record check_6106e8ddad70_29.action = .yes ∧
      e.follows check_6106e8ddad70_29.basis check_6106e8ddad70_29.action = .yes :=
  recorded_iff check_6106e8ddad70_29 e
example : tests check_6106e8ddad70_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
