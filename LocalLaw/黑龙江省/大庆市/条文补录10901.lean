import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第十三条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点和立法咨询专家库，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_11d725c005da_13 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点和立法咨询专家库，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_11d725c005da_13 (e : Evidence) :
    review check_11d725c005da_13 e = .recorded ↔ e.scope check_11d725c005da_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_11d725c005da_13 e = .yes ∧ e.record check_11d725c005da_13.action = .yes ∧
      e.follows check_11d725c005da_13.basis check_11d725c005da_13.action = .yes :=
  recorded_iff check_11d725c005da_13 e
example : tests check_11d725c005da_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第八十五条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议和修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_11d725c005da_85 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行审议和修改，提出地方性法规解释草案表决稿"⟩
theorem rule_11d725c005da_85 (e : Evidence) :
    review check_11d725c005da_85 e = .recorded ↔ e.scope check_11d725c005da_85.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_11d725c005da_85 e = .yes ∧ e.record check_11d725c005da_85.action = .yes ∧
      e.follows check_11d725c005da_85.basis check_11d725c005da_85.action = .yes :=
  recorded_iff check_11d725c005da_85 e
example : tests check_11d725c005da_85 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九十六条（节选）　对地方性法规、规章以及规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_11d725c005da_96 : Rule :=
  ⟨"对地方性法规、规章以及规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_11d725c005da_96 (e : Evidence) :
    review check_11d725c005da_96 e = .recorded ↔ e.scope check_11d725c005da_96.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_11d725c005da_96 e = .yes ∧ e.record check_11d725c005da_96.action = .yes ∧
      e.follows check_11d725c005da_96.basis check_11d725c005da_96.action = .yes :=
  recorded_iff check_11d725c005da_96 e
example : tests check_11d725c005da_96 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第十四条（节选）　县（区）人民政府城市管理部门按照国家、省规定的收费项目和标准，向经营者收取费用，出具正规票据。
明示办理依据和办理记录
-/
def check_c74c73cc40bd_14 : Rule :=
  ⟨"县（区）人民政府城市管理部门", .standard, "按照国家、省规定的收费项目和标准", "向经营者收取费用，出具正规票据"⟩
theorem rule_c74c73cc40bd_14 (e : Evidence) :
    review check_c74c73cc40bd_14 e = .recorded ↔ e.scope check_c74c73cc40bd_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c74c73cc40bd_14 e = .yes ∧ e.record check_c74c73cc40bd_14.action = .yes ∧
      e.follows check_c74c73cc40bd_14.basis check_c74c73cc40bd_14.action = .yes :=
  recorded_iff check_c74c73cc40bd_14 e
example : tests check_c74c73cc40bd_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
