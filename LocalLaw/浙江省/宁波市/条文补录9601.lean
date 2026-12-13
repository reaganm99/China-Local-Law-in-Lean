import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十八条（节选）　历史文化名城保护应当突出其文化功能和商业中心地位，改善居住环境和配套设施，提升城市品质内涵。
核对同一事项的多项行动记录
-/
def check_584f3ba643b1_28 : Rule :=
  ⟨"历史文化名城保护应当", ["突出其文化功能和商业中心地位", "改善居住环境和配套设施", "提升城市品质内涵"]⟩
theorem rule_584f3ba643b1_28 (e : Evidence) :
    (review check_584f3ba643b1_28 e = .supported ↔
      check_584f3ba643b1_28.actions ≠ [] ∧ e.scope check_584f3ba643b1_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_584f3ba643b1_28.actions, e.action s = .yes) ∧
    (review check_584f3ba643b1_28 e = .gap ↔
      check_584f3ba643b1_28.actions ≠ [] ∧ e.scope check_584f3ba643b1_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_584f3ba643b1_28.actions, e.action s = .no) :=
  outcomes check_584f3ba643b1_28 e
example : tests check_584f3ba643b1_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第三条（节选）　基层公共卫生服务应当坚持以人民健康为中心，遵循政府主导、部门协同、社会参与、彰显公益、医防并重的原则，推进公共卫生资源向基层倾斜，提升城乡居民全生命周期健康服务水平。
核对同一事项的多项行动记录
-/
def check_13ec7d6d111d_3 : Rule :=
  ⟨"基层公共卫生服务应当", ["坚持以人民健康为中心", "遵循政府主导、部门协同、社会参与、彰显公益、医防并重的原则", "推进公共卫生资源向基层倾斜", "提升城乡居民全生命周期健康服务水平"]⟩
theorem rule_13ec7d6d111d_3 (e : Evidence) :
    (review check_13ec7d6d111d_3 e = .supported ↔
      check_13ec7d6d111d_3.actions ≠ [] ∧ e.scope check_13ec7d6d111d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_13ec7d6d111d_3.actions, e.action s = .yes) ∧
    (review check_13ec7d6d111d_3 e = .gap ↔
      check_13ec7d6d111d_3.actions ≠ [] ∧ e.scope check_13ec7d6d111d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_13ec7d6d111d_3.actions, e.action s = .no) :=
  outcomes check_13ec7d6d111d_3 e
example : tests check_13ec7d6d111d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十五条（节选）　装卸和运输煤炭、垃圾、渣土、砂石、土方、灰浆、混凝土等散装、流体物料的车辆，应当设置密闭装置，防止物料遗撒。
核对同一事项的多项行动记录
-/
def check_32273f68a95a_45 : Rule :=
  ⟨"装卸和运输煤炭、垃圾、渣土、砂石、土方、灰浆、混凝土等散装、流体物料的车辆，应当", ["设置密闭装置", "防止物料遗撒"]⟩
theorem rule_32273f68a95a_45 (e : Evidence) :
    (review check_32273f68a95a_45 e = .supported ↔
      check_32273f68a95a_45.actions ≠ [] ∧ e.scope check_32273f68a95a_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_32273f68a95a_45.actions, e.action s = .yes) ∧
    (review check_32273f68a95a_45 e = .gap ↔
      check_32273f68a95a_45.actions ≠ [] ∧ e.scope check_32273f68a95a_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_32273f68a95a_45.actions, e.action s = .no) :=
  outcomes check_32273f68a95a_45 e
example : tests check_32273f68a95a_45 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第三条（节选）　发展学前教育是政府、社会、家庭和学前教育机构的共同责任，应当坚持公益性和普惠性，坚持政府主导、社会参与、公办民办并举，构建覆盖城乡、均衡发展的学前教育公共服务体系，保障学龄前儿童接受学前教育。
核对同一事项的多项行动记录
-/
def check_7fec29b3729d_3 : Rule :=
  ⟨"发展学前教育是政府、社会、家庭和学前教育机构的共同责任，应当", ["坚持公益性和普惠性", "坚持政府主导、社会参与、公办民办并举", "构建覆盖城乡、均衡发展的学前教育公共服务体系", "保障学龄前儿童接受学前教育"]⟩
theorem rule_7fec29b3729d_3 (e : Evidence) :
    (review check_7fec29b3729d_3 e = .supported ↔
      check_7fec29b3729d_3.actions ≠ [] ∧ e.scope check_7fec29b3729d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7fec29b3729d_3.actions, e.action s = .yes) ∧
    (review check_7fec29b3729d_3 e = .gap ↔
      check_7fec29b3729d_3.actions ≠ [] ∧ e.scope check_7fec29b3729d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7fec29b3729d_3.actions, e.action s = .no) :=
  outcomes check_7fec29b3729d_3 e
example : tests check_7fec29b3729d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
