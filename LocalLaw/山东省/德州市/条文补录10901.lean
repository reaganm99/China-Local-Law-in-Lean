import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第五十一条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，加强与基层立法联系点的联系与指导，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见。
所据情况和办理记录
-/
def check_36473c9b213a_51 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，加强与基层立法联系点的联系与指导，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见"⟩
theorem rule_36473c9b213a_51 (e : Evidence) :
    review check_36473c9b213a_51 e = .recorded ↔ e.scope check_36473c9b213a_51.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_36473c9b213a_51 e = .yes ∧ e.record check_36473c9b213a_51.action = .yes ∧
      e.follows check_36473c9b213a_51.basis check_36473c9b213a_51.action = .yes :=
  recorded_iff check_36473c9b213a_51 e
example : tests check_36473c9b213a_51 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第七十条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_36473c9b213a_70 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_36473c9b213a_70 (e : Evidence) :
    review check_36473c9b213a_70 e = .recorded ↔ e.scope check_36473c9b213a_70.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_36473c9b213a_70 e = .yes ∧ e.record check_36473c9b213a_70.action = .yes ∧
      e.follows check_36473c9b213a_70.basis check_36473c9b213a_70.action = .yes :=
  recorded_iff check_36473c9b213a_70 e
example : tests check_36473c9b213a_70 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
