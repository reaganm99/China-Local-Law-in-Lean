import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第十三条（节选）　环境协调区内新建、改建、扩建的建（构）筑物，提倡采用传统建筑样式和元素。
制度和政策行动的记录与成效分核
-/
def check_7f70057ee054_13 : Rule :=
  ⟨"环境协调区内新建、改建、扩建的建（构）筑物，", ["提倡"], "采用传统建筑样式和元素"⟩
theorem rule_7f70057ee054_13 (e : Evidence) (f : String → Fact) :
    ((review check_7f70057ee054_13 e).1 = .recorded ↔
      check_7f70057ee054_13.verbs ≠ [] ∧ e.scope check_7f70057ee054_13.context = .yes ∧
      e.sameSubject check_7f70057ee054_13.subject = .yes ∧
      ∀ v ∈ check_7f70057ee054_13.verbs, e.measure v check_7f70057ee054_13.subject = .yes) ∧
    review check_7f70057ee054_13 {e with outcome := f} = ((review check_7f70057ee054_13 e).1, f check_7f70057ee054_13.subject) :=
  ⟨recorded_iff check_7f70057ee054_13 e, outcome_independent check_7f70057ee054_13 e f⟩
example : tests check_7f70057ee054_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
