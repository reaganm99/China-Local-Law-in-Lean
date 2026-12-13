import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第五十九条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_b2c79f8cedf7_59 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_b2c79f8cedf7_59 (e : Evidence) :
    review check_b2c79f8cedf7_59 e = .recorded ↔ e.scope check_b2c79f8cedf7_59.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b2c79f8cedf7_59 e = .yes ∧ e.record check_b2c79f8cedf7_59.action = .yes ∧
      e.follows check_b2c79f8cedf7_59.basis check_b2c79f8cedf7_59.action = .yes :=
  recorded_iff check_b2c79f8cedf7_59 e
example : tests check_b2c79f8cedf7_59 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第六十八条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_b2c79f8cedf7_68 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_b2c79f8cedf7_68 (e : Evidence) :
    review check_b2c79f8cedf7_68 e = .recorded ↔ e.scope check_b2c79f8cedf7_68.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b2c79f8cedf7_68 e = .yes ∧ e.record check_b2c79f8cedf7_68.action = .yes ∧
      e.follows check_b2c79f8cedf7_68.basis check_b2c79f8cedf7_68.action = .yes :=
  recorded_iff check_b2c79f8cedf7_68 e
example : tests check_b2c79f8cedf7_68 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
