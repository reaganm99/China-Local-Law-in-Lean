import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第四十二条（节选）　本市城市管理综合执法体制改革对政府有关部门物业监督管理职责作出调整的，按照调整后的部门职责执行。
授权范围和办理记录
-/
def check_cde8c0d8a177_42 : Rule :=
  ⟨"本市城市管理综合执法体制改革对政府有关部门物业监督管理职责作出调整的，", .authorization, "按照调整后的部门职责", "执行"⟩
theorem rule_cde8c0d8a177_42 (e : Evidence) :
    review check_cde8c0d8a177_42 e = .recorded ↔ e.scope check_cde8c0d8a177_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cde8c0d8a177_42 e = .yes ∧ e.record check_cde8c0d8a177_42.action = .yes ∧
      e.follows check_cde8c0d8a177_42.basis check_cde8c0d8a177_42.action = .yes :=
  recorded_iff check_cde8c0d8a177_42 e
example : tests check_cde8c0d8a177_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
