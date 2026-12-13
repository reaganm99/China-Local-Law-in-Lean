import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第九条（节选）　宣传、农业和农村工作、教育、人力资源和社会保障、交通运输、林业、文化、旅游、工商行政管理、体育、铁路、民航等部门和工会、共青团、妇联等团体，按照各自职责做好爱国卫生相关工作。
授权范围和办理记录
-/
def check_798d0aa54709_9 : Rule :=
  ⟨"宣传、农业和农村工作、教育、人力资源和社会保障、交通运输、林业、文化、旅游、工商行政管理、体育、铁路、民航等部门和工会、共青团、妇联等团体，", .authorization, "按照各自职责", "做好爱国卫生相关工作"⟩
theorem rule_798d0aa54709_9 (e : Evidence) :
    review check_798d0aa54709_9 e = .recorded ↔ e.scope check_798d0aa54709_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_798d0aa54709_9 e = .yes ∧ e.record check_798d0aa54709_9.action = .yes ∧
      e.follows check_798d0aa54709_9.basis check_798d0aa54709_9.action = .yes :=
  recorded_iff check_798d0aa54709_9 e
example : tests check_798d0aa54709_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
