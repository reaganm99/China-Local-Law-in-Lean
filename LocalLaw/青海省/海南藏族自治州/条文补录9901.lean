import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第十五条（节选）　经营快递业务的企业向偏远农村牧区投递快件，可以依托乡镇服务站、村级服务点代为投递。
可选行为记录
-/
def check_8bb3989fbee3_15 : Rule :=
  ⟨"经营快递业务的企业向偏远农村牧区投递快件，", "依托乡镇服务站、村级服务点代为投递", .ordinary⟩
theorem rule_8bb3989fbee3_15 (e : Evidence) :
    (review check_8bb3989fbee3_15 e = success check_8bb3989fbee3_15.mode ↔
      e.scope check_8bb3989fbee3_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8bb3989fbee3_15 e = .yes ∧ e.actionRecord check_8bb3989fbee3_15.action = .yes) ∧
    (review check_8bb3989fbee3_15 e = .unused ↔
      e.scope check_8bb3989fbee3_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8bb3989fbee3_15 e, unused_iff check_8bb3989fbee3_15 e⟩
example : tests check_8bb3989fbee3_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
