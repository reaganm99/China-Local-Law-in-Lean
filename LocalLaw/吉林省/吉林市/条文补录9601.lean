import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第四条（节选）　发展旅游业应当坚持落实科学发展观，坚持保护与开发利用相结合、经济与社会协调发展的原则和发展大旅游、培育大市场、形成大产业的方针，促进旅游业全面、健康、可持续发展，配合拉动全市其他相关产业的发展和经济增长。
核对同一事项的多项行动记录
-/
def check_ef06595ad1cd_4 : Rule :=
  ⟨"发展旅游业应当", ["坚持落实科学发展观", "坚持保护与开发利用相结合、经济与社会协调发展的原则和发展大旅游、培育大市场、形成大产业的方针", "促进旅游业全面、健康、可持续发展", "配合拉动全市其他相关产业的发展和经济增长"]⟩
theorem rule_ef06595ad1cd_4 (e : Evidence) :
    (review check_ef06595ad1cd_4 e = .supported ↔
      check_ef06595ad1cd_4.actions ≠ [] ∧ e.scope check_ef06595ad1cd_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ef06595ad1cd_4.actions, e.action s = .yes) ∧
    (review check_ef06595ad1cd_4 e = .gap ↔
      check_ef06595ad1cd_4.actions ≠ [] ∧ e.scope check_ef06595ad1cd_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ef06595ad1cd_4.actions, e.action s = .no) :=
  outcomes check_ef06595ad1cd_4 e
example : tests check_ef06595ad1cd_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第十三条（节选）　科协应当指导和扶持企业科协开展科学技术活动，发挥企业科协的作用，推动企业技术进步。
核对同一事项的多项行动记录
-/
def check_5f03ad9ae78d_13 : Rule :=
  ⟨"科协应当", ["指导和扶持企业科协开展科学技术活动", "发挥企业科协的作用", "推动企业技术进步"]⟩
theorem rule_5f03ad9ae78d_13 (e : Evidence) :
    (review check_5f03ad9ae78d_13 e = .supported ↔
      check_5f03ad9ae78d_13.actions ≠ [] ∧ e.scope check_5f03ad9ae78d_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5f03ad9ae78d_13.actions, e.action s = .yes) ∧
    (review check_5f03ad9ae78d_13 e = .gap ↔
      check_5f03ad9ae78d_13.actions ≠ [] ∧ e.scope check_5f03ad9ae78d_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5f03ad9ae78d_13.actions, e.action s = .no) :=
  outcomes check_5f03ad9ae78d_13 e
example : tests check_5f03ad9ae78d_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
