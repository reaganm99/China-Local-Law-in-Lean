import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第五十二条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_344d81a25f43_52 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_344d81a25f43_52 (e : Evidence) :
    review check_344d81a25f43_52 e = .recorded ↔ e.scope check_344d81a25f43_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_344d81a25f43_52 e = .yes ∧ e.record check_344d81a25f43_52.action = .yes ∧
      e.follows check_344d81a25f43_52.basis check_344d81a25f43_52.action = .yes :=
  recorded_iff check_344d81a25f43_52 e
example : tests check_344d81a25f43_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第五十六条（节选）　常务委员会根据实际需要设立基层立法联系点，加强基层立法联系点建设，发挥基层立法联系点在践行全过程人民民主中的作用。
所据情况和办理记录
-/
def check_344d81a25f43_56 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，加强基层立法联系点建设，发挥基层立法联系点在践行全过程人民民主中的作用"⟩
theorem rule_344d81a25f43_56 (e : Evidence) :
    review check_344d81a25f43_56 e = .recorded ↔ e.scope check_344d81a25f43_56.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_344d81a25f43_56 e = .yes ∧ e.record check_344d81a25f43_56.action = .yes ∧
      e.follows check_344d81a25f43_56.basis check_344d81a25f43_56.action = .yes :=
  recorded_iff check_344d81a25f43_56 e
example : tests check_344d81a25f43_56 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
