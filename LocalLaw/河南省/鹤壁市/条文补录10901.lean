import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第五条（节选）　发展改革、工业和信息化、财政、人力资源社会保障、自然资源规划、住房城乡建设、市场监管等有关部门，按照各自职责做好居家社区养老服务工作。
授权范围和办理记录
-/
def check_cf4b205d10d3_5 : Rule :=
  ⟨"发展改革、工业和信息化、财政、人力资源社会保障、自然资源规划、住房城乡建设、市场监管等有关部门，", .authorization, "按照各自职责", "做好居家社区养老服务工作"⟩
theorem rule_cf4b205d10d3_5 (e : Evidence) :
    review check_cf4b205d10d3_5 e = .recorded ↔ e.scope check_cf4b205d10d3_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cf4b205d10d3_5 e = .yes ∧ e.record check_cf4b205d10d3_5.action = .yes ∧
      e.follows check_cf4b205d10d3_5.basis check_cf4b205d10d3_5.action = .yes :=
  recorded_iff check_cf4b205d10d3_5 e
example : tests check_cf4b205d10d3_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
