import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第十六条（节选）　依据景区规划，确定游览期限、游览区域的游客接纳量，确保游客游览安全和质量。
明示办理依据和办理记录
-/
def check_aa508585ef3c_16 : Rule :=
  ⟨"", .standard, "依据景区规划", "确定游览期限、游览区域的游客接纳量，确保游客游览安全和质量"⟩
theorem rule_aa508585ef3c_16 (e : Evidence) :
    review check_aa508585ef3c_16 e = .recorded ↔ e.scope check_aa508585ef3c_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_aa508585ef3c_16 e = .yes ∧ e.record check_aa508585ef3c_16.action = .yes ∧
      e.follows check_aa508585ef3c_16.basis check_aa508585ef3c_16.action = .yes :=
  recorded_iff check_aa508585ef3c_16 e
example : tests check_aa508585ef3c_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
