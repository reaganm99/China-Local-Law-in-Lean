import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第五十条（节选）　常务委员会根据本市行政区域的具体情况和实际需要，编制本市立法规划和年度立法计划。
所据情况和办理记录
-/
def check_4fb05441b184_50 : Rule :=
  ⟨"常务委员会", .circumstance, "根据本市行政区域的具体情况和实际需要", "编制本市立法规划和年度立法计划"⟩
theorem rule_4fb05441b184_50 (e : Evidence) :
    review check_4fb05441b184_50 e = .recorded ↔ e.scope check_4fb05441b184_50.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4fb05441b184_50 e = .yes ∧ e.record check_4fb05441b184_50.action = .yes ∧
      e.follows check_4fb05441b184_50.basis check_4fb05441b184_50.action = .yes :=
  recorded_iff check_4fb05441b184_50 e
example : tests check_4fb05441b184_50 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
