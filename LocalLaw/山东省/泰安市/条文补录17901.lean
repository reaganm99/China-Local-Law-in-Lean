import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十七条（节选）　广泛宣传展示泰安、泰山旅游形象，开展文明告知、文明提醒、文明规劝，完善旅游设施设备，提高从业人员文明服务水平。
制度和政策行动的记录与成效分核
-/
def check_b547e52de0d2_37 : Rule :=
  ⟨"广泛宣传展示泰安、泰山旅游形象，", ["开展"], "文明告知、文明提醒、文明规劝，完善旅游设施设备，提高从业人员文明服务水平"⟩
theorem rule_b547e52de0d2_37 (e : Evidence) (f : String → Fact) :
    ((review check_b547e52de0d2_37 e).1 = .recorded ↔
      check_b547e52de0d2_37.verbs ≠ [] ∧ e.scope check_b547e52de0d2_37.context = .yes ∧
      e.sameSubject check_b547e52de0d2_37.subject = .yes ∧
      ∀ v ∈ check_b547e52de0d2_37.verbs, e.measure v check_b547e52de0d2_37.subject = .yes) ∧
    review check_b547e52de0d2_37 {e with outcome := f} = ((review check_b547e52de0d2_37 e).1, f check_b547e52de0d2_37.subject) :=
  ⟨recorded_iff check_b547e52de0d2_37 e, outcome_independent check_b547e52de0d2_37 e f⟩
example : tests check_b547e52de0d2_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第三条（节选）　泰山景区生态保护坚持科学规划、尊崇自然、严格保护、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_5d28ef99fd9b_3 : Rule :=
  ⟨"泰山景区生态保护", ["坚持"], "科学规划、尊崇自然、严格保护、公众参与的原则"⟩
theorem rule_5d28ef99fd9b_3 (e : Evidence) (f : String → Fact) :
    ((review check_5d28ef99fd9b_3 e).1 = .recorded ↔
      check_5d28ef99fd9b_3.verbs ≠ [] ∧ e.scope check_5d28ef99fd9b_3.context = .yes ∧
      e.sameSubject check_5d28ef99fd9b_3.subject = .yes ∧
      ∀ v ∈ check_5d28ef99fd9b_3.verbs, e.measure v check_5d28ef99fd9b_3.subject = .yes) ∧
    review check_5d28ef99fd9b_3 {e with outcome := f} = ((review check_5d28ef99fd9b_3 e).1, f check_5d28ef99fd9b_3.subject) :=
  ⟨recorded_iff check_5d28ef99fd9b_3 e, outcome_independent check_5d28ef99fd9b_3 e f⟩
example : tests check_5d28ef99fd9b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
