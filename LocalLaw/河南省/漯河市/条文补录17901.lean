import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第三条（节选）　扬尘污染防治坚持政府主导、部门监管、属地管理、公众参与、损害担责，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
制度和政策行动的记录与成效分核
-/
def check_da13e6aa35ea_3 : Rule :=
  ⟨"扬尘污染防治", ["坚持"], "政府主导、部门监管、属地管理、公众参与、损害担责，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_da13e6aa35ea_3 (e : Evidence) (f : String → Fact) :
    ((review check_da13e6aa35ea_3 e).1 = .recorded ↔
      check_da13e6aa35ea_3.verbs ≠ [] ∧ e.scope check_da13e6aa35ea_3.context = .yes ∧
      e.sameSubject check_da13e6aa35ea_3.subject = .yes ∧
      ∀ v ∈ check_da13e6aa35ea_3.verbs, e.measure v check_da13e6aa35ea_3.subject = .yes) ∧
    review check_da13e6aa35ea_3 {e with outcome := f} = ((review check_da13e6aa35ea_3 e).1, f check_da13e6aa35ea_3.subject) :=
  ⟨recorded_iff check_da13e6aa35ea_3 e, outcome_independent check_da13e6aa35ea_3 e f⟩
example : tests check_da13e6aa35ea_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第十四条（节选）　漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管委会根据市人民政府授权，依据本条例开展散煤污染防治工作。
制度和政策行动的记录与成效分核
-/
def check_d1ab598c05ba_14 : Rule :=
  ⟨"漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管委会根据市人民政府授权，依据本条例", ["开展"], "散煤污染防治工作"⟩
theorem rule_d1ab598c05ba_14 (e : Evidence) (f : String → Fact) :
    ((review check_d1ab598c05ba_14 e).1 = .recorded ↔
      check_d1ab598c05ba_14.verbs ≠ [] ∧ e.scope check_d1ab598c05ba_14.context = .yes ∧
      e.sameSubject check_d1ab598c05ba_14.subject = .yes ∧
      ∀ v ∈ check_d1ab598c05ba_14.verbs, e.measure v check_d1ab598c05ba_14.subject = .yes) ∧
    review check_d1ab598c05ba_14 {e with outcome := f} = ((review check_d1ab598c05ba_14 e).1, f check_d1ab598c05ba_14.subject) :=
  ⟨recorded_iff check_d1ab598c05ba_14 e, outcome_independent check_d1ab598c05ba_14 e f⟩
example : tests check_d1ab598c05ba_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
