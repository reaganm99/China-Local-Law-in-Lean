import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三条（节选）　发展全域旅游，应当坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，促进各民族交往交流交融。
核对同一事项的多项行动记录
-/
def check_f15b0f499e32_3 : Rule :=
  ⟨"发展全域旅游，应当", ["坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线", "促进各民族交往交流交融"]⟩
theorem rule_f15b0f499e32_3 (e : Evidence) :
    (review check_f15b0f499e32_3 e = .supported ↔
      check_f15b0f499e32_3.actions ≠ [] ∧ e.scope check_f15b0f499e32_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f15b0f499e32_3.actions, e.action s = .yes) ∧
    (review check_f15b0f499e32_3 e = .gap ↔
      check_f15b0f499e32_3.actions ≠ [] ∧ e.scope check_f15b0f499e32_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f15b0f499e32_3.actions, e.action s = .no) :=
  outcomes check_f15b0f499e32_3 e
example : tests check_f15b0f499e32_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第四条（节选）　推进民族团结进步事业，应当坚持中国共产党的领导，坚持以人民为中心，坚持各民族一律平等，坚持依法治理民族事务。
核对同一事项的多项行动记录
-/
def check_aab9b8466081_4 : Rule :=
  ⟨"推进民族团结进步事业，应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持各民族一律平等", "坚持依法治理民族事务"]⟩
theorem rule_aab9b8466081_4 (e : Evidence) :
    (review check_aab9b8466081_4 e = .supported ↔
      check_aab9b8466081_4.actions ≠ [] ∧ e.scope check_aab9b8466081_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aab9b8466081_4.actions, e.action s = .yes) ∧
    (review check_aab9b8466081_4 e = .gap ↔
      check_aab9b8466081_4.actions ≠ [] ∧ e.scope check_aab9b8466081_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aab9b8466081_4.actions, e.action s = .no) :=
  outcomes check_aab9b8466081_4 e
example : tests check_aab9b8466081_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第三条（节选）　开发、利用、节约、保护水资源和防治水害应当全面规划、统筹兼顾、标本兼治、综合利用、有效保护、讲求效益，发挥水资源的多种功能。
核对同一事项的多项行动记录
-/
def check_d3f1b09438f5_3 : Rule :=
  ⟨"开发、利用、节约、保护水资源和防治水害应当", ["全面规划、统筹兼顾、标本兼治、综合利用、有效保护、讲求效益", "发挥水资源的多种功能"]⟩
theorem rule_d3f1b09438f5_3 (e : Evidence) :
    (review check_d3f1b09438f5_3 e = .supported ↔
      check_d3f1b09438f5_3.actions ≠ [] ∧ e.scope check_d3f1b09438f5_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d3f1b09438f5_3.actions, e.action s = .yes) ∧
    (review check_d3f1b09438f5_3 e = .gap ↔
      check_d3f1b09438f5_3.actions ≠ [] ∧ e.scope check_d3f1b09438f5_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d3f1b09438f5_3.actions, e.action s = .no) :=
  outcomes check_d3f1b09438f5_3 e
example : tests check_d3f1b09438f5_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第三条（节选）　绿化工作应当坚持生态优先、城乡统筹、科学规划、全民参与、共建共享的原则，促进自然生态与人居环境可持续发展。
核对同一事项的多项行动记录
-/
def check_e4e2300e5ea0_3 : Rule :=
  ⟨"绿化工作应当", ["坚持生态优先、城乡统筹、科学规划、全民参与、共建共享的原则", "促进自然生态与人居环境可持续发展"]⟩
theorem rule_e4e2300e5ea0_3 (e : Evidence) :
    (review check_e4e2300e5ea0_3 e = .supported ↔
      check_e4e2300e5ea0_3.actions ≠ [] ∧ e.scope check_e4e2300e5ea0_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e4e2300e5ea0_3.actions, e.action s = .yes) ∧
    (review check_e4e2300e5ea0_3 e = .gap ↔
      check_e4e2300e5ea0_3.actions ≠ [] ∧ e.scope check_e4e2300e5ea0_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e4e2300e5ea0_3.actions, e.action s = .no) :=
  outcomes check_e4e2300e5ea0_3 e
example : tests check_e4e2300e5ea0_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
