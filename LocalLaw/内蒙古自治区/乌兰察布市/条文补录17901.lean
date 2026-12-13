import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第三条（节选）　地膜污染防治工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循政府主导、市场运作、公众参与、源头管控和谁使用谁清理、谁污染谁治理的原则。
制度和政策行动的记录与成效分核
-/
def check_011a6b502191_3 : Rule :=
  ⟨"地膜污染防治工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循政府主导、市场运作、公众参与、源头管控和谁使用谁清理、谁污染谁治理的原则"⟩
theorem rule_011a6b502191_3 (e : Evidence) (f : String → Fact) :
    ((review check_011a6b502191_3 e).1 = .recorded ↔
      check_011a6b502191_3.verbs ≠ [] ∧ e.scope check_011a6b502191_3.context = .yes ∧
      e.sameSubject check_011a6b502191_3.subject = .yes ∧
      ∀ v ∈ check_011a6b502191_3.verbs, e.measure v check_011a6b502191_3.subject = .yes) ∧
    review check_011a6b502191_3 {e with outcome := f} = ((review check_011a6b502191_3 e).1, f check_011a6b502191_3.subject) :=
  ⟨recorded_iff check_011a6b502191_3 e, outcome_independent check_011a6b502191_3 e f⟩
example : tests check_011a6b502191_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第三条（节选）　城市园林绿化以生态优先、绿色发展为导向，坚持政府主导、社会参与、科学规划、建管并重的原则。
制度和政策行动的记录与成效分核
-/
def check_3b4c1bf9b062_3 : Rule :=
  ⟨"城市园林绿化以生态优先、绿色发展为导向，", ["坚持"], "政府主导、社会参与、科学规划、建管并重的原则"⟩
theorem rule_3b4c1bf9b062_3 (e : Evidence) (f : String → Fact) :
    ((review check_3b4c1bf9b062_3 e).1 = .recorded ↔
      check_3b4c1bf9b062_3.verbs ≠ [] ∧ e.scope check_3b4c1bf9b062_3.context = .yes ∧
      e.sameSubject check_3b4c1bf9b062_3.subject = .yes ∧
      ∀ v ∈ check_3b4c1bf9b062_3.verbs, e.measure v check_3b4c1bf9b062_3.subject = .yes) ∧
    review check_3b4c1bf9b062_3 {e with outcome := f} = ((review check_3b4c1bf9b062_3 e).1, f check_3b4c1bf9b062_3.subject) :=
  ⟨recorded_iff check_3b4c1bf9b062_3 e, outcome_independent check_3b4c1bf9b062_3 e f⟩
example : tests check_3b4c1bf9b062_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
