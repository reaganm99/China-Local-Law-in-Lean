import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第四条（节选）　潮剧保护传承应当弘扬社会主义核心价值观，坚持政府主导、社会参与，保护、传承、传播与发展并重的原则。
核对同一事项的多项行动记录
-/
def check_6261a15caed8_4 : Rule :=
  ⟨"潮剧保护传承应当", ["弘扬社会主义核心价值观", "坚持政府主导、社会参与", "保护、传承、传播与发展并重的原则"]⟩
theorem rule_6261a15caed8_4 (e : Evidence) :
    (review check_6261a15caed8_4 e = .supported ↔
      check_6261a15caed8_4.actions ≠ [] ∧ e.scope check_6261a15caed8_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6261a15caed8_4.actions, e.action s = .yes) ∧
    (review check_6261a15caed8_4 e = .gap ↔
      check_6261a15caed8_4.actions ≠ [] ∧ e.scope check_6261a15caed8_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6261a15caed8_4.actions, e.action s = .no) :=
  outcomes check_6261a15caed8_4 e
example : tests check_6261a15caed8_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第二十二条（节选）　新建、改建、扩建建设项目以及开发自然资源，可能造成重要生态系统破坏、损害重要物种及其栖息地和生长环境的，应当采取有效的保护措施，防止对重要生态系统、重要物种及其栖息地和生长环境造成损害。
核对同一事项的多项行动记录
-/
def check_6de722df97af_22 : Rule :=
  ⟨"新建、改建、扩建建设项目以及开发自然资源，可能造成重要生态系统破坏、损害重要物种及其栖息地和生长环境的，应当", ["采取有效的保护措施", "防止对重要生态系统、重要物种及其栖息地和生长环境造成损害"]⟩
theorem rule_6de722df97af_22 (e : Evidence) :
    (review check_6de722df97af_22 e = .supported ↔
      check_6de722df97af_22.actions ≠ [] ∧ e.scope check_6de722df97af_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6de722df97af_22.actions, e.action s = .yes) ∧
    (review check_6de722df97af_22 e = .gap ↔
      check_6de722df97af_22.actions ≠ [] ∧ e.scope check_6de722df97af_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6de722df97af_22.actions, e.action s = .no) :=
  outcomes check_6de722df97af_22 e
example : tests check_6de722df97af_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第四条（节选）　畲族文化的保护、传承和发展应当弘扬社会主义核心价值观，坚持政府主导、社会参与，尊重畲族风俗、信仰和习惯，维护民族团结。
核对同一事项的多项行动记录
-/
def check_87f4c2b0d161_4 : Rule :=
  ⟨"畲族文化的保护、传承和发展应当", ["弘扬社会主义核心价值观", "坚持政府主导、社会参与", "尊重畲族风俗、信仰和习惯", "维护民族团结"]⟩
theorem rule_87f4c2b0d161_4 (e : Evidence) :
    (review check_87f4c2b0d161_4 e = .supported ↔
      check_87f4c2b0d161_4.actions ≠ [] ∧ e.scope check_87f4c2b0d161_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_87f4c2b0d161_4.actions, e.action s = .yes) ∧
    (review check_87f4c2b0d161_4 e = .gap ↔
      check_87f4c2b0d161_4.actions ≠ [] ∧ e.scope check_87f4c2b0d161_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_87f4c2b0d161_4.actions, e.action s = .no) :=
  outcomes check_87f4c2b0d161_4 e
example : tests check_87f4c2b0d161_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
