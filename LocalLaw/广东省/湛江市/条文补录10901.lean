import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第六十九条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_8f14e4ea4198_69 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_8f14e4ea4198_69 (e : Evidence) :
    review check_8f14e4ea4198_69 e = .recorded ↔ e.scope check_8f14e4ea4198_69.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8f14e4ea4198_69 e = .yes ∧ e.record check_8f14e4ea4198_69.action = .yes ∧
      e.follows check_8f14e4ea4198_69.basis check_8f14e4ea4198_69.action = .yes :=
  recorded_iff check_8f14e4ea4198_69 e
example : tests check_8f14e4ea4198_69 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第七十八条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_8f14e4ea4198_78 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行修改，提出法规解释草案表决稿"⟩
theorem rule_8f14e4ea4198_78 (e : Evidence) :
    review check_8f14e4ea4198_78 e = .recorded ↔ e.scope check_8f14e4ea4198_78.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8f14e4ea4198_78 e = .yes ∧ e.record check_8f14e4ea4198_78.action = .yes ∧
      e.follows check_8f14e4ea4198_78.basis check_8f14e4ea4198_78.action = .yes :=
  recorded_iff check_8f14e4ea4198_78 e
example : tests check_8f14e4ea4198_78 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第八十三条（节选）　对地方性法规、地方政府规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_8f14e4ea4198_83 : Rule :=
  ⟨"对地方性法规、地方政府规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_8f14e4ea4198_83 (e : Evidence) :
    review check_8f14e4ea4198_83 e = .recorded ↔ e.scope check_8f14e4ea4198_83.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8f14e4ea4198_83 e = .yes ∧ e.record check_8f14e4ea4198_83.action = .yes ∧
      e.follows check_8f14e4ea4198_83.basis check_8f14e4ea4198_83.action = .yes :=
  recorded_iff check_8f14e4ea4198_83 e
example : tests check_8f14e4ea4198_83 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
