import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第九条（节选）　集中式饮用水水源保护区分为一级保护区和二级保护区，必要时可以在保护区外划定一定的区域为准保护区。
可选行为记录
-/
def check_057b76f6d51c_9 : Rule :=
  ⟨"集中式饮用水水源保护区分为一级保护区和二级保护区，必要时", "在保护区外划定一定的区域为准保护区", .ordinary⟩
theorem rule_057b76f6d51c_9 (e : Evidence) :
    (review check_057b76f6d51c_9 e = success check_057b76f6d51c_9.mode ↔
      e.scope check_057b76f6d51c_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_057b76f6d51c_9 e = .yes ∧ e.actionRecord check_057b76f6d51c_9.action = .yes) ∧
    (review check_057b76f6d51c_9 e = .unused ↔
      e.scope check_057b76f6d51c_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_057b76f6d51c_9 e, unused_iff check_057b76f6d51c_9 e⟩
example : tests check_057b76f6d51c_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
