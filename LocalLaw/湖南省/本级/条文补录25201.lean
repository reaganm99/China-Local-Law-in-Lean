import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第十七条（节选）　警务辅助人员实行分级管理制度，具体层级设置、评定程序和条件依照国家有关规定执行。
制度实行的事项与前提
-/
def check_59148009aa74_17 : Rule :=
  ⟨"警务辅助人员", ["实行"], "分级管理制度"⟩
theorem rule_59148009aa74_17 (e : Evidence) (f : String → Fact) :
    ((review check_59148009aa74_17 e).1 = .recorded ↔
      check_59148009aa74_17.verbs ≠ [] ∧ e.scope check_59148009aa74_17.context = .yes ∧
      e.sameSubject check_59148009aa74_17.subject = .yes ∧
      ∀ v ∈ check_59148009aa74_17.verbs, e.measure v check_59148009aa74_17.subject = .yes) ∧
    review check_59148009aa74_17 {e with outcome := f} = ((review check_59148009aa74_17 e).1, f check_59148009aa74_17.subject) :=
  ⟨recorded_iff check_59148009aa74_17 e, outcome_independent check_59148009aa74_17 e f⟩
example : tests check_59148009aa74_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
