import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第三条（节选）　本市全面实行林长制，建立市、县（区）、乡（镇）、村四级林长体系，落实森林资源保护发展目标责任制和考核评价制度。
工作措施与目标分列核对
-/
def check_6de4a3562e15_3 : Rule :=
  ⟨"本市全面", ["实行"], "林长制，建立市、县（区）、乡（镇）、村四级林长体系，落实森林资源保护发展目标责任制和考核评价制度"⟩
theorem rule_6de4a3562e15_3 (e : Evidence) (f : String → Fact) :
    ((review check_6de4a3562e15_3 e).1 = .recorded ↔
      check_6de4a3562e15_3.verbs ≠ [] ∧ e.scope check_6de4a3562e15_3.context = .yes ∧
      e.sameSubject check_6de4a3562e15_3.subject = .yes ∧
      ∀ v ∈ check_6de4a3562e15_3.verbs, e.measure v check_6de4a3562e15_3.subject = .yes) ∧
    review check_6de4a3562e15_3 {e with outcome := f} = ((review check_6de4a3562e15_3 e).1, f check_6de4a3562e15_3.subject) :=
  ⟨recorded_iff check_6de4a3562e15_3 e, outcome_independent check_6de4a3562e15_3 e f⟩
example : tests check_6de4a3562e15_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第三十条（节选）　鼓励农村生活垃圾不出户处理。
工作措施与目标分列核对
-/
def check_5bd3e7a2b4f3_30 : Rule :=
  ⟨"", ["鼓励"], "农村生活垃圾不出户处理"⟩
theorem rule_5bd3e7a2b4f3_30 (e : Evidence) (f : String → Fact) :
    ((review check_5bd3e7a2b4f3_30 e).1 = .recorded ↔
      check_5bd3e7a2b4f3_30.verbs ≠ [] ∧ e.scope check_5bd3e7a2b4f3_30.context = .yes ∧
      e.sameSubject check_5bd3e7a2b4f3_30.subject = .yes ∧
      ∀ v ∈ check_5bd3e7a2b4f3_30.verbs, e.measure v check_5bd3e7a2b4f3_30.subject = .yes) ∧
    review check_5bd3e7a2b4f3_30 {e with outcome := f} = ((review check_5bd3e7a2b4f3_30 e).1, f check_5bd3e7a2b4f3_30.subject) :=
  ⟨recorded_iff check_5bd3e7a2b4f3_30 e, outcome_independent check_5bd3e7a2b4f3_30 e f⟩
example : tests check_5bd3e7a2b4f3_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
