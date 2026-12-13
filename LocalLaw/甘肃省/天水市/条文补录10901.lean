import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第五十七条（节选）　地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_ff11cf0aafc1_57 : Rule :=
  ⟨"地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行统一审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_ff11cf0aafc1_57 (e : Evidence) :
    review check_ff11cf0aafc1_57 e = .recorded ↔ e.scope check_ff11cf0aafc1_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff11cf0aafc1_57 e = .yes ∧ e.record check_ff11cf0aafc1_57.action = .yes ∧
      e.follows check_ff11cf0aafc1_57.basis check_ff11cf0aafc1_57.action = .yes :=
  recorded_iff check_ff11cf0aafc1_57 e
example : tests check_ff11cf0aafc1_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
