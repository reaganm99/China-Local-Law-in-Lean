import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第三十二条（节选）　煤矿文化遗产在实施有效保护的前提下，可以结合国家产业政策从事以煤矿文化为主题的产业项目，对其合理有效使用，发挥煤矿文化遗产原有功能的利用价值。
可选行为记录
-/
def check_734a06b70d45_32 : Rule :=
  ⟨"煤矿文化遗产在实施有效保护的前提下，", "结合国家产业政策从事以煤矿文化为主题的产业项目，对其合理有效使用，发挥煤矿文化遗产原有功能的利用价值", .ordinary⟩
theorem rule_734a06b70d45_32 (e : Evidence) :
    (review check_734a06b70d45_32 e = success check_734a06b70d45_32.mode ↔
      e.scope check_734a06b70d45_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_734a06b70d45_32 e = .yes ∧ e.actionRecord check_734a06b70d45_32.action = .yes) ∧
    (review check_734a06b70d45_32 e = .unused ↔
      e.scope check_734a06b70d45_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_734a06b70d45_32 e, unused_iff check_734a06b70d45_32 e⟩
example : tests check_734a06b70d45_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
