import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第二条（节选）　自治州人民代表大会及其常务委员会依据法定职权制定、修改、废止和解释自治条例、单行条例、地方性法规以及相关立法活动，适用本条例。
授权范围和办理记录
-/
def check_210033aa5c82_2 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会", .authorization, "依据法定职权", "制定、修改、废止和解释自治条例、单行条例、地方性法规以及相关立法活动，适用本条例"⟩
theorem rule_210033aa5c82_2 (e : Evidence) :
    review check_210033aa5c82_2 e = .recorded ↔ e.scope check_210033aa5c82_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_210033aa5c82_2 e = .yes ∧ e.record check_210033aa5c82_2.action = .yes ∧
      e.follows check_210033aa5c82_2.basis check_210033aa5c82_2.action = .yes :=
  recorded_iff check_210033aa5c82_2 e
example : tests check_210033aa5c82_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第四十九条（节选）　自治条例、单行条例、地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出自治条例、单行条例、地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_210033aa5c82_49 : Rule :=
  ⟨"自治条例、单行条例、地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出自治条例、单行条例、地方性法规解释草案表决稿"⟩
theorem rule_210033aa5c82_49 (e : Evidence) :
    review check_210033aa5c82_49 e = .recorded ↔ e.scope check_210033aa5c82_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_210033aa5c82_49 e = .yes ∧ e.record check_210033aa5c82_49.action = .yes ∧
      e.follows check_210033aa5c82_49.basis check_210033aa5c82_49.action = .yes :=
  recorded_iff check_210033aa5c82_49 e
example : tests check_210033aa5c82_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
