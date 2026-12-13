import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第五十五条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_611093d40eb6_55 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_611093d40eb6_55 (e : Evidence) :
    review check_611093d40eb6_55 e = .recorded ↔ e.scope check_611093d40eb6_55.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_611093d40eb6_55 e = .yes ∧ e.record check_611093d40eb6_55.action = .yes ∧
      e.follows check_611093d40eb6_55.basis check_611093d40eb6_55.action = .yes :=
  recorded_iff check_611093d40eb6_55 e
example : tests check_611093d40eb6_55 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第七十三条（节选）　常务委员会根据立法工作需要，设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_611093d40eb6_73 : Rule :=
  ⟨"常务委员会", .circumstance, "根据立法工作需要", "设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_611093d40eb6_73 (e : Evidence) :
    review check_611093d40eb6_73 e = .recorded ↔ e.scope check_611093d40eb6_73.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_611093d40eb6_73 e = .yes ∧ e.record check_611093d40eb6_73.action = .yes ∧
      e.follows check_611093d40eb6_73.basis check_611093d40eb6_73.action = .yes :=
  recorded_iff check_611093d40eb6_73 e
example : tests check_611093d40eb6_73 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
