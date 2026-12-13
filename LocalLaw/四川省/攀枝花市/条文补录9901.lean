import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第二十条（节选）　因保护和复壮攀枝花苏铁种群需要，经野生植物主管部门和有关单位批准，可以在自然保护区内开展有利于主要保护对象保护和恢复的人工干预措施，保护和恢复其生长环境。
可选行为记录
-/
def check_b63c04058019_20 : Rule :=
  ⟨"因保护和复壮攀枝花苏铁种群需要，经野生植物主管部门和有关单位批准，", "在自然保护区内开展有利于主要保护对象保护和恢复的人工干预措施，保护和恢复其生长环境", .ordinary⟩
theorem rule_b63c04058019_20 (e : Evidence) :
    (review check_b63c04058019_20 e = success check_b63c04058019_20.mode ↔
      e.scope check_b63c04058019_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b63c04058019_20 e = .yes ∧ e.actionRecord check_b63c04058019_20.action = .yes) ∧
    (review check_b63c04058019_20 e = .unused ↔
      e.scope check_b63c04058019_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b63c04058019_20 e, unused_iff check_b63c04058019_20 e⟩
example : tests check_b63c04058019_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
