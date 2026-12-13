import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第九条（节选）　保护资金可以通过财政、社会资助、门票收入中的资源保护费、资源有偿使用费等渠道筹集，专项用于风景名胜区的保护和管理。
可选行为记录
-/
def check_1477b432ceba_9 : Rule :=
  ⟨"保护资金", "通过财政、社会资助、门票收入中的资源保护费、资源有偿使用费等渠道筹集，专项用于风景名胜区的保护和管理", .ordinary⟩
theorem rule_1477b432ceba_9 (e : Evidence) :
    (review check_1477b432ceba_9 e = success check_1477b432ceba_9.mode ↔
      e.scope check_1477b432ceba_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1477b432ceba_9 e = .yes ∧ e.actionRecord check_1477b432ceba_9.action = .yes) ∧
    (review check_1477b432ceba_9 e = .unused ↔
      e.scope check_1477b432ceba_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1477b432ceba_9 e, unused_iff check_1477b432ceba_9 e⟩
example : tests check_1477b432ceba_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
