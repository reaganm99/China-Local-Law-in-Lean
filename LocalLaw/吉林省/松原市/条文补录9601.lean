import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第二十八条（节选）　村容村貌建设应当突出乡土特色和地域民族特点，保护文物古迹和传统村落、历史文化名村名镇和文物。
核对同一事项的多项行动记录
-/
def check_9ba7285563b9_28 : Rule :=
  ⟨"村容村貌建设应当", ["突出乡土特色和地域民族特点", "保护文物古迹和传统村落、历史文化名村名镇和文物"]⟩
theorem rule_9ba7285563b9_28 (e : Evidence) :
    (review check_9ba7285563b9_28 e = .supported ↔
      check_9ba7285563b9_28.actions ≠ [] ∧ e.scope check_9ba7285563b9_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9ba7285563b9_28.actions, e.action s = .yes) ∧
    (review check_9ba7285563b9_28 e = .gap ↔
      check_9ba7285563b9_28.actions ≠ [] ∧ e.scope check_9ba7285563b9_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9ba7285563b9_28.actions, e.action s = .no) :=
  outcomes check_9ba7285563b9_28 e
example : tests check_9ba7285563b9_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第二十七条（节选）　管理机构应当制定入园车辆管理细则，明确车辆类型、行驶路线、行驶速度和停放场地等要求，切实保障游客的游览和安全。
核对同一事项的多项行动记录
-/
def check_eabaa9c45c24_27 : Rule :=
  ⟨"管理机构应当", ["制定入园车辆管理细则", "明确车辆类型、行驶路线、行驶速度和停放场地等要求", "切实保障游客的游览和安全"]⟩
theorem rule_eabaa9c45c24_27 (e : Evidence) :
    (review check_eabaa9c45c24_27 e = .supported ↔
      check_eabaa9c45c24_27.actions ≠ [] ∧ e.scope check_eabaa9c45c24_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eabaa9c45c24_27.actions, e.action s = .yes) ∧
    (review check_eabaa9c45c24_27 e = .gap ↔
      check_eabaa9c45c24_27.actions ≠ [] ∧ e.scope check_eabaa9c45c24_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eabaa9c45c24_27.actions, e.action s = .no) :=
  outcomes check_eabaa9c45c24_27 e
example : tests check_eabaa9c45c24_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
