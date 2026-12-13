import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四十九条（节选）　乡村公共服务应当保留必要的线下服务渠道，保障残疾人、老年人等群体选择传统服务方式的权利。
核对同一事项的多项行动记录
-/
def check_b5495c42a799_49 : Rule :=
  ⟨"乡村公共服务应当", ["保留必要的线下服务渠道", "保障残疾人、老年人等群体选择传统服务方式的权利"]⟩
theorem rule_b5495c42a799_49 (e : Evidence) :
    (review check_b5495c42a799_49 e = .supported ↔
      check_b5495c42a799_49.actions ≠ [] ∧ e.scope check_b5495c42a799_49.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b5495c42a799_49.actions, e.action s = .yes) ∧
    (review check_b5495c42a799_49 e = .gap ↔
      check_b5495c42a799_49.actions ≠ [] ∧ e.scope check_b5495c42a799_49.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b5495c42a799_49.actions, e.action s = .no) :=
  outcomes check_b5495c42a799_49 e
example : tests check_b5495c42a799_49 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第三条（节选）　知识产权保护和促进应当坚持激励创新、强化运用，依法保护、规范执法，科学管理、优化服务的原则。
核对同一事项的多项行动记录
-/
def check_4b9eec68d12d_3 : Rule :=
  ⟨"知识产权保护和促进应当", ["坚持激励创新、强化运用", "依法保护、规范执法", "科学管理、优化服务的原则"]⟩
theorem rule_4b9eec68d12d_3 (e : Evidence) :
    (review check_4b9eec68d12d_3 e = .supported ↔
      check_4b9eec68d12d_3.actions ≠ [] ∧ e.scope check_4b9eec68d12d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4b9eec68d12d_3.actions, e.action s = .yes) ∧
    (review check_4b9eec68d12d_3 e = .gap ↔
      check_4b9eec68d12d_3.actions ≠ [] ∧ e.scope check_4b9eec68d12d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4b9eec68d12d_3.actions, e.action s = .no) :=
  outcomes check_4b9eec68d12d_3 e
example : tests check_4b9eec68d12d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第十三条（节选）　钱塘新区应当坚持产城融合发展理念，统筹推进城市基础设施的整体规划和同步建设，积极发展绿色建造，推广绿色节能建筑，构建现代化综合交通体系，完善城市功能，营造宜居宜业宜游的良好环境。
核对同一事项的多项行动记录
-/
def check_00a0a3d1088b_13 : Rule :=
  ⟨"钱塘新区应当", ["坚持产城融合发展理念", "统筹推进城市基础设施的整体规划和同步建设", "积极发展绿色建造", "推广绿色节能建筑", "构建现代化综合交通体系", "完善城市功能", "营造宜居宜业宜游的良好环境"]⟩
theorem rule_00a0a3d1088b_13 (e : Evidence) :
    (review check_00a0a3d1088b_13 e = .supported ↔
      check_00a0a3d1088b_13.actions ≠ [] ∧ e.scope check_00a0a3d1088b_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_00a0a3d1088b_13.actions, e.action s = .yes) ∧
    (review check_00a0a3d1088b_13 e = .gap ↔
      check_00a0a3d1088b_13.actions ≠ [] ∧ e.scope check_00a0a3d1088b_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_00a0a3d1088b_13.actions, e.action s = .no) :=
  outcomes check_00a0a3d1088b_13 e
example : tests check_00a0a3d1088b_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
