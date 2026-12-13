import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第二十四条（节选）　报刊、广播、电视、网络等公共媒体、公共场所的广告设施和公共交通工具等广告媒介应当设置、刊播一定比例的公益广告，宣传文明行为、先进事例，营造全社会促进文明行为的浓厚氛围。
核对同一事项的多项行动记录
-/
def check_9c19719dea49_24 : Rule :=
  ⟨"报刊、广播、电视、网络等公共媒体、公共场所的广告设施和公共交通工具等广告媒介应当", ["设置、刊播一定比例的公益广告", "宣传文明行为、先进事例", "营造全社会促进文明行为的浓厚氛围"]⟩
theorem rule_9c19719dea49_24 (e : Evidence) :
    (review check_9c19719dea49_24 e = .supported ↔
      check_9c19719dea49_24.actions ≠ [] ∧ e.scope check_9c19719dea49_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9c19719dea49_24.actions, e.action s = .yes) ∧
    (review check_9c19719dea49_24 e = .gap ↔
      check_9c19719dea49_24.actions ≠ [] ∧ e.scope check_9c19719dea49_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9c19719dea49_24.actions, e.action s = .no) :=
  outcomes check_9c19719dea49_24 e
example : tests check_9c19719dea49_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
