import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第二十六条（节选）　房屋建筑工程项目满足土地、规划条件，建设单位确定施工单位后，可以按照基坑支护和土方开挖、地基基础和地下结构、地上结构等施工进展顺序，分阶段申请办理施工许可证。
可选行为记录
-/
def check_04431e27f7f3_26 : Rule :=
  ⟨"房屋建筑工程项目满足土地、规划条件，建设单位确定施工单位后，", "按照基坑支护和土方开挖、地基基础和地下结构、地上结构等施工进展顺序，分阶段申请办理施工许可证", .ordinary⟩
theorem rule_04431e27f7f3_26 (e : Evidence) :
    (review check_04431e27f7f3_26 e = success check_04431e27f7f3_26.mode ↔
      e.scope check_04431e27f7f3_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_04431e27f7f3_26 e = .yes ∧ e.actionRecord check_04431e27f7f3_26.action = .yes) ∧
    (review check_04431e27f7f3_26 e = .unused ↔
      e.scope check_04431e27f7f3_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_04431e27f7f3_26 e, unused_iff check_04431e27f7f3_26 e⟩
example : tests check_04431e27f7f3_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
