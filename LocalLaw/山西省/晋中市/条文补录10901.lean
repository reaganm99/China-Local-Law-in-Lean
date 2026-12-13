import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第六十九条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_f3155e3327e6_69 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_f3155e3327e6_69 (e : Evidence) :
    review check_f3155e3327e6_69 e = .recorded ↔ e.scope check_f3155e3327e6_69.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f3155e3327e6_69 e = .yes ∧ e.record check_f3155e3327e6_69.action = .yes ∧
      e.follows check_f3155e3327e6_69.basis check_f3155e3327e6_69.action = .yes :=
  recorded_iff check_f3155e3327e6_69 e
example : tests check_f3155e3327e6_69 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
