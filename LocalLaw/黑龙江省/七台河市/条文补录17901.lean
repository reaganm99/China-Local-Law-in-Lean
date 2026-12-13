import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第四条（节选）　倭肯河流域水环境保护坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_4f04aee2ba23_4 : Rule :=
  ⟨"倭肯河流域水环境保护", ["坚持"], "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_4f04aee2ba23_4 (e : Evidence) (f : String → Fact) :
    ((review check_4f04aee2ba23_4 e).1 = .recorded ↔
      check_4f04aee2ba23_4.verbs ≠ [] ∧ e.scope check_4f04aee2ba23_4.context = .yes ∧
      e.sameSubject check_4f04aee2ba23_4.subject = .yes ∧
      ∀ v ∈ check_4f04aee2ba23_4.verbs, e.measure v check_4f04aee2ba23_4.subject = .yes) ∧
    review check_4f04aee2ba23_4 {e with outcome := f} = ((review check_4f04aee2ba23_4 e).1, f check_4f04aee2ba23_4.subject) :=
  ⟨recorded_iff check_4f04aee2ba23_4 e, outcome_independent check_4f04aee2ba23_4 e f⟩
example : tests check_4f04aee2ba23_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第四条（节选）　坚持教育引导、源头治理、疏堵结合的原则，倡导符合社会主义核心价值观要求的鲜花祭奠、植树缅怀、网络祭扫、家庭追思、集体祭祀等文明祭祀方式。
制度和政策行动的记录与成效分核
-/
def check_5e45bb5eadd5_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "教育引导、源头治理、疏堵结合的原则，倡导符合社会主义核心价值观要求的鲜花祭奠、植树缅怀、网络祭扫、家庭追思、集体祭祀等文明祭祀方式"⟩
theorem rule_5e45bb5eadd5_4 (e : Evidence) (f : String → Fact) :
    ((review check_5e45bb5eadd5_4 e).1 = .recorded ↔
      check_5e45bb5eadd5_4.verbs ≠ [] ∧ e.scope check_5e45bb5eadd5_4.context = .yes ∧
      e.sameSubject check_5e45bb5eadd5_4.subject = .yes ∧
      ∀ v ∈ check_5e45bb5eadd5_4.verbs, e.measure v check_5e45bb5eadd5_4.subject = .yes) ∧
    review check_5e45bb5eadd5_4 {e with outcome := f} = ((review check_5e45bb5eadd5_4 e).1, f check_5e45bb5eadd5_4.subject) :=
  ⟨recorded_iff check_5e45bb5eadd5_4 e, outcome_independent check_5e45bb5eadd5_4 e f⟩
example : tests check_5e45bb5eadd5_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第三条（节选）　美丽乡村建设坚持党委领导、政府主导、部门联动、农民主体、社会参与，遵循以人为本、生态优先、因地制宜、示范引领、建管并重、注重长效的原则。
制度和政策行动的记录与成效分核
-/
def check_e0e6eb9a73f8_3 : Rule :=
  ⟨"美丽乡村建设", ["坚持"], "党委领导、政府主导、部门联动、农民主体、社会参与，遵循以人为本、生态优先、因地制宜、示范引领、建管并重、注重长效的原则"⟩
theorem rule_e0e6eb9a73f8_3 (e : Evidence) (f : String → Fact) :
    ((review check_e0e6eb9a73f8_3 e).1 = .recorded ↔
      check_e0e6eb9a73f8_3.verbs ≠ [] ∧ e.scope check_e0e6eb9a73f8_3.context = .yes ∧
      e.sameSubject check_e0e6eb9a73f8_3.subject = .yes ∧
      ∀ v ∈ check_e0e6eb9a73f8_3.verbs, e.measure v check_e0e6eb9a73f8_3.subject = .yes) ∧
    review check_e0e6eb9a73f8_3 {e with outcome := f} = ((review check_e0e6eb9a73f8_3 e).1, f check_e0e6eb9a73f8_3.subject) :=
  ⟨recorded_iff check_e0e6eb9a73f8_3 e, outcome_independent check_e0e6eb9a73f8_3 e f⟩
example : tests check_e0e6eb9a73f8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
