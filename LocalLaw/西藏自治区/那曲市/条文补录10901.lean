import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第七十四条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见建议。
所据情况和办理记录
-/
def check_ad4a4313dbf9_74 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见建议"⟩
theorem rule_ad4a4313dbf9_74 (e : Evidence) :
    review check_ad4a4313dbf9_74 e = .recorded ↔ e.scope check_ad4a4313dbf9_74.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ad4a4313dbf9_74 e = .yes ∧ e.record check_ad4a4313dbf9_74.action = .yes ∧
      e.follows check_ad4a4313dbf9_74.basis check_ad4a4313dbf9_74.action = .yes :=
  recorded_iff check_ad4a4313dbf9_74 e
example : tests check_ad4a4313dbf9_74 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第七十七条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_ad4a4313dbf9_77 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_ad4a4313dbf9_77 (e : Evidence) :
    review check_ad4a4313dbf9_77 e = .recorded ↔ e.scope check_ad4a4313dbf9_77.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ad4a4313dbf9_77 e = .yes ∧ e.record check_ad4a4313dbf9_77.action = .yes ∧
      e.follows check_ad4a4313dbf9_77.basis check_ad4a4313dbf9_77.action = .yes :=
  recorded_iff check_ad4a4313dbf9_77 e
example : tests check_ad4a4313dbf9_77 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
