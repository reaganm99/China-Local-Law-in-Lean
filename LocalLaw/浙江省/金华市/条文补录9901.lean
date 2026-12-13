import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用市的地方性法规设定的部分规定。
可选行为记录
-/
def check_9b09218cc756_66 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用市的地方性法规设定的部分规定", .ordinary⟩
theorem rule_9b09218cc756_66 (e : Evidence) :
    (review check_9b09218cc756_66 e = success check_9b09218cc756_66.mode ↔
      e.scope check_9b09218cc756_66.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9b09218cc756_66 e = .yes ∧ e.actionRecord check_9b09218cc756_66.action = .yes) ∧
    (review check_9b09218cc756_66 e = .unused ↔
      e.scope check_9b09218cc756_66.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9b09218cc756_66 e, unused_iff check_9b09218cc756_66 e⟩
example : tests check_9b09218cc756_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
