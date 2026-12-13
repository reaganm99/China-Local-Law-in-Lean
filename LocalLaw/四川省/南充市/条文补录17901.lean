import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第五十三条（节选）　在符合城市景观风貌保护专项规划的前提下，鼓励对历史建筑、工业遗产进行合理利用和功能更新，鼓励将历史建筑、工业遗产等对社会公众开放，鼓励开展与保护要求相适应的文化创意、地方文化研究、旅游休闲产业等保护性生产经营活动。
制度和政策行动的记录与成效分核
-/
def check_cff42ec3936d_53 : Rule :=
  ⟨"在符合城市景观风貌保护专项规划的前提下，", ["鼓励"], "对历史建筑、工业遗产进行合理利用和功能更新，鼓励将历史建筑、工业遗产等对社会公众开放，鼓励开展与保护要求相适应的文化创意、地方文化研究、旅游休闲产业等保护性生产经营活动"⟩
theorem rule_cff42ec3936d_53 (e : Evidence) (f : String → Fact) :
    ((review check_cff42ec3936d_53 e).1 = .recorded ↔
      check_cff42ec3936d_53.verbs ≠ [] ∧ e.scope check_cff42ec3936d_53.context = .yes ∧
      e.sameSubject check_cff42ec3936d_53.subject = .yes ∧
      ∀ v ∈ check_cff42ec3936d_53.verbs, e.measure v check_cff42ec3936d_53.subject = .yes) ∧
    review check_cff42ec3936d_53 {e with outcome := f} = ((review check_cff42ec3936d_53 e).1, f check_cff42ec3936d_53.subject) :=
  ⟨recorded_iff check_cff42ec3936d_53 e, outcome_independent check_cff42ec3936d_53 e f⟩
example : tests check_cff42ec3936d_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
