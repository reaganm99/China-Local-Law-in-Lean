import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第六十三条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_ceb1fe453721_63 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_ceb1fe453721_63 (e : Evidence) :
    review check_ceb1fe453721_63 e = .recorded ↔ e.scope check_ceb1fe453721_63.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ceb1fe453721_63 e = .yes ∧ e.record check_ceb1fe453721_63.action = .yes ∧
      e.follows check_ceb1fe453721_63.basis check_ceb1fe453721_63.action = .yes :=
  recorded_iff check_ceb1fe453721_63 e
example : tests check_ceb1fe453721_63 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第七十八条（节选）　常务委员会根据实际需要，设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_ceb1fe453721_78 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_ceb1fe453721_78 (e : Evidence) :
    review check_ceb1fe453721_78 e = .recorded ↔ e.scope check_ceb1fe453721_78.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ceb1fe453721_78 e = .yes ∧ e.record check_ceb1fe453721_78.action = .yes ∧
      e.follows check_ceb1fe453721_78.basis check_ceb1fe453721_78.action = .yes :=
  recorded_iff check_ceb1fe453721_78 e
example : tests check_ceb1fe453721_78 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第四十三条（节选）　市人民代表大会专门委员会主任委员、副主任委员和委员的人选，依照《地方组织法》的有关规定提名和通过。
明示办理依据和办理记录
-/
def check_62d3c5eccecc_43 : Rule :=
  ⟨"市人民代表大会专门委员会主任委员、副主任委员和委员的人选，", .standard, "依照《地方组织法》的有关规定", "提名和通过"⟩
theorem rule_62d3c5eccecc_43 (e : Evidence) :
    review check_62d3c5eccecc_43 e = .recorded ↔ e.scope check_62d3c5eccecc_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_62d3c5eccecc_43 e = .yes ∧ e.record check_62d3c5eccecc_43.action = .yes ∧
      e.follows check_62d3c5eccecc_43.basis check_62d3c5eccecc_43.action = .yes :=
  recorded_iff check_62d3c5eccecc_43 e
example : tests check_62d3c5eccecc_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
