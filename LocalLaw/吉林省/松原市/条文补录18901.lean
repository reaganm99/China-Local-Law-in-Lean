import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第三条（节选）　农村道路交通安全治理工作坚持政府主导、社会参与；
专门事项的工作原则与地方行动
-/
def check_76077ec60450_3 : Rule :=
  ⟨"农村道路交通安全治理工作", ["坚持"], "政府主导、社会参与"⟩
theorem rule_76077ec60450_3 (e : Evidence) (f : String → Fact) :
    ((review check_76077ec60450_3 e).1 = .recorded ↔
      check_76077ec60450_3.verbs ≠ [] ∧ e.scope check_76077ec60450_3.context = .yes ∧
      e.sameSubject check_76077ec60450_3.subject = .yes ∧
      ∀ v ∈ check_76077ec60450_3.verbs, e.measure v check_76077ec60450_3.subject = .yes) ∧
    review check_76077ec60450_3 {e with outcome := f} = ((review check_76077ec60450_3 e).1, f check_76077ec60450_3.subject) :=
  ⟨recorded_iff check_76077ec60450_3 e, outcome_independent check_76077ec60450_3 e f⟩
example : tests check_76077ec60450_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第三十一条（节选）　爱国卫生监督考核工作主要采取专业监督与社会监督相结合、定期检查与随机抽查相结合、明查与暗访相结合的方式。
专门事项的工作原则与地方行动
-/
def check_a3af22f897c6_31 : Rule :=
  ⟨"爱国卫生监督考核工作主要", ["采取"], "专业监督与社会监督相结合、定期检查与随机抽查相结合、明查与暗访相结合的方式"⟩
theorem rule_a3af22f897c6_31 (e : Evidence) (f : String → Fact) :
    ((review check_a3af22f897c6_31 e).1 = .recorded ↔
      check_a3af22f897c6_31.verbs ≠ [] ∧ e.scope check_a3af22f897c6_31.context = .yes ∧
      e.sameSubject check_a3af22f897c6_31.subject = .yes ∧
      ∀ v ∈ check_a3af22f897c6_31.verbs, e.measure v check_a3af22f897c6_31.subject = .yes) ∧
    review check_a3af22f897c6_31 {e with outcome := f} = ((review check_a3af22f897c6_31 e).1, f check_a3af22f897c6_31.subject) :=
  ⟨recorded_iff check_a3af22f897c6_31 e, outcome_independent check_a3af22f897c6_31 e f⟩
example : tests check_a3af22f897c6_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
