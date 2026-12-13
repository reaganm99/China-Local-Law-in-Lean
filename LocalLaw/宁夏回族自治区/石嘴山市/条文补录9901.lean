import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第四十三条（节选）　物业服务人可以将清洁卫生、园林绿化、秩序维护等部分专项服务事项委托给专业性服务组织或者其他第三人，并就该部分专项服务事项向业主负责。
可选行为记录
-/
def check_e18d872fbe8c_43 : Rule :=
  ⟨"物业服务人", "将清洁卫生、园林绿化、秩序维护等部分专项服务事项委托给专业性服务组织或者其他第三人，并就该部分专项服务事项向业主负责", .ordinary⟩
theorem rule_e18d872fbe8c_43 (e : Evidence) :
    (review check_e18d872fbe8c_43 e = success check_e18d872fbe8c_43.mode ↔
      e.scope check_e18d872fbe8c_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e18d872fbe8c_43 e = .yes ∧ e.actionRecord check_e18d872fbe8c_43.action = .yes) ∧
    (review check_e18d872fbe8c_43 e = .unused ↔
      e.scope check_e18d872fbe8c_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e18d872fbe8c_43 e, unused_iff check_e18d872fbe8c_43 e⟩
example : tests check_e18d872fbe8c_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
