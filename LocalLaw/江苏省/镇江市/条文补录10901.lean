import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第三条（节选）　风景名胜区、风景名胜区核心景区、风景名胜区外围保护地带的范围依据风景区总体规划划定，并设立界标，向社会公布。
明示办理依据和办理记录
-/
def check_16454eef4f5d_3 : Rule :=
  ⟨"风景名胜区、风景名胜区核心景区、风景名胜区外围保护地带的范围", .standard, "依据风景区总体规划", "划定，并设立界标，向社会公布"⟩
theorem rule_16454eef4f5d_3 (e : Evidence) :
    review check_16454eef4f5d_3 e = .recorded ↔ e.scope check_16454eef4f5d_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_16454eef4f5d_3 e = .yes ∧ e.record check_16454eef4f5d_3.action = .yes ∧
      e.follows check_16454eef4f5d_3.basis check_16454eef4f5d_3.action = .yes :=
  recorded_iff check_16454eef4f5d_3 e
example : tests check_16454eef4f5d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
