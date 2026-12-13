import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第四条（节选）　宾阳炮龙文化保护工作应当坚持以铸牢中华民族共同体意识为主线，弘扬社会主义核心价值观，遵循政府主导、社会参与、尊重习俗、传承发展和合理利用的原则。
核对同一事项的多项行动记录
-/
def check_b451cc6968c0_4 : Rule :=
  ⟨"宾阳炮龙文化保护工作应当", ["坚持以铸牢中华民族共同体意识为主线", "弘扬社会主义核心价值观", "遵循政府主导、社会参与、尊重习俗、传承发展和合理利用的原则"]⟩
theorem rule_b451cc6968c0_4 (e : Evidence) :
    (review check_b451cc6968c0_4 e = .supported ↔
      check_b451cc6968c0_4.actions ≠ [] ∧ e.scope check_b451cc6968c0_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b451cc6968c0_4.actions, e.action s = .yes) ∧
    (review check_b451cc6968c0_4 e = .gap ↔
      check_b451cc6968c0_4.actions ≠ [] ∧ e.scope check_b451cc6968c0_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b451cc6968c0_4.actions, e.action s = .no) :=
  outcomes check_b451cc6968c0_4 e
example : tests check_b451cc6968c0_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第十七条（节选）　征收茉莉花种植基地的土地，应当征求相关部门意见，依法办理征收手续。
核对同一事项的多项行动记录
-/
def check_849bde8cc364_17 : Rule :=
  ⟨"征收茉莉花种植基地的土地，应当", ["征求相关部门意见", "依法办理征收手续"]⟩
theorem rule_849bde8cc364_17 (e : Evidence) :
    (review check_849bde8cc364_17 e = .supported ↔
      check_849bde8cc364_17.actions ≠ [] ∧ e.scope check_849bde8cc364_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_849bde8cc364_17.actions, e.action s = .yes) ∧
    (review check_849bde8cc364_17 e = .gap ↔
      check_849bde8cc364_17.actions ≠ [] ∧ e.scope check_849bde8cc364_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_849bde8cc364_17.actions, e.action s = .no) :=
  outcomes check_849bde8cc364_17 e
example : tests check_849bde8cc364_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
