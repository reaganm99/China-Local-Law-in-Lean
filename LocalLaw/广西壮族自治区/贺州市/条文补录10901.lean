import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第三十九条（节选）　常务委员会法制工作机构根据常务委员会组成人员的审议意见和各方面提出的意见进行研究，向法制监察司法委员会提出法规草案建议修改稿。
所据情况和办理记录
-/
def check_89df44f09412_39 : Rule :=
  ⟨"常务委员会法制工作机构", .circumstance, "根据常务委员会组成人员的审议意见和各方面提出的意见", "进行研究，向法制监察司法委员会提出法规草案建议修改稿"⟩
theorem rule_89df44f09412_39 (e : Evidence) :
    review check_89df44f09412_39 e = .recorded ↔ e.scope check_89df44f09412_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_89df44f09412_39 e = .yes ∧ e.record check_89df44f09412_39.action = .yes ∧
      e.follows check_89df44f09412_39.basis check_89df44f09412_39.action = .yes :=
  recorded_iff check_89df44f09412_39 e
example : tests check_89df44f09412_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第六十八条（节选）　常务委员会根据立法工作需要，设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_89df44f09412_68 : Rule :=
  ⟨"常务委员会", .circumstance, "根据立法工作需要", "设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_89df44f09412_68 (e : Evidence) :
    review check_89df44f09412_68 e = .recorded ↔ e.scope check_89df44f09412_68.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_89df44f09412_68 e = .yes ∧ e.record check_89df44f09412_68.action = .yes ∧
      e.follows check_89df44f09412_68.basis check_89df44f09412_68.action = .yes :=
  recorded_iff check_89df44f09412_68 e
example : tests check_89df44f09412_68 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
