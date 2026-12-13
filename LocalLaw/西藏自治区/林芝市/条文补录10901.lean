import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第三十五条（节选）　市人民代表大会审议地方性法规，按照《林芝市地方立法条例》执行。
明示办理依据和办理记录
-/
def check_bbf407120c28_35 : Rule :=
  ⟨"市人民代表大会审议地方性法规，", .standard, "按照《林芝市地方立法条例》", "执行"⟩
theorem rule_bbf407120c28_35 (e : Evidence) :
    review check_bbf407120c28_35 e = .recorded ↔ e.scope check_bbf407120c28_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bbf407120c28_35 e = .yes ∧ e.record check_bbf407120c28_35.action = .yes ∧
      e.follows check_bbf407120c28_35.basis check_bbf407120c28_35.action = .yes :=
  recorded_iff check_bbf407120c28_35 e
example : tests check_bbf407120c28_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见建议。
所据情况和办理记录
-/
def check_50e926db5f3d_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见建议"⟩
theorem rule_50e926db5f3d_8 (e : Evidence) :
    review check_50e926db5f3d_8 e = .recorded ↔ e.scope check_50e926db5f3d_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_50e926db5f3d_8 e = .yes ∧ e.record check_50e926db5f3d_8.action = .yes ∧
      e.follows check_50e926db5f3d_8.basis check_50e926db5f3d_8.action = .yes :=
  recorded_iff check_50e926db5f3d_8 e
example : tests check_50e926db5f3d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第十三条（节选）　红色文化资源保护利用专家委员会按照认定标准和程序进行评审，提出拟列入红色文化资源名录的建议名单。
明示办理依据和办理记录
-/
def check_baf2b0814e43_13 : Rule :=
  ⟨"红色文化资源保护利用专家委员会", .standard, "按照认定标准和程序", "进行评审，提出拟列入红色文化资源名录的建议名单"⟩
theorem rule_baf2b0814e43_13 (e : Evidence) :
    review check_baf2b0814e43_13 e = .recorded ↔ e.scope check_baf2b0814e43_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_baf2b0814e43_13 e = .yes ∧ e.record check_baf2b0814e43_13.action = .yes ∧
      e.follows check_baf2b0814e43_13.basis check_baf2b0814e43_13.action = .yes :=
  recorded_iff check_baf2b0814e43_13 e
example : tests check_baf2b0814e43_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
