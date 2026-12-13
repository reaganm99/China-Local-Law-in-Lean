import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第二十条（节选）　市住房和城乡建设部门负责制定生活垃圾定时定点投放制度，推行定时定点分类投放生活垃圾。
专门事项的工作原则与地方行动
-/
def check_83e6d764a761_20 : Rule :=
  ⟨"市住房和城乡建设部门负责", ["制定"], "生活垃圾定时定点投放制度，推行定时定点分类投放生活垃圾"⟩
theorem rule_83e6d764a761_20 (e : Evidence) (f : String → Fact) :
    ((review check_83e6d764a761_20 e).1 = .recorded ↔
      check_83e6d764a761_20.verbs ≠ [] ∧ e.scope check_83e6d764a761_20.context = .yes ∧
      e.sameSubject check_83e6d764a761_20.subject = .yes ∧
      ∀ v ∈ check_83e6d764a761_20.verbs, e.measure v check_83e6d764a761_20.subject = .yes) ∧
    review check_83e6d764a761_20 {e with outcome := f} = ((review check_83e6d764a761_20 e).1, f check_83e6d764a761_20.subject) :=
  ⟨recorded_iff check_83e6d764a761_20 e, outcome_independent check_83e6d764a761_20 e f⟩
example : tests check_83e6d764a761_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
