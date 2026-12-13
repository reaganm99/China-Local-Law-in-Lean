import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第十一条（节选）　景区应当践行扶危济困、助人为乐的无障碍服务理念，建立无障碍服务制度，组织无障碍服务志愿者队伍，设立志愿者服务热线，设置无障碍绿色通道。
核对同一事项的多项行动记录
-/
def check_50eba88030dc_11 : Rule :=
  ⟨"景区应当", ["践行扶危济困、助人为乐的无障碍服务理念", "建立无障碍服务制度", "组织无障碍服务志愿者队伍", "设立志愿者服务热线", "设置无障碍绿色通道"]⟩
theorem rule_50eba88030dc_11 (e : Evidence) :
    (review check_50eba88030dc_11 e = .supported ↔
      check_50eba88030dc_11.actions ≠ [] ∧ e.scope check_50eba88030dc_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_50eba88030dc_11.actions, e.action s = .yes) ∧
    (review check_50eba88030dc_11 e = .gap ↔
      check_50eba88030dc_11.actions ≠ [] ∧ e.scope check_50eba88030dc_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_50eba88030dc_11.actions, e.action s = .no) :=
  outcomes check_50eba88030dc_11 e
example : tests check_50eba88030dc_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
