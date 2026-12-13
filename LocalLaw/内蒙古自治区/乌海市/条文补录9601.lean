import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第六条（节选）　市、区人民政府及其有关部门、基层群众性自治组织和新闻媒体应当加强工业用地土壤污染防治宣传教育和科学普及，增强公众工业用地土壤污染防治意识，引导公众依法参与工业用地土壤污染防治工作。
核对同一事项的多项行动记录
-/
def check_f521d3dd0251_6 : Rule :=
  ⟨"市、区人民政府及其有关部门、基层群众性自治组织和新闻媒体应当", ["加强工业用地土壤污染防治宣传教育和科学普及", "增强公众工业用地土壤污染防治意识", "引导公众依法参与工业用地土壤污染防治工作"]⟩
theorem rule_f521d3dd0251_6 (e : Evidence) :
    (review check_f521d3dd0251_6 e = .supported ↔
      check_f521d3dd0251_6.actions ≠ [] ∧ e.scope check_f521d3dd0251_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f521d3dd0251_6.actions, e.action s = .yes) ∧
    (review check_f521d3dd0251_6 e = .gap ↔
      check_f521d3dd0251_6.actions ≠ [] ∧ e.scope check_f521d3dd0251_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f521d3dd0251_6.actions, e.action s = .no) :=
  outcomes check_f521d3dd0251_6 e
example : tests check_f521d3dd0251_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第七条（节选）　编制修订国民经济和社会发展规划、国土空间规划、工业园区规划、行业发展规划、重大建设项目布局规划等与水资源利用相关的规划，应当进行水资源论证，并突出节水评价内容。
核对同一事项的多项行动记录
-/
def check_8e3948ef8961_7 : Rule :=
  ⟨"编制修订国民经济和社会发展规划、国土空间规划、工业园区规划、行业发展规划、重大建设项目布局规划等与水资源利用相关的规划，应当", ["进行水资源论证", "并突出节水评价内容"]⟩
theorem rule_8e3948ef8961_7 (e : Evidence) :
    (review check_8e3948ef8961_7 e = .supported ↔
      check_8e3948ef8961_7.actions ≠ [] ∧ e.scope check_8e3948ef8961_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8e3948ef8961_7.actions, e.action s = .yes) ∧
    (review check_8e3948ef8961_7 e = .gap ↔
      check_8e3948ef8961_7.actions ≠ [] ∧ e.scope check_8e3948ef8961_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8e3948ef8961_7.actions, e.action s = .no) :=
  outcomes check_8e3948ef8961_7 e
example : tests check_8e3948ef8961_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
