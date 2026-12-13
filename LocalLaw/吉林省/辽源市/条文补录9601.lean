import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第四条（节选）　河道垃圾治理应当坚持统一领导、分级负责、部门联动、城乡统筹、社会参与、综合防治的原则，建立河道垃圾治理长效机制。
核对同一事项的多项行动记录
-/
def check_5e7102f40bf4_4 : Rule :=
  ⟨"河道垃圾治理应当", ["坚持统一领导、分级负责、部门联动、城乡统筹、社会参与、综合防治的原则", "建立河道垃圾治理长效机制"]⟩
theorem rule_5e7102f40bf4_4 (e : Evidence) :
    (review check_5e7102f40bf4_4 e = .supported ↔
      check_5e7102f40bf4_4.actions ≠ [] ∧ e.scope check_5e7102f40bf4_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5e7102f40bf4_4.actions, e.action s = .yes) ∧
    (review check_5e7102f40bf4_4 e = .gap ↔
      check_5e7102f40bf4_4.actions ≠ [] ∧ e.scope check_5e7102f40bf4_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5e7102f40bf4_4.actions, e.action s = .no) :=
  outcomes check_5e7102f40bf4_4 e
example : tests check_5e7102f40bf4_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第八条（节选）　各级人民政府和有关部门、基层群众性自治组织、新闻媒体应当加强河道管理保护相关法律、法规的宣传普及，提高公民的河道生态环境保护意识。
核对同一事项的多项行动记录
-/
def check_5e7102f40bf4_8 : Rule :=
  ⟨"各级人民政府和有关部门、基层群众性自治组织、新闻媒体应当", ["加强河道管理保护相关法律、法规的宣传普及", "提高公民的河道生态环境保护意识"]⟩
theorem rule_5e7102f40bf4_8 (e : Evidence) :
    (review check_5e7102f40bf4_8 e = .supported ↔
      check_5e7102f40bf4_8.actions ≠ [] ∧ e.scope check_5e7102f40bf4_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5e7102f40bf4_8.actions, e.action s = .yes) ∧
    (review check_5e7102f40bf4_8 e = .gap ↔
      check_5e7102f40bf4_8.actions ≠ [] ∧ e.scope check_5e7102f40bf4_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5e7102f40bf4_8.actions, e.action s = .no) :=
  outcomes check_5e7102f40bf4_8 e
example : tests check_5e7102f40bf4_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
