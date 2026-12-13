import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第十三条（节选）　有关部门应当规范招标投标工作流程，建立招标计划提前发布制度，加快推进招标投标项目业务网上办理，加强对评标专家的监督管理，合理确定招标底价，防止围标串标、恶意低价中标等违法违规行为的发生。
核对同一事项的多项行动记录
-/
def check_41a42e14d482_13 : Rule :=
  ⟨"有关部门应当", ["规范招标投标工作流程", "建立招标计划提前发布制度", "加快推进招标投标项目业务网上办理", "加强对评标专家的监督管理", "合理确定招标底价", "防止围标串标、恶意低价中标等违法违规行为的发生"]⟩
theorem rule_41a42e14d482_13 (e : Evidence) :
    (review check_41a42e14d482_13 e = .supported ↔
      check_41a42e14d482_13.actions ≠ [] ∧ e.scope check_41a42e14d482_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_41a42e14d482_13.actions, e.action s = .yes) ∧
    (review check_41a42e14d482_13 e = .gap ↔
      check_41a42e14d482_13.actions ≠ [] ∧ e.scope check_41a42e14d482_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_41a42e14d482_13.actions, e.action s = .no) :=
  outcomes check_41a42e14d482_13 e
example : tests check_41a42e14d482_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第十九条（节选）　移植古树名木应当制定移植方案，落实移植和复壮、养护费用，并依法办理审批手续。
核对同一事项的多项行动记录
-/
def check_2063620f0223_19 : Rule :=
  ⟨"移植古树名木应当", ["制定移植方案", "落实移植和复壮、养护费用", "并依法办理审批手续"]⟩
theorem rule_2063620f0223_19 (e : Evidence) :
    (review check_2063620f0223_19 e = .supported ↔
      check_2063620f0223_19.actions ≠ [] ∧ e.scope check_2063620f0223_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2063620f0223_19.actions, e.action s = .yes) ∧
    (review check_2063620f0223_19 e = .gap ↔
      check_2063620f0223_19.actions ≠ [] ∧ e.scope check_2063620f0223_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2063620f0223_19.actions, e.action s = .no) :=
  outcomes check_2063620f0223_19 e
example : tests check_2063620f0223_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第十二条（节选）　城市绿道规划应当构建公园绿地、山体、河湖水系、生态区和历史人文空间相互串联的绿道网络系统，突出健身、休闲、游憩功能。
核对同一事项的多项行动记录
-/
def check_51c709f4ad2e_12 : Rule :=
  ⟨"城市绿道规划应当", ["构建公园绿地、山体、河湖水系、生态区和历史人文空间相互串联的绿道网络系统", "突出健身、休闲、游憩功能"]⟩
theorem rule_51c709f4ad2e_12 (e : Evidence) :
    (review check_51c709f4ad2e_12 e = .supported ↔
      check_51c709f4ad2e_12.actions ≠ [] ∧ e.scope check_51c709f4ad2e_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_51c709f4ad2e_12.actions, e.action s = .yes) ∧
    (review check_51c709f4ad2e_12 e = .gap ↔
      check_51c709f4ad2e_12.actions ≠ [] ∧ e.scope check_51c709f4ad2e_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_51c709f4ad2e_12.actions, e.action s = .no) :=
  outcomes check_51c709f4ad2e_12 e
example : tests check_51c709f4ad2e_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
