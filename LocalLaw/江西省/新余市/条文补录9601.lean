import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第二十二条（节选）　报刊、广播、电视、网络等公共媒体、公共场所的广告设施和公共交通工具等广告媒介应当设置、刊播一定比例的公益广告，宣传文明行为、先进事例，营造全社会促进文明行为的浓厚氛围。
核对同一事项的多项行动记录
-/
def check_67b52c40a270_22 : Rule :=
  ⟨"报刊、广播、电视、网络等公共媒体、公共场所的广告设施和公共交通工具等广告媒介应当", ["设置、刊播一定比例的公益广告", "宣传文明行为、先进事例", "营造全社会促进文明行为的浓厚氛围"]⟩
theorem rule_67b52c40a270_22 (e : Evidence) :
    (review check_67b52c40a270_22 e = .supported ↔
      check_67b52c40a270_22.actions ≠ [] ∧ e.scope check_67b52c40a270_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_67b52c40a270_22.actions, e.action s = .yes) ∧
    (review check_67b52c40a270_22 e = .gap ↔
      check_67b52c40a270_22.actions ≠ [] ∧ e.scope check_67b52c40a270_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_67b52c40a270_22.actions, e.action s = .no) :=
  outcomes check_67b52c40a270_22 e
example : tests check_67b52c40a270_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
