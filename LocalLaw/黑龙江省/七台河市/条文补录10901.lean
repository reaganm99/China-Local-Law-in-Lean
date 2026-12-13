import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第十二条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众、有关方面对地方性法规草案以及立法工作的意见。
所据情况和办理记录
-/
def check_d623301e6458_12 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众、有关方面对地方性法规草案以及立法工作的意见"⟩
theorem rule_d623301e6458_12 (e : Evidence) :
    review check_d623301e6458_12 e = .recorded ↔ e.scope check_d623301e6458_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d623301e6458_12 e = .yes ∧ e.record check_d623301e6458_12.action = .yes ∧
      e.follows check_d623301e6458_12.basis check_d623301e6458_12.action = .yes :=
  recorded_iff check_d623301e6458_12 e
example : tests check_d623301e6458_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第八十三条（节选）　常务委员会会议审议地方性法规解释案时，法制委员会根据常务委员会组成人员的意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_d623301e6458_83 : Rule :=
  ⟨"常务委员会会议审议地方性法规解释案时，法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_d623301e6458_83 (e : Evidence) :
    review check_d623301e6458_83 e = .recorded ↔ e.scope check_d623301e6458_83.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d623301e6458_83 e = .yes ∧ e.record check_d623301e6458_83.action = .yes ∧
      e.follows check_d623301e6458_83.basis check_d623301e6458_83.action = .yes :=
  recorded_iff check_d623301e6458_83 e
example : tests check_d623301e6458_83 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第九十二条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_d623301e6458_92 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_d623301e6458_92 (e : Evidence) :
    review check_d623301e6458_92 e = .recorded ↔ e.scope check_d623301e6458_92.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d623301e6458_92 e = .yes ∧ e.record check_d623301e6458_92.action = .yes ∧
      e.follows check_d623301e6458_92.basis check_d623301e6458_92.action = .yes :=
  recorded_iff check_d623301e6458_92 e
example : tests check_d623301e6458_92 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
