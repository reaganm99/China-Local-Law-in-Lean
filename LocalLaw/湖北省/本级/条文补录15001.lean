import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第十七条（节选）　利用秸秆气化技术向农村集中供气以及应用秸秆气化、固化技术的项目所购置的设备，按照规定享受国家和省对沼气、农机设备的优惠扶持政策。
明示办理依据和办理记录
-/
def check_93db01053232_17 : Rule :=
  ⟨"利用秸秆气化技术向农村集中供气以及应用秸秆气化、固化技术的项目所购置的设备，", .standard, "按照规定", "享受国家和省对沼气、农机设备的优惠扶持政策"⟩
theorem rule_93db01053232_17 (e : Evidence) :
    review check_93db01053232_17 e = .recorded ↔ e.scope check_93db01053232_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_93db01053232_17 e = .yes ∧ e.record check_93db01053232_17.action = .yes ∧
      e.follows check_93db01053232_17.basis check_93db01053232_17.action = .yes :=
  recorded_iff check_93db01053232_17 e
example : tests check_93db01053232_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
