import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第十六条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_7ec086671e9d_16 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_7ec086671e9d_16 (e : Evidence) :
    review check_7ec086671e9d_16 e = .recorded ↔ e.scope check_7ec086671e9d_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7ec086671e9d_16 e = .yes ∧ e.record check_7ec086671e9d_16.action = .yes ∧
      e.follows check_7ec086671e9d_16.basis check_7ec086671e9d_16.action = .yes :=
  recorded_iff check_7ec086671e9d_16 e
example : tests check_7ec086671e9d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第二十条（节选）　县（区）、乡镇（街道）、行政村（社区）按照有关规定建设新时代文明实践中心、所、站，保障正常运行。
明示办理依据和办理记录
-/
def check_43dc1652ebf3_20 : Rule :=
  ⟨"县（区）、乡镇（街道）、行政村（社区）", .standard, "按照有关规定", "建设新时代文明实践中心、所、站，保障正常运行"⟩
theorem rule_43dc1652ebf3_20 (e : Evidence) :
    review check_43dc1652ebf3_20 e = .recorded ↔ e.scope check_43dc1652ebf3_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_43dc1652ebf3_20 e = .yes ∧ e.record check_43dc1652ebf3_20.action = .yes ∧
      e.follows check_43dc1652ebf3_20.basis check_43dc1652ebf3_20.action = .yes :=
  recorded_iff check_43dc1652ebf3_20 e
example : tests check_43dc1652ebf3_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
