import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第九条（节选）　建筑集中成片、历史遗存较为丰富、传统格局和历史文化风貌较为完整、真实反映随州特定历史时期地域文化的区域，可以依法确定为历史文化街区。
可选行为记录
-/
def check_9c8f83b0b965_9 : Rule :=
  ⟨"建筑集中成片、历史遗存较为丰富、传统格局和历史文化风貌较为完整、真实反映随州特定历史时期地域文化的区域，", "依法确定为历史文化街区", .ordinary⟩
theorem rule_9c8f83b0b965_9 (e : Evidence) :
    (review check_9c8f83b0b965_9 e = success check_9c8f83b0b965_9.mode ↔
      e.scope check_9c8f83b0b965_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9c8f83b0b965_9 e = .yes ∧ e.actionRecord check_9c8f83b0b965_9.action = .yes) ∧
    (review check_9c8f83b0b965_9 e = .unused ↔
      e.scope check_9c8f83b0b965_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9c8f83b0b965_9 e, unused_iff check_9c8f83b0b965_9 e⟩
example : tests check_9c8f83b0b965_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
