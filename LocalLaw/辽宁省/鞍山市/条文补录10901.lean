import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第六条（节选）　市人民代表大会常务委员会（以下简称常务委员会）根据实际需要设立基层立法联系点和立法咨询专家库，深入听取基层群众、专家学者和有关方面对地方性法规草案和立法工作的意见，完善地方立法支持体系。
所据情况和办理记录
-/
def check_f9df89fcc933_6 : Rule :=
  ⟨"市人民代表大会常务委员会（以下简称常务委员会）", .circumstance, "根据实际需要", "设立基层立法联系点和立法咨询专家库，深入听取基层群众、专家学者和有关方面对地方性法规草案和立法工作的意见，完善地方立法支持体系"⟩
theorem rule_f9df89fcc933_6 (e : Evidence) :
    review check_f9df89fcc933_6 e = .recorded ↔ e.scope check_f9df89fcc933_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f9df89fcc933_6 e = .yes ∧ e.record check_f9df89fcc933_6.action = .yes ∧
      e.follows check_f9df89fcc933_6.basis check_f9df89fcc933_6.action = .yes :=
  recorded_iff check_f9df89fcc933_6 e
example : tests check_f9df89fcc933_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第二条（节选）　市人民政府按照《玉佛山风景名胜区总体规划》划定的范围，予以公示，并标界立碑。
明示办理依据和办理记录
-/
def check_f9b6e26766b2_2 : Rule :=
  ⟨"市人民政府", .standard, "按照《玉佛山风景名胜区总体规划》划定的范围", "予以公示，并标界立碑"⟩
theorem rule_f9b6e26766b2_2 (e : Evidence) :
    review check_f9b6e26766b2_2 e = .recorded ↔ e.scope check_f9b6e26766b2_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f9b6e26766b2_2 e = .yes ∧ e.record check_f9b6e26766b2_2.action = .yes ∧
      e.follows check_f9b6e26766b2_2.basis check_f9b6e26766b2_2.action = .yes :=
  recorded_iff check_f9b6e26766b2_2 e
example : tests check_f9b6e26766b2_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
