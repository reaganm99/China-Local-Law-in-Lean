import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第三十条（节选）　报刊、广播、电视、网络等新闻媒体应当制作和传播弘扬社会主义核心价值观的公益性文化产品，宣传报道文明行为规范和先进事迹。
核对同一事项的多项行动记录
-/
def check_fb6b8ec3676f_30 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体应当", ["制作和传播弘扬社会主义核心价值观的公益性文化产品", "宣传报道文明行为规范和先进事迹"]⟩
theorem rule_fb6b8ec3676f_30 (e : Evidence) :
    (review check_fb6b8ec3676f_30 e = .supported ↔
      check_fb6b8ec3676f_30.actions ≠ [] ∧ e.scope check_fb6b8ec3676f_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fb6b8ec3676f_30.actions, e.action s = .yes) ∧
    (review check_fb6b8ec3676f_30 e = .gap ↔
      check_fb6b8ec3676f_30.actions ≠ [] ∧ e.scope check_fb6b8ec3676f_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fb6b8ec3676f_30.actions, e.action s = .no) :=
  outcomes check_fb6b8ec3676f_30 e
example : tests check_fb6b8ec3676f_30 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
