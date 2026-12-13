import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第六条（节选）　村（居）民委员会按照有关规定组织本村（社区）内的单位和个人开展乡村清洁活动。
明示办理依据和办理记录
-/
def check_d3b3ec594ca7_6 : Rule :=
  ⟨"村（居）民委员会", .standard, "按照有关规定", "组织本村（社区）内的单位和个人开展乡村清洁活动"⟩
theorem rule_d3b3ec594ca7_6 (e : Evidence) :
    review check_d3b3ec594ca7_6 e = .recorded ↔ e.scope check_d3b3ec594ca7_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d3b3ec594ca7_6 e = .yes ∧ e.record check_d3b3ec594ca7_6.action = .yes ∧
      e.follows check_d3b3ec594ca7_6.basis check_d3b3ec594ca7_6.action = .yes :=
  recorded_iff check_d3b3ec594ca7_6 e
example : tests check_d3b3ec594ca7_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
