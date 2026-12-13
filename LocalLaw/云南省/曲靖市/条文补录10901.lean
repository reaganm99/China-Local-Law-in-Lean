import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第十四条（节选）　法制工作委员会按照市人大常委会的要求，督促立法规划和年度立法计划的落实。
明示办理依据和办理记录
-/
def check_79d7e9ae22cb_14 : Rule :=
  ⟨"法制工作委员会", .standard, "按照市人大常委会的要求", "督促立法规划和年度立法计划的落实"⟩
theorem rule_79d7e9ae22cb_14 (e : Evidence) :
    review check_79d7e9ae22cb_14 e = .recorded ↔ e.scope check_79d7e9ae22cb_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_79d7e9ae22cb_14 e = .yes ∧ e.record check_79d7e9ae22cb_14.action = .yes ∧
      e.follows check_79d7e9ae22cb_14.basis check_79d7e9ae22cb_14.action = .yes :=
  recorded_iff check_79d7e9ae22cb_14 e
example : tests check_79d7e9ae22cb_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七十八条（节选）　市人大常委会根据实际需要设立基层立法联系点，推动基层立法联系点与各级人大代表履职平台融合建设，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_79d7e9ae22cb_78 : Rule :=
  ⟨"市人大常委会", .circumstance, "根据实际需要", "设立基层立法联系点，推动基层立法联系点与各级人大代表履职平台融合建设，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_79d7e9ae22cb_78 (e : Evidence) :
    review check_79d7e9ae22cb_78 e = .recorded ↔ e.scope check_79d7e9ae22cb_78.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_79d7e9ae22cb_78 e = .yes ∧ e.record check_79d7e9ae22cb_78.action = .yes ∧
      e.follows check_79d7e9ae22cb_78.basis check_79d7e9ae22cb_78.action = .yes :=
  recorded_iff check_79d7e9ae22cb_78 e
example : tests check_79d7e9ae22cb_78 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第三十九条（节选）　储备地块和待建地块分别由土地储备管理机构和土地权属单位依照本条例进行管理。
明示办理依据和办理记录
-/
def check_cb872867fa85_39 : Rule :=
  ⟨"储备地块和待建地块分别由土地储备管理机构和土地权属单位", .standard, "依照本条例", "进行管理"⟩
theorem rule_cb872867fa85_39 (e : Evidence) :
    review check_cb872867fa85_39 e = .recorded ↔ e.scope check_cb872867fa85_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cb872867fa85_39 e = .yes ∧ e.record check_cb872867fa85_39.action = .yes ∧
      e.follows check_cb872867fa85_39.basis check_cb872867fa85_39.action = .yes :=
  recorded_iff check_cb872867fa85_39 e
example : tests check_cb872867fa85_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
