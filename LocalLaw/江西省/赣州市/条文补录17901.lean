import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第十二条（节选）　鼓励实施测土配方施肥，科学减少化肥施用量。
制度和政策行动的记录与成效分核
-/
def check_b5b0f644db03_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "实施测土配方施肥，科学减少化肥施用量"⟩
theorem rule_b5b0f644db03_12 (e : Evidence) (f : String → Fact) :
    ((review check_b5b0f644db03_12 e).1 = .recorded ↔
      check_b5b0f644db03_12.verbs ≠ [] ∧ e.scope check_b5b0f644db03_12.context = .yes ∧
      e.sameSubject check_b5b0f644db03_12.subject = .yes ∧
      ∀ v ∈ check_b5b0f644db03_12.verbs, e.measure v check_b5b0f644db03_12.subject = .yes) ∧
    review check_b5b0f644db03_12 {e with outcome := f} = ((review check_b5b0f644db03_12 e).1, f check_b5b0f644db03_12.subject) :=
  ⟨recorded_iff check_b5b0f644db03_12 e, outcome_independent check_b5b0f644db03_12 e f⟩
example : tests check_b5b0f644db03_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十六条（节选）　民政主管部门、妇联依法设立家事调解组织，调解婚姻、家庭财产、抚养、赡养、继承、亲子关系等家事矛盾纠纷。
制度和政策行动的记录与成效分核
-/
def check_12aaa2da370d_26 : Rule :=
  ⟨"民政主管部门、妇联依法", ["设立"], "家事调解组织，调解婚姻、家庭财产、抚养、赡养、继承、亲子关系等家事矛盾纠纷"⟩
theorem rule_12aaa2da370d_26 (e : Evidence) (f : String → Fact) :
    ((review check_12aaa2da370d_26 e).1 = .recorded ↔
      check_12aaa2da370d_26.verbs ≠ [] ∧ e.scope check_12aaa2da370d_26.context = .yes ∧
      e.sameSubject check_12aaa2da370d_26.subject = .yes ∧
      ∀ v ∈ check_12aaa2da370d_26.verbs, e.measure v check_12aaa2da370d_26.subject = .yes) ∧
    review check_12aaa2da370d_26 {e with outcome := f} = ((review check_12aaa2da370d_26 e).1, f check_12aaa2da370d_26.subject) :=
  ⟨recorded_iff check_12aaa2da370d_26 e, outcome_independent check_12aaa2da370d_26 e f⟩
example : tests check_12aaa2da370d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
