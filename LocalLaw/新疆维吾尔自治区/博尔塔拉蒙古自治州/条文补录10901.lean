import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第五十四条（节选）　对自治条例、单行条例、地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_1d541eeecafa_54 : Rule :=
  ⟨"对自治条例、单行条例、地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_1d541eeecafa_54 (e : Evidence) :
    review check_1d541eeecafa_54 e = .recorded ↔ e.scope check_1d541eeecafa_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1d541eeecafa_54 e = .yes ∧ e.record check_1d541eeecafa_54.action = .yes ∧
      e.follows check_1d541eeecafa_54.basis check_1d541eeecafa_54.action = .yes :=
  recorded_iff check_1d541eeecafa_54 e
example : tests check_1d541eeecafa_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
