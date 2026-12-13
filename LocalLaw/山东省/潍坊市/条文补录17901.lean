import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第三条（节选）　12345热线工作坚持以人民为中心的发展思想和党委领导、政府主导、部门协同、社会参与的原则，接受新闻媒体以及社会各界的监督。
制度和政策行动的记录与成效分核
-/
def check_fd39b590c43e_3 : Rule :=
  ⟨"12345热线工作", ["坚持"], "以人民为中心的发展思想和党委领导、政府主导、部门协同、社会参与的原则，接受新闻媒体以及社会各界的监督"⟩
theorem rule_fd39b590c43e_3 (e : Evidence) (f : String → Fact) :
    ((review check_fd39b590c43e_3 e).1 = .recorded ↔
      check_fd39b590c43e_3.verbs ≠ [] ∧ e.scope check_fd39b590c43e_3.context = .yes ∧
      e.sameSubject check_fd39b590c43e_3.subject = .yes ∧
      ∀ v ∈ check_fd39b590c43e_3.verbs, e.measure v check_fd39b590c43e_3.subject = .yes) ∧
    review check_fd39b590c43e_3 {e with outcome := f} = ((review check_fd39b590c43e_3 e).1, f check_fd39b590c43e_3.subject) :=
  ⟨recorded_iff check_fd39b590c43e_3 e, outcome_independent check_fd39b590c43e_3 e f⟩
example : tests check_fd39b590c43e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第九条（节选）　建立健全人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制，化解物业纠纷。
制度和政策行动的记录与成效分核
-/
def check_979647aa11db_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制，化解物业纠纷"⟩
theorem rule_979647aa11db_9 (e : Evidence) (f : String → Fact) :
    ((review check_979647aa11db_9 e).1 = .recorded ↔
      check_979647aa11db_9.verbs ≠ [] ∧ e.scope check_979647aa11db_9.context = .yes ∧
      e.sameSubject check_979647aa11db_9.subject = .yes ∧
      ∀ v ∈ check_979647aa11db_9.verbs, e.measure v check_979647aa11db_9.subject = .yes) ∧
    review check_979647aa11db_9 {e with outcome := f} = ((review check_979647aa11db_9 e).1, f check_979647aa11db_9.subject) :=
  ⟨recorded_iff check_979647aa11db_9 e, outcome_independent check_979647aa11db_9 e f⟩
example : tests check_979647aa11db_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
