import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第五十六条（节选）　修改或者废止法规，按照本条例规定的相关程序进行审议、报批、公布。
明示办理依据和办理记录
-/
def check_c51bdda93d44_56 : Rule :=
  ⟨"修改或者废止法规，", .standard, "按照本条例规定的相关程序", "进行审议、报批、公布"⟩
theorem rule_c51bdda93d44_56 (e : Evidence) :
    review check_c51bdda93d44_56 e = .recorded ↔ e.scope check_c51bdda93d44_56.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c51bdda93d44_56 e = .yes ∧ e.record check_c51bdda93d44_56.action = .yes ∧
      e.follows check_c51bdda93d44_56.basis check_c51bdda93d44_56.action = .yes :=
  recorded_iff check_c51bdda93d44_56 e
example : tests check_c51bdda93d44_56 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
