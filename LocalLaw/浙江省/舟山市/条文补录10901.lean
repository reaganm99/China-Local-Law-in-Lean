import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第五十七条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_f406f8e72cc4_57 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_f406f8e72cc4_57 (e : Evidence) :
    review check_f406f8e72cc4_57 e = .recorded ↔ e.scope check_f406f8e72cc4_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f406f8e72cc4_57 e = .yes ∧ e.record check_f406f8e72cc4_57.action = .yes ∧
      e.follows check_f406f8e72cc4_57.basis check_f406f8e72cc4_57.action = .yes :=
  recorded_iff check_f406f8e72cc4_57 e
example : tests check_f406f8e72cc4_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第十一条（节选）　核心景区具体范围按照国务院批准的《普陀山风景名胜区总体规划》确定。
明示办理依据和办理记录
-/
def check_c9b5e131215f_11 : Rule :=
  ⟨"核心景区具体范围", .standard, "按照国务院批准的《普陀山风景名胜区总体规划》", "确定"⟩
theorem rule_c9b5e131215f_11 (e : Evidence) :
    review check_c9b5e131215f_11 e = .recorded ↔ e.scope check_c9b5e131215f_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c9b5e131215f_11 e = .yes ∧ e.record check_c9b5e131215f_11.action = .yes ∧
      e.follows check_c9b5e131215f_11.basis check_c9b5e131215f_11.action = .yes :=
  recorded_iff check_c9b5e131215f_11 e
example : tests check_c9b5e131215f_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
