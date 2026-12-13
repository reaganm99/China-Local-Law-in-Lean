import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第二十七条（节选）　修改村庄规划依照本条例第二十二条规定的程序办理。
明示办理依据和办理记录
-/
def check_d03d68c0bed9_27 : Rule :=
  ⟨"修改村庄规划", .standard, "依照本条例第二十二条规定的程序", "办理"⟩
theorem rule_d03d68c0bed9_27 (e : Evidence) :
    review check_d03d68c0bed9_27 e = .recorded ↔ e.scope check_d03d68c0bed9_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d03d68c0bed9_27 e = .yes ∧ e.record check_d03d68c0bed9_27.action = .yes ∧
      e.follows check_d03d68c0bed9_27.basis check_d03d68c0bed9_27.action = .yes :=
  recorded_iff check_d03d68c0bed9_27 e
example : tests check_d03d68c0bed9_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
