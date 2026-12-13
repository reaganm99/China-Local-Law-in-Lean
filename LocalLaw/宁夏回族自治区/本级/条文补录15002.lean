import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十八条（节选）　上列人员参加选举的方式，由选举委员会与有关执行机关共同决定，可以在流动票箱投票，或者委托有选举权的亲属或者其他选民代为投票。
可选行为记录
-/
def check_da67b11b6fa3_18 : Rule :=
  ⟨"上列人员参加选举的方式，由选举委员会与有关执行机关共同决定，", "在流动票箱投票，或者委托有选举权的亲属或者其他选民代为投票", .ordinary⟩
theorem rule_da67b11b6fa3_18 (e : Evidence) :
    (review check_da67b11b6fa3_18 e = success check_da67b11b6fa3_18.mode ↔
      e.scope check_da67b11b6fa3_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_da67b11b6fa3_18 e = .yes ∧ e.actionRecord check_da67b11b6fa3_18.action = .yes) ∧
    (review check_da67b11b6fa3_18 e = .unused ↔
      e.scope check_da67b11b6fa3_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_da67b11b6fa3_18 e, unused_iff check_da67b11b6fa3_18 e⟩
example : tests check_da67b11b6fa3_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
