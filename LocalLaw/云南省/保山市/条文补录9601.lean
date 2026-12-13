import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三条（节选）　养老服务应当坚持政府主导、家庭尽责、社会参与、保障基本、普惠多样的原则，构建以居家为基础、社区为依托、机构为支撑、医养康养相结合、城乡发展相均衡的多层次养老服务体系。
核对同一事项的多项行动记录
-/
def check_a71f237d9f2d_3 : Rule :=
  ⟨"养老服务应当", ["坚持政府主导、家庭尽责、社会参与、保障基本、普惠多样的原则", "构建以居家为基础、社区为依托、机构为支撑、医养康养相结合、城乡发展相均衡的多层次养老服务体系"]⟩
theorem rule_a71f237d9f2d_3 (e : Evidence) :
    (review check_a71f237d9f2d_3 e = .supported ↔
      check_a71f237d9f2d_3.actions ≠ [] ∧ e.scope check_a71f237d9f2d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a71f237d9f2d_3.actions, e.action s = .yes) ∧
    (review check_a71f237d9f2d_3 e = .gap ↔
      check_a71f237d9f2d_3.actions ≠ [] ∧ e.scope check_a71f237d9f2d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a71f237d9f2d_3.actions, e.action s = .no) :=
  outcomes check_a71f237d9f2d_3 e
example : tests check_a71f237d9f2d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第七条（节选）　社会各界应当践行社会主义核心价值观，树立尊重、关心、帮助老年人的社会风尚。
核对同一事项的多项行动记录
-/
def check_a71f237d9f2d_7 : Rule :=
  ⟨"社会各界应当", ["践行社会主义核心价值观", "树立尊重、关心、帮助老年人的社会风尚"]⟩
theorem rule_a71f237d9f2d_7 (e : Evidence) :
    (review check_a71f237d9f2d_7 e = .supported ↔
      check_a71f237d9f2d_7.actions ≠ [] ∧ e.scope check_a71f237d9f2d_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a71f237d9f2d_7.actions, e.action s = .yes) ∧
    (review check_a71f237d9f2d_7 e = .gap ↔
      check_a71f237d9f2d_7.actions ≠ [] ∧ e.scope check_a71f237d9f2d_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a71f237d9f2d_7.actions, e.action s = .no) :=
  outcomes check_a71f237d9f2d_7 e
example : tests check_a71f237d9f2d_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
