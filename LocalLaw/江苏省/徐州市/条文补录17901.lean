import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第十九条（节选）　城乡规划的实施，实行规划许可、验线、验基础、规划核实等制度。
制度和政策行动的记录与成效分核
-/
def check_759c76a728db_19 : Rule :=
  ⟨"城乡规划的实施，", ["实行"], "规划许可、验线、验基础、规划核实等制度"⟩
theorem rule_759c76a728db_19 (e : Evidence) (f : String → Fact) :
    ((review check_759c76a728db_19 e).1 = .recorded ↔
      check_759c76a728db_19.verbs ≠ [] ∧ e.scope check_759c76a728db_19.context = .yes ∧
      e.sameSubject check_759c76a728db_19.subject = .yes ∧
      ∀ v ∈ check_759c76a728db_19.verbs, e.measure v check_759c76a728db_19.subject = .yes) ∧
    review check_759c76a728db_19 {e with outcome := f} = ((review check_759c76a728db_19 e).1, f check_759c76a728db_19.subject) :=
  ⟨recorded_iff check_759c76a728db_19 e, outcome_independent check_759c76a728db_19 e f⟩
example : tests check_759c76a728db_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第三条（节选）　安全生产工作坚持中国共产党的领导。
制度和政策行动的记录与成效分核
-/
def check_5de143724a26_3 : Rule :=
  ⟨"安全生产工作", ["坚持"], "中国共产党的领导"⟩
theorem rule_5de143724a26_3 (e : Evidence) (f : String → Fact) :
    ((review check_5de143724a26_3 e).1 = .recorded ↔
      check_5de143724a26_3.verbs ≠ [] ∧ e.scope check_5de143724a26_3.context = .yes ∧
      e.sameSubject check_5de143724a26_3.subject = .yes ∧
      ∀ v ∈ check_5de143724a26_3.verbs, e.measure v check_5de143724a26_3.subject = .yes) ∧
    review check_5de143724a26_3 {e with outcome := f} = ((review check_5de143724a26_3 e).1, f check_5de143724a26_3.subject) :=
  ⟨recorded_iff check_5de143724a26_3 e, outcome_independent check_5de143724a26_3 e f⟩
example : tests check_5de143724a26_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第四十八条（节选）　本市依托淮海战役烈士纪念塔管理机构，逐步整合工作力量和保障经费，推进淮海战役不可移动红色物质资源整体保护。
制度和政策行动的记录与成效分核
-/
def check_735915ceab09_48 : Rule :=
  ⟨"本市依托淮海战役烈士纪念塔管理机构，逐步整合工作力量和保障经费，", ["推进"], "淮海战役不可移动红色物质资源整体保护"⟩
theorem rule_735915ceab09_48 (e : Evidence) (f : String → Fact) :
    ((review check_735915ceab09_48 e).1 = .recorded ↔
      check_735915ceab09_48.verbs ≠ [] ∧ e.scope check_735915ceab09_48.context = .yes ∧
      e.sameSubject check_735915ceab09_48.subject = .yes ∧
      ∀ v ∈ check_735915ceab09_48.verbs, e.measure v check_735915ceab09_48.subject = .yes) ∧
    review check_735915ceab09_48 {e with outcome := f} = ((review check_735915ceab09_48 e).1, f check_735915ceab09_48.subject) :=
  ⟨recorded_iff check_735915ceab09_48 e, outcome_independent check_735915ceab09_48 e f⟩
example : tests check_735915ceab09_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
