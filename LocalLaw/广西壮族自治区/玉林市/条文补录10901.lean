import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第六十三条（节选）　地方性法规解释草案经市人民代表大会常务委员会会议审议，由监察法制和司法委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_ff8c0b74d175_63 : Rule :=
  ⟨"地方性法规解释草案经市人民代表大会常务委员会会议审议，由监察法制和司法委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_ff8c0b74d175_63 (e : Evidence) :
    review check_ff8c0b74d175_63 e = .recorded ↔ e.scope check_ff8c0b74d175_63.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff8c0b74d175_63 e = .yes ∧ e.record check_ff8c0b74d175_63.action = .yes ∧
      e.follows check_ff8c0b74d175_63.basis check_ff8c0b74d175_63.action = .yes :=
  recorded_iff check_ff8c0b74d175_63 e
example : tests check_ff8c0b74d175_63 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第八十一条（节选）　市人民代表大会常务委员会根据立法工作需要，设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_ff8c0b74d175_81 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据立法工作需要", "设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_ff8c0b74d175_81 (e : Evidence) :
    review check_ff8c0b74d175_81 e = .recorded ↔ e.scope check_ff8c0b74d175_81.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff8c0b74d175_81 e = .yes ∧ e.record check_ff8c0b74d175_81.action = .yes ∧
      e.follows check_ff8c0b74d175_81.basis check_ff8c0b74d175_81.action = .yes :=
  recorded_iff check_ff8c0b74d175_81 e
example : tests check_ff8c0b74d175_81 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
