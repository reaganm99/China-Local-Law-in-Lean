import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第五十四条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出解释草案表决稿。
所据情况和办理记录
-/
def check_84393de6381b_54 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行统一审议，提出解释草案表决稿"⟩
theorem rule_84393de6381b_54 (e : Evidence) :
    review check_84393de6381b_54 e = .recorded ↔ e.scope check_84393de6381b_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84393de6381b_54 e = .yes ∧ e.record check_84393de6381b_54.action = .yes ∧
      e.follows check_84393de6381b_54.basis check_84393de6381b_54.action = .yes :=
  recorded_iff check_84393de6381b_54 e
example : tests check_84393de6381b_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第六十六条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_84393de6381b_66 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_84393de6381b_66 (e : Evidence) :
    review check_84393de6381b_66 e = .recorded ↔ e.scope check_84393de6381b_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84393de6381b_66 e = .yes ∧ e.record check_84393de6381b_66.action = .yes ∧
      e.follows check_84393de6381b_66.basis check_84393de6381b_66.action = .yes :=
  recorded_iff check_84393de6381b_66 e
example : tests check_84393de6381b_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第六十九条（节选）　市人民代表大会常务委员会按照《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》审查报送备案的政府规章和其他规范性文件。
明示办理依据和办理记录
-/
def check_84393de6381b_69 : Rule :=
  ⟨"市人民代表大会常务委员会", .standard, "按照《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》", "审查报送备案的政府规章和其他规范性文件"⟩
theorem rule_84393de6381b_69 (e : Evidence) :
    review check_84393de6381b_69 e = .recorded ↔ e.scope check_84393de6381b_69.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84393de6381b_69 e = .yes ∧ e.record check_84393de6381b_69.action = .yes ∧
      e.follows check_84393de6381b_69.basis check_84393de6381b_69.action = .yes :=
  recorded_iff check_84393de6381b_69 e
example : tests check_84393de6381b_69 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
