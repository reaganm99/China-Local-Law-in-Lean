import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第五十五条（节选）　地方性法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_ccda66aa0b63_55 : Rule :=
  ⟨"地方性法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_ccda66aa0b63_55 (e : Evidence) :
    review check_ccda66aa0b63_55 e = .recorded ↔ e.scope check_ccda66aa0b63_55.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ccda66aa0b63_55 e = .yes ∧ e.record check_ccda66aa0b63_55.action = .yes ∧
      e.follows check_ccda66aa0b63_55.basis check_ccda66aa0b63_55.action = .yes :=
  recorded_iff check_ccda66aa0b63_55 e
example : tests check_ccda66aa0b63_55 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
