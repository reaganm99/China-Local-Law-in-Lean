import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第十一条（节选）　一切国家机关、政党和社会团体、企业事业组织、公民都可以向常务委员会提出制定、修改或者废止地方性法规的建议。
可选行为记录
-/
def check_3fd52927ae36_11 : Rule :=
  ⟨"一切国家机关、政党和社会团体、企业事业组织、公民都", "向常务委员会提出制定、修改或者废止地方性法规的建议", .ordinary⟩
theorem rule_3fd52927ae36_11 (e : Evidence) :
    (review check_3fd52927ae36_11 e = success check_3fd52927ae36_11.mode ↔
      e.scope check_3fd52927ae36_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3fd52927ae36_11 e = .yes ∧ e.actionRecord check_3fd52927ae36_11.action = .yes) ∧
    (review check_3fd52927ae36_11 e = .unused ↔
      e.scope check_3fd52927ae36_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3fd52927ae36_11 e, unused_iff check_3fd52927ae36_11 e⟩
example : tests check_3fd52927ae36_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第三十一条（节选）　历史建筑保护责任人可以委托县级以上人民政府或者镇人民政府、街道办事处代为管理，与之签订委托合同，对历史建筑的保护责任和维修资金等事项作出约定。
可选委托记录
-/
def check_0e2108622560_31 : Rule :=
  ⟨"历史建筑保护责任人", "委托县级以上人民政府或者镇人民政府、街道办事处代为管理，与之签订委托合同，对历史建筑的保护责任和维修资金等事项作出约定", .delegate⟩
theorem rule_0e2108622560_31 (e : Evidence) :
    (review check_0e2108622560_31 e = success check_0e2108622560_31.mode ↔
      e.scope check_0e2108622560_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0e2108622560_31 e = .yes ∧ e.actionRecord check_0e2108622560_31.action = .yes) ∧
    (review check_0e2108622560_31 e = .unused ↔
      e.scope check_0e2108622560_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0e2108622560_31 e, unused_iff check_0e2108622560_31 e⟩
example : tests check_0e2108622560_31 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

end LocalLaw.Supplement
