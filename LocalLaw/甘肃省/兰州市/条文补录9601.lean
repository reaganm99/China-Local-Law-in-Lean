import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第五条（节选）　供热用热应当坚持统一规划、合理布局，保障安全、优质服务，规范用热、节能环保的原则。
核对同一事项的多项行动记录
-/
def check_196f303b1151_5 : Rule :=
  ⟨"供热用热应当", ["坚持统一规划、合理布局", "保障安全、优质服务", "规范用热、节能环保的原则"]⟩
theorem rule_196f303b1151_5 (e : Evidence) :
    (review check_196f303b1151_5 e = .supported ↔
      check_196f303b1151_5.actions ≠ [] ∧ e.scope check_196f303b1151_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_196f303b1151_5.actions, e.action s = .yes) ∧
    (review check_196f303b1151_5 e = .gap ↔
      check_196f303b1151_5.actions ≠ [] ∧ e.scope check_196f303b1151_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_196f303b1151_5.actions, e.action s = .no) :=
  outcomes check_196f303b1151_5 e
example : tests check_196f303b1151_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第九条（节选）　市、县人民政府应当建立城乡规划专家咨询论证和公众听证制度，充分征求、听取专家和公众意见。
核对同一事项的多项行动记录
-/
def check_63e4f5ba690c_9 : Rule :=
  ⟨"市、县人民政府应当", ["建立城乡规划专家咨询论证和公众听证制度", "充分征求、听取专家和公众意见"]⟩
theorem rule_63e4f5ba690c_9 (e : Evidence) :
    (review check_63e4f5ba690c_9 e = .supported ↔
      check_63e4f5ba690c_9.actions ≠ [] ∧ e.scope check_63e4f5ba690c_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_63e4f5ba690c_9.actions, e.action s = .yes) ∧
    (review check_63e4f5ba690c_9 e = .gap ↔
      check_63e4f5ba690c_9.actions ≠ [] ∧ e.scope check_63e4f5ba690c_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_63e4f5ba690c_9.actions, e.action s = .no) :=
  outcomes check_63e4f5ba690c_9 e
example : tests check_63e4f5ba690c_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第二十七条（节选）　共享自行车运营单位应当采取技术措施，防止未满十二周岁的未成年人使用共享自行车。
核对同一事项的多项行动记录
-/
def check_8e6dd975685d_27 : Rule :=
  ⟨"共享自行车运营单位应当", ["采取技术措施", "防止未满十二周岁的未成年人使用共享自行车"]⟩
theorem rule_8e6dd975685d_27 (e : Evidence) :
    (review check_8e6dd975685d_27 e = .supported ↔
      check_8e6dd975685d_27.actions ≠ [] ∧ e.scope check_8e6dd975685d_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8e6dd975685d_27.actions, e.action s = .yes) ∧
    (review check_8e6dd975685d_27 e = .gap ↔
      check_8e6dd975685d_27.actions ≠ [] ∧ e.scope check_8e6dd975685d_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8e6dd975685d_27.actions, e.action s = .no) :=
  outcomes check_8e6dd975685d_27 e
example : tests check_8e6dd975685d_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
