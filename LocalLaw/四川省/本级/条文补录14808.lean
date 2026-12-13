import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第五条（节选）　县级以上地方人民政府林草、城市园林绿化主管部门（以下简称古树名木主管部门）按照职责分工，负责本行政区域内古树名木保护和管理工作。
授权范围和办理记录
-/
def check_b4d576b45b1a_5 : Rule :=
  ⟨"县级以上地方人民政府林草、城市园林绿化主管部门（以下简称古树名木主管部门）", .authorization, "按照职责分工", "负责本行政区域内古树名木保护和管理工作"⟩
theorem rule_b4d576b45b1a_5 (e : Evidence) :
    review check_b4d576b45b1a_5 e = .recorded ↔ e.scope check_b4d576b45b1a_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b4d576b45b1a_5 e = .yes ∧ e.record check_b4d576b45b1a_5.action = .yes ∧
      e.follows check_b4d576b45b1a_5.basis check_b4d576b45b1a_5.action = .yes :=
  recorded_iff check_b4d576b45b1a_5 e
example : tests check_b4d576b45b1a_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
