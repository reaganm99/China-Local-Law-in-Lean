import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第八条（节选）　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依照本条例，行使审议、研究地方性法规案的职权。
明示办理依据和办理记录
-/
def check_d7c735d0cee7_8 : Rule :=
  ⟨"市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）", .standard, "依照本条例", "行使审议、研究地方性法规案的职权"⟩
theorem rule_d7c735d0cee7_8 (e : Evidence) :
    review check_d7c735d0cee7_8 e = .recorded ↔ e.scope check_d7c735d0cee7_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d7c735d0cee7_8 e = .yes ∧ e.record check_d7c735d0cee7_8.action = .yes ∧
      e.follows check_d7c735d0cee7_8.basis check_d7c735d0cee7_8.action = .yes :=
  recorded_iff check_d7c735d0cee7_8 e
example : tests check_d7c735d0cee7_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第五十六条（节选）　常务委员会根据维护法制统一的原则和改革发展的需要组织开展有关法规的清理。
所据情况和办理记录
-/
def check_d7c735d0cee7_56 : Rule :=
  ⟨"常务委员会", .circumstance, "根据维护法制统一的原则和改革发展的需要", "组织开展有关法规的清理"⟩
theorem rule_d7c735d0cee7_56 (e : Evidence) :
    review check_d7c735d0cee7_56 e = .recorded ↔ e.scope check_d7c735d0cee7_56.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d7c735d0cee7_56 e = .yes ∧ e.record check_d7c735d0cee7_56.action = .yes ∧
      e.follows check_d7c735d0cee7_56.basis check_d7c735d0cee7_56.action = .yes :=
  recorded_iff check_d7c735d0cee7_56 e
example : tests check_d7c735d0cee7_56 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
