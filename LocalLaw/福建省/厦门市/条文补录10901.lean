import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十九条（节选）　常务委员会根据维护法制统一的原则和改革发展的需要对法规进行清理。
所据情况和办理记录
-/
def check_1da5582e4105_69 : Rule :=
  ⟨"常务委员会", .circumstance, "根据维护法制统一的原则和改革发展的需要", "对法规进行清理"⟩
theorem rule_1da5582e4105_69 (e : Evidence) :
    review check_1da5582e4105_69 e = .recorded ↔ e.scope check_1da5582e4105_69.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1da5582e4105_69 e = .yes ∧ e.record check_1da5582e4105_69.action = .yes ∧
      e.follows check_1da5582e4105_69.basis check_1da5582e4105_69.action = .yes :=
  recorded_iff check_1da5582e4105_69 e
example : tests check_1da5582e4105_69 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第四条（节选）　厦门市人民政府（以下简称市人民政府）依照法律和本规定的原则，制定海洋功能区划和海洋经济发展规划，对海域使用实行统一管理。
明示办理依据和办理记录
-/
def check_f2cb1e6fbf80_4 : Rule :=
  ⟨"厦门市人民政府（以下简称市人民政府）", .standard, "依照法律和本规定的原则", "制定海洋功能区划和海洋经济发展规划，对海域使用实行统一管理"⟩
theorem rule_f2cb1e6fbf80_4 (e : Evidence) :
    review check_f2cb1e6fbf80_4 e = .recorded ↔ e.scope check_f2cb1e6fbf80_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f2cb1e6fbf80_4 e = .yes ∧ e.record check_f2cb1e6fbf80_4.action = .yes ∧
      e.follows check_f2cb1e6fbf80_4.basis check_f2cb1e6fbf80_4.action = .yes :=
  recorded_iff check_f2cb1e6fbf80_4 e
example : tests check_f2cb1e6fbf80_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第五十二条（节选）　市人民政府根据本规定制定实施细则。
明示办理依据和办理记录
-/
def check_19c266686d9d_52 : Rule :=
  ⟨"市人民政府", .standard, "根据本规定", "制定实施细则"⟩
theorem rule_19c266686d9d_52 (e : Evidence) :
    review check_19c266686d9d_52 e = .recorded ↔ e.scope check_19c266686d9d_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_19c266686d9d_52 e = .yes ∧ e.record check_19c266686d9d_52.action = .yes ∧
      e.follows check_19c266686d9d_52.basis check_19c266686d9d_52.action = .yes :=
  recorded_iff check_19c266686d9d_52 e
example : tests check_19c266686d9d_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第五十二条（节选）　市人民政府根据本条例制定实施办法。
明示办理依据和办理记录
-/
def check_8714938a5e45_52 : Rule :=
  ⟨"市人民政府", .standard, "根据本条例", "制定实施办法"⟩
theorem rule_8714938a5e45_52 (e : Evidence) :
    review check_8714938a5e45_52 e = .recorded ↔ e.scope check_8714938a5e45_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8714938a5e45_52 e = .yes ∧ e.record check_8714938a5e45_52.action = .yes ∧
      e.follows check_8714938a5e45_52.basis check_8714938a5e45_52.action = .yes :=
  recorded_iff check_8714938a5e45_52 e
example : tests check_8714938a5e45_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
