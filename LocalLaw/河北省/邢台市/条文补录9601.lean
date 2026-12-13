import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第四条（节选）　传统村落保护应当坚持政府引导、村民主体、社会参与，遵循保护优先、合理利用，科学规划、严格管理，突出特色、活态传承的原则。
核对同一事项的多项行动记录
-/
def check_4c5890a747ac_4 : Rule :=
  ⟨"传统村落保护应当", ["坚持政府引导、村民主体、社会参与", "遵循保护优先、合理利用", "科学规划、严格管理", "突出特色、活态传承的原则"]⟩
theorem rule_4c5890a747ac_4 (e : Evidence) :
    (review check_4c5890a747ac_4 e = .supported ↔
      check_4c5890a747ac_4.actions ≠ [] ∧ e.scope check_4c5890a747ac_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4c5890a747ac_4.actions, e.action s = .yes) ∧
    (review check_4c5890a747ac_4 e = .gap ↔
      check_4c5890a747ac_4.actions ≠ [] ∧ e.scope check_4c5890a747ac_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4c5890a747ac_4.actions, e.action s = .no) :=
  outcomes check_4c5890a747ac_4 e
example : tests check_4c5890a747ac_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第十五条（节选）　编制历史文化名城、名镇、名村、街区保护规划，应当维护历史文化遗产的真实性和完整性，保持传统格局、历史风貌和空间尺度，保护与其相互依存的人文景观、自然景观和背景环境，加强对建筑高度和建筑形态、景观视廊以及其他相关要素的管控、引导。
核对同一事项的多项行动记录
-/
def check_30d470be526d_15 : Rule :=
  ⟨"编制历史文化名城、名镇、名村、街区保护规划，应当", ["维护历史文化遗产的真实性和完整性", "保持传统格局、历史风貌和空间尺度", "保护与其相互依存的人文景观、自然景观和背景环境", "加强对建筑高度和建筑形态、景观视廊以及其他相关要素的管控、引导"]⟩
theorem rule_30d470be526d_15 (e : Evidence) :
    (review check_30d470be526d_15 e = .supported ↔
      check_30d470be526d_15.actions ≠ [] ∧ e.scope check_30d470be526d_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_30d470be526d_15.actions, e.action s = .yes) ∧
    (review check_30d470be526d_15 e = .gap ↔
      check_30d470be526d_15.actions ≠ [] ∧ e.scope check_30d470be526d_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_30d470be526d_15.actions, e.action s = .no) :=
  outcomes check_30d470be526d_15 e
example : tests check_30d470be526d_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第二十六条（节选）　生产工艺流程、手工技能、原料配方、商标商号、经营管理模式、企业文化等非物质工业遗产应当做好相关档案资料的保护，注重传承与传播。
核对同一事项的多项行动记录
-/
def check_fe9b8ebaac3c_26 : Rule :=
  ⟨"生产工艺流程、手工技能、原料配方、商标商号、经营管理模式、企业文化等非物质工业遗产应当", ["做好相关档案资料的保护", "注重传承与传播"]⟩
theorem rule_fe9b8ebaac3c_26 (e : Evidence) :
    (review check_fe9b8ebaac3c_26 e = .supported ↔
      check_fe9b8ebaac3c_26.actions ≠ [] ∧ e.scope check_fe9b8ebaac3c_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fe9b8ebaac3c_26.actions, e.action s = .yes) ∧
    (review check_fe9b8ebaac3c_26 e = .gap ↔
      check_fe9b8ebaac3c_26.actions ≠ [] ∧ e.scope check_fe9b8ebaac3c_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fe9b8ebaac3c_26.actions, e.action s = .no) :=
  outcomes check_fe9b8ebaac3c_26 e
example : tests check_fe9b8ebaac3c_26 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
