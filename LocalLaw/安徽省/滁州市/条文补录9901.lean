import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第九条（节选）　保护资金可以通过财政拨款、国家补助、社会资助、国外援助、资源有偿使用等渠道筹集，具体办法由市人民政府制定。
可选行为记录
-/
def check_a247c38206bb_9 : Rule :=
  ⟨"保护资金", "通过财政拨款、国家补助、社会资助、国外援助、资源有偿使用等渠道筹集，具体办法由市人民政府制定", .ordinary⟩
theorem rule_a247c38206bb_9 (e : Evidence) :
    (review check_a247c38206bb_9 e = success check_a247c38206bb_9.mode ↔
      e.scope check_a247c38206bb_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a247c38206bb_9 e = .yes ∧ e.actionRecord check_a247c38206bb_9.action = .yes) ∧
    (review check_a247c38206bb_9 e = .unused ↔
      e.scope check_a247c38206bb_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a247c38206bb_9 e, unused_iff check_a247c38206bb_9 e⟩
example : tests check_a247c38206bb_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
