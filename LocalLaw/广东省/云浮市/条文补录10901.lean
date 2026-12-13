import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第七十二条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对立法工作的意见，充分发挥基层立法联系点在立法计划意见建议收集、法规草案征求意见、法规实施评估、法治宣传等方面的作用。
所据情况和办理记录
-/
def check_2a8025cadf57_72 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对立法工作的意见，充分发挥基层立法联系点在立法计划意见建议收集、法规草案征求意见、法规实施评估、法治宣传等方面的作用"⟩
theorem rule_2a8025cadf57_72 (e : Evidence) :
    review check_2a8025cadf57_72 e = .recorded ↔ e.scope check_2a8025cadf57_72.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2a8025cadf57_72 e = .yes ∧ e.record check_2a8025cadf57_72.action = .yes ∧
      e.follows check_2a8025cadf57_72.basis check_2a8025cadf57_72.action = .yes :=
  recorded_iff check_2a8025cadf57_72 e
example : tests check_2a8025cadf57_72 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
