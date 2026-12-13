import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第五条（节选）　市人民政府根据省人民政府的授权对保护区实施统一管理，加强对保护区工作的领导，将保护区的发展纳入国民经济和社会发展计划，建立保护投入机制和生态补偿机制。
授权范围和办理记录
-/
def check_0f0b676b9184_5 : Rule :=
  ⟨"市人民政府", .authorization, "根据省人民政府的授权", "对保护区实施统一管理，加强对保护区工作的领导，将保护区的发展纳入国民经济和社会发展计划，建立保护投入机制和生态补偿机制"⟩
theorem rule_0f0b676b9184_5 (e : Evidence) :
    review check_0f0b676b9184_5 e = .recorded ↔ e.scope check_0f0b676b9184_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0f0b676b9184_5 e = .yes ∧ e.record check_0f0b676b9184_5.action = .yes ∧
      e.follows check_0f0b676b9184_5.basis check_0f0b676b9184_5.action = .yes :=
  recorded_iff check_0f0b676b9184_5 e
example : tests check_0f0b676b9184_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
