import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第三十条（节选）　行政监察机关依照管理权限，对行政执法机关错案和执法过错责任人的查处情况进行监督。
授权范围和办理记录
-/
def check_cf68aa3299a4_30 : Rule :=
  ⟨"行政监察机关", .authorization, "依照管理权限", "对行政执法机关错案和执法过错责任人的查处情况进行监督"⟩
theorem rule_cf68aa3299a4_30 (e : Evidence) :
    review check_cf68aa3299a4_30 e = .recorded ↔ e.scope check_cf68aa3299a4_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cf68aa3299a4_30 e = .yes ∧ e.record check_cf68aa3299a4_30.action = .yes ∧
      e.follows check_cf68aa3299a4_30.basis check_cf68aa3299a4_30.action = .yes :=
  recorded_iff check_cf68aa3299a4_30 e
example : tests check_cf68aa3299a4_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
