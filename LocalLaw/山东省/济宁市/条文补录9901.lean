import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第十七条（节选）　大运河岸线利用条件较好，河势基本稳定，岸线开发利用对防洪安全、河势稳定、供水安全、生态环境、遗产安全等影响较小的岸段，可以规划为开发利用区，依照本条例第四章的规定开发利用。
可选行为记录
-/
def check_461c8651c8b6_17 : Rule :=
  ⟨"大运河岸线利用条件较好，河势基本稳定，岸线开发利用对防洪安全、河势稳定、供水安全、生态环境、遗产安全等影响较小的岸段，", "规划为开发利用区，依照本条例第四章的规定开发利用", .ordinary⟩
theorem rule_461c8651c8b6_17 (e : Evidence) :
    (review check_461c8651c8b6_17 e = success check_461c8651c8b6_17.mode ↔
      e.scope check_461c8651c8b6_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_461c8651c8b6_17 e = .yes ∧ e.actionRecord check_461c8651c8b6_17.action = .yes) ∧
    (review check_461c8651c8b6_17 e = .unused ↔
      e.scope check_461c8651c8b6_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_461c8651c8b6_17 e, unused_iff check_461c8651c8b6_17 e⟩
example : tests check_461c8651c8b6_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
