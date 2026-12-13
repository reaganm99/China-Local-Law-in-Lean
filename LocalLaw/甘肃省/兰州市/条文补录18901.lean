import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第四十三条（节选）　爱国卫生工作监督考核采取专业监督与社会监督相结合、定期检查与随机抽查相结合、明查与暗访相结合的方式。
专门事项的工作原则与地方行动
-/
def check_8633607682b5_43 : Rule :=
  ⟨"爱国卫生工作", ["监督"], "考核采取专业监督与社会监督相结合、定期检查与随机抽查相结合、明查与暗访相结合的方式"⟩
theorem rule_8633607682b5_43 (e : Evidence) (f : String → Fact) :
    ((review check_8633607682b5_43 e).1 = .recorded ↔
      check_8633607682b5_43.verbs ≠ [] ∧ e.scope check_8633607682b5_43.context = .yes ∧
      e.sameSubject check_8633607682b5_43.subject = .yes ∧
      ∀ v ∈ check_8633607682b5_43.verbs, e.measure v check_8633607682b5_43.subject = .yes) ∧
    review check_8633607682b5_43 {e with outcome := f} = ((review check_8633607682b5_43 e).1, f check_8633607682b5_43.subject) :=
  ⟨recorded_iff check_8633607682b5_43 e, outcome_independent check_8633607682b5_43 e f⟩
example : tests check_8633607682b5_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
