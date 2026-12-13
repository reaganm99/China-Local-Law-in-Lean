import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第四十八条（节选）　业主大会授权的业主委员会和物业服务企业可以共同委托物业服务第三方评估机构测算物业服务价格，测算结果作为物业服务合同的组成部分，对双方具有约束力。
可选行为记录
-/
def check_a896823fe225_48 : Rule :=
  ⟨"业主大会授权的业主委员会和物业服务企业", "共同委托物业服务第三方评估机构测算物业服务价格，测算结果作为物业服务合同的组成部分，对双方具有约束力", .ordinary⟩
theorem rule_a896823fe225_48 (e : Evidence) :
    (review check_a896823fe225_48 e = success check_a896823fe225_48.mode ↔
      e.scope check_a896823fe225_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a896823fe225_48 e = .yes ∧ e.actionRecord check_a896823fe225_48.action = .yes) ∧
    (review check_a896823fe225_48 e = .unused ↔
      e.scope check_a896823fe225_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a896823fe225_48 e, unused_iff check_a896823fe225_48 e⟩
example : tests check_a896823fe225_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
