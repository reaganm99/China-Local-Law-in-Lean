import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第十八条（节选）　自然资源和规划部门会同公安机关、住房城乡建设、城市管理等部门，制定市区新建、改建、扩建项目机动车和非机动车停车配建标准。
地方治理明确措施的记录
-/
def check_222aa06450e5_18 : Rule :=
  ⟨"自然资源和规划部门会同公安机关、住房城乡建设、城市管理等部门，", ["制定"], "市区新建、改建、扩建项目机动车和非机动车停车配建标准"⟩
theorem rule_222aa06450e5_18 (e : Evidence) (f : String → Fact) :
    ((review check_222aa06450e5_18 e).1 = .recorded ↔
      check_222aa06450e5_18.verbs ≠ [] ∧ e.scope check_222aa06450e5_18.context = .yes ∧
      e.sameSubject check_222aa06450e5_18.subject = .yes ∧
      ∀ v ∈ check_222aa06450e5_18.verbs, e.measure v check_222aa06450e5_18.subject = .yes) ∧
    review check_222aa06450e5_18 {e with outcome := f} = ((review check_222aa06450e5_18 e).1, f check_222aa06450e5_18.subject) :=
  ⟨recorded_iff check_222aa06450e5_18 e, outcome_independent check_222aa06450e5_18 e f⟩
example : tests check_222aa06450e5_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
