import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第七条（节选）　全社会应当弘扬中华民族敬老、养老、助老的传统美德，践行社会主义核心价值观，倡导健康养老新理念，营造尊重、关心、帮助老年人的良好社会风尚。
核对同一事项的多项行动记录
-/
def check_9fdd23174186_7 : Rule :=
  ⟨"全社会应当", ["弘扬中华民族敬老、养老、助老的传统美德", "践行社会主义核心价值观", "倡导健康养老新理念", "营造尊重、关心、帮助老年人的良好社会风尚"]⟩
theorem rule_9fdd23174186_7 (e : Evidence) :
    (review check_9fdd23174186_7 e = .supported ↔
      check_9fdd23174186_7.actions ≠ [] ∧ e.scope check_9fdd23174186_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9fdd23174186_7.actions, e.action s = .yes) ∧
    (review check_9fdd23174186_7 e = .gap ↔
      check_9fdd23174186_7.actions ≠ [] ∧ e.scope check_9fdd23174186_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9fdd23174186_7.actions, e.action s = .no) :=
  outcomes check_9fdd23174186_7 e
example : tests check_9fdd23174186_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第十一条（节选）　供应城市建设用地时，应当明确雨水年径流总量控制率等海绵城市建设内容和指标要求，并纳入规划条件。
核对同一事项的多项行动记录
-/
def check_b3a2da714978_11 : Rule :=
  ⟨"供应城市建设用地时，应当", ["明确雨水年径流总量控制率等海绵城市建设内容和指标要求", "并纳入规划条件"]⟩
theorem rule_b3a2da714978_11 (e : Evidence) :
    (review check_b3a2da714978_11 e = .supported ↔
      check_b3a2da714978_11.actions ≠ [] ∧ e.scope check_b3a2da714978_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b3a2da714978_11.actions, e.action s = .yes) ∧
    (review check_b3a2da714978_11 e = .gap ↔
      check_b3a2da714978_11.actions ≠ [] ∧ e.scope check_b3a2da714978_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b3a2da714978_11.actions, e.action s = .no) :=
  outcomes check_b3a2da714978_11 e
example : tests check_b3a2da714978_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
