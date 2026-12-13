import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第四十四条（节选）　本市应当优化通关流程，提高通关效率，完善申报方式，推广便利化口岸通关措施。
核对同一事项的多项行动记录
-/
def check_1374f146715e_44 : Rule :=
  ⟨"本市应当", ["优化通关流程", "提高通关效率", "完善申报方式", "推广便利化口岸通关措施"]⟩
theorem rule_1374f146715e_44 (e : Evidence) :
    (review check_1374f146715e_44 e = .supported ↔
      check_1374f146715e_44.actions ≠ [] ∧ e.scope check_1374f146715e_44.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1374f146715e_44.actions, e.action s = .yes) ∧
    (review check_1374f146715e_44 e = .gap ↔
      check_1374f146715e_44.actions ≠ [] ∧ e.scope check_1374f146715e_44.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1374f146715e_44.actions, e.action s = .no) :=
  outcomes check_1374f146715e_44 e
example : tests check_1374f146715e_44 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三条（节选）　发展学前教育，应当坚持公益性和普惠性，坚持政府主导、社会参与、公办民办并举，构建覆盖城乡、布局合理的学前教育公共服务体系。
核对同一事项的多项行动记录
-/
def check_7cc8d1f1f843_3 : Rule :=
  ⟨"发展学前教育，应当", ["坚持公益性和普惠性", "坚持政府主导、社会参与、公办民办并举", "构建覆盖城乡、布局合理的学前教育公共服务体系"]⟩
theorem rule_7cc8d1f1f843_3 (e : Evidence) :
    (review check_7cc8d1f1f843_3 e = .supported ↔
      check_7cc8d1f1f843_3.actions ≠ [] ∧ e.scope check_7cc8d1f1f843_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7cc8d1f1f843_3.actions, e.action s = .yes) ∧
    (review check_7cc8d1f1f843_3 e = .gap ↔
      check_7cc8d1f1f843_3.actions ≠ [] ∧ e.scope check_7cc8d1f1f843_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7cc8d1f1f843_3.actions, e.action s = .no) :=
  outcomes check_7cc8d1f1f843_3 e
example : tests check_7cc8d1f1f843_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
