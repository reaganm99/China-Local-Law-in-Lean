import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第五十六条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_ac889c8e4b5b_56 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_ac889c8e4b5b_56 (e : Evidence) :
    review check_ac889c8e4b5b_56 e = .recorded ↔ e.scope check_ac889c8e4b5b_56.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ac889c8e4b5b_56 e = .yes ∧ e.record check_ac889c8e4b5b_56.action = .yes ∧
      e.follows check_ac889c8e4b5b_56.basis check_ac889c8e4b5b_56.action = .yes :=
  recorded_iff check_ac889c8e4b5b_56 e
example : tests check_ac889c8e4b5b_56 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
