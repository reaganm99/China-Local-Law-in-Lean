import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第十六条（节选）　立法项目库、五年立法规划、年度立法计划根据形势发展需要实行动态管理、按需更新、同步调整。
所据情况和办理记录
-/
def check_e170ceb835b4_16 : Rule :=
  ⟨"立法项目库、五年立法规划、年度立法计划", .circumstance, "根据形势发展需要", "实行动态管理、按需更新、同步调整"⟩
theorem rule_e170ceb835b4_16 (e : Evidence) :
    review check_e170ceb835b4_16 e = .recorded ↔ e.scope check_e170ceb835b4_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e170ceb835b4_16 e = .yes ∧ e.record check_e170ceb835b4_16.action = .yes ∧
      e.follows check_e170ceb835b4_16.basis check_e170ceb835b4_16.action = .yes :=
  recorded_iff check_e170ceb835b4_16 e
example : tests check_e170ceb835b4_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
