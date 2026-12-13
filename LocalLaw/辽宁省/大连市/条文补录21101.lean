import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第三条（节选）　本市国土空间规划工作以全面建设“产业结构优化的先导区、经济社会发展的先行区”为指导，建立“多规合一”的规划编制审批体系、实施监督体系，完善配套法规政策，执行统一技术标准，实现建设亚太对流枢纽、环渤海创新策源中心，打造魅力宜居城市，以建设成为具有国际影响力的开放创新之都、浪漫海湾名城为总目标。
地方治理明确措施的记录
-/
def check_a10de80f26eb_3 : Rule :=
  ⟨"本市国土空间规划工作以全面建设“产业结构优化的先导区、经济社会发展的先行区”为指导，", ["建立"], "“多规合一”的规划编制审批体系、实施监督体系"⟩
theorem rule_a10de80f26eb_3 (e : Evidence) (f : String → Fact) :
    ((review check_a10de80f26eb_3 e).1 = .recorded ↔
      check_a10de80f26eb_3.verbs ≠ [] ∧ e.scope check_a10de80f26eb_3.context = .yes ∧
      e.sameSubject check_a10de80f26eb_3.subject = .yes ∧
      ∀ v ∈ check_a10de80f26eb_3.verbs, e.measure v check_a10de80f26eb_3.subject = .yes) ∧
    review check_a10de80f26eb_3 {e with outcome := f} = ((review check_a10de80f26eb_3 e).1, f check_a10de80f26eb_3.subject) :=
  ⟨recorded_iff check_a10de80f26eb_3 e, outcome_independent check_a10de80f26eb_3 e f⟩
example : tests check_a10de80f26eb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第六条（节选）　市及区（市）县卫生健康主管部门是控制吸烟工作的主管部门，负责组织制定控制吸烟的政策、措施，制定宣传教育培训计划，开展控制吸烟的监督管理工作。
地方治理明确措施的记录
-/
def check_5201e509f8de_6 : Rule :=
  ⟨"市及区（市）县卫生健康主管部门是控制吸烟工作的主管部门，负责组织制定控制吸烟的政策、措施，", ["制定"], "宣传教育培训计划"⟩
theorem rule_5201e509f8de_6 (e : Evidence) (f : String → Fact) :
    ((review check_5201e509f8de_6 e).1 = .recorded ↔
      check_5201e509f8de_6.verbs ≠ [] ∧ e.scope check_5201e509f8de_6.context = .yes ∧
      e.sameSubject check_5201e509f8de_6.subject = .yes ∧
      ∀ v ∈ check_5201e509f8de_6.verbs, e.measure v check_5201e509f8de_6.subject = .yes) ∧
    review check_5201e509f8de_6 {e with outcome := f} = ((review check_5201e509f8de_6 e).1, f check_5201e509f8de_6.subject) :=
  ⟨recorded_iff check_5201e509f8de_6 e, outcome_independent check_5201e509f8de_6 e f⟩
example : tests check_5201e509f8de_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
