import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第十条（节选）　农村集中式饮用水水源保护区划定标准，按照《饮用水水源保护区划分技术规范》执行。
明示办理依据和办理记录
-/
def check_8221f45b0d5c_10 : Rule :=
  ⟨"农村集中式饮用水水源保护区划定标准，", .standard, "按照《饮用水水源保护区划分技术规范》", "执行"⟩
theorem rule_8221f45b0d5c_10 (e : Evidence) :
    review check_8221f45b0d5c_10 e = .recorded ↔ e.scope check_8221f45b0d5c_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8221f45b0d5c_10 e = .yes ∧ e.record check_8221f45b0d5c_10.action = .yes ∧
      e.follows check_8221f45b0d5c_10.basis check_8221f45b0d5c_10.action = .yes :=
  recorded_iff check_8221f45b0d5c_10 e
example : tests check_8221f45b0d5c_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第五十五条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_a8ca1805338b_55 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_a8ca1805338b_55 (e : Evidence) :
    review check_a8ca1805338b_55 e = .recorded ↔ e.scope check_a8ca1805338b_55.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a8ca1805338b_55 e = .yes ∧ e.record check_a8ca1805338b_55.action = .yes ∧
      e.follows check_a8ca1805338b_55.basis check_a8ca1805338b_55.action = .yes :=
  recorded_iff check_a8ca1805338b_55 e
example : tests check_a8ca1805338b_55 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
