import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第五条（节选）　县级以上人民政府及其有关部门按照各自职责对企业民主管理工作进行监督。
授权范围和办理记录
-/
def check_4217b32fbe9f_5 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .authorization, "按照各自职责", "对企业民主管理工作进行监督"⟩
theorem rule_4217b32fbe9f_5 (e : Evidence) :
    review check_4217b32fbe9f_5 e = .recorded ↔ e.scope check_4217b32fbe9f_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4217b32fbe9f_5 e = .yes ∧ e.record check_4217b32fbe9f_5.action = .yes ∧
      e.follows check_4217b32fbe9f_5.basis check_4217b32fbe9f_5.action = .yes :=
  recorded_iff check_4217b32fbe9f_5 e
example : tests check_4217b32fbe9f_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
