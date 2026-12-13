import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第二十九条（节选）　纳入土地使用权出让合同的规划条件或者划拨土地使用权决定书中的容积率指标确需变更的，按照国家、省有关规定程序予以调整。
明示办理依据和办理记录
-/
def check_a828623c4362_29 : Rule :=
  ⟨"纳入土地使用权出让合同的规划条件或者划拨土地使用权决定书中的容积率指标确需变更的，", .standard, "按照国家、省有关规定程序", "予以调整"⟩
theorem rule_a828623c4362_29 (e : Evidence) :
    review check_a828623c4362_29 e = .recorded ↔ e.scope check_a828623c4362_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a828623c4362_29 e = .yes ∧ e.record check_a828623c4362_29.action = .yes ∧
      e.follows check_a828623c4362_29.basis check_a828623c4362_29.action = .yes :=
  recorded_iff check_a828623c4362_29 e
example : tests check_a828623c4362_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
