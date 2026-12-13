import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第十二条（节选）　市、县人民政府及其有关部门编制涉及卫河流域的相关规划，应当加强与毗邻同级人民政府及其有关部门和海河水利委员会及其所属管理机构的沟通，严格落实国家、流域和省有关规划和管控要求，确保规划目标协调统一、规划措施相互衔接。
核对同一事项的多项行动记录
-/
def check_47cf90c40795_12 : Rule :=
  ⟨"市、县人民政府及其有关部门编制涉及卫河流域的相关规划，应当", ["加强与毗邻同级人民政府及其有关部门和海河水利委员会及其所属管理机构的沟通", "严格落实国家、流域和省有关规划和管控要求", "确保规划目标协调统一、规划措施相互衔接"]⟩
theorem rule_47cf90c40795_12 (e : Evidence) :
    (review check_47cf90c40795_12 e = .supported ↔
      check_47cf90c40795_12.actions ≠ [] ∧ e.scope check_47cf90c40795_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_47cf90c40795_12.actions, e.action s = .yes) ∧
    (review check_47cf90c40795_12 e = .gap ↔
      check_47cf90c40795_12.actions ≠ [] ∧ e.scope check_47cf90c40795_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_47cf90c40795_12.actions, e.action s = .no) :=
  outcomes check_47cf90c40795_12 e
example : tests check_47cf90c40795_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第三条（节选）　社会治理工作应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，强化系统治理、依法治理、综合治理、源头治理，构建共建共治共享的社会治理格局。
核对同一事项的多项行动记录
-/
def check_04113739a785_3 : Rule :=
  ⟨"社会治理工作应当", ["坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑", "强化系统治理、依法治理、综合治理、源头治理", "构建共建共治共享的社会治理格局"]⟩
theorem rule_04113739a785_3 (e : Evidence) :
    (review check_04113739a785_3 e = .supported ↔
      check_04113739a785_3.actions ≠ [] ∧ e.scope check_04113739a785_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_04113739a785_3.actions, e.action s = .yes) ∧
    (review check_04113739a785_3 e = .gap ↔
      check_04113739a785_3.actions ≠ [] ∧ e.scope check_04113739a785_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_04113739a785_3.actions, e.action s = .no) :=
  outcomes check_04113739a785_3 e
example : tests check_04113739a785_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
