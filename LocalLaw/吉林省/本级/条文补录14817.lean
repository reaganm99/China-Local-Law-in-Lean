import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十条（节选）　向全民健身事业捐赠资金、设施和器材的，享受税收等优惠政策，可以根据国家有关规定留名纪念。
可选行为记录
-/
def check_1924b68527be_30 : Rule :=
  ⟨"向全民健身事业捐赠资金、设施和器材的，享受税收等优惠政策，", "根据国家有关规定留名纪念", .ordinary⟩
theorem rule_1924b68527be_30 (e : Evidence) :
    (review check_1924b68527be_30 e = success check_1924b68527be_30.mode ↔
      e.scope check_1924b68527be_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1924b68527be_30 e = .yes ∧ e.actionRecord check_1924b68527be_30.action = .yes) ∧
    (review check_1924b68527be_30 e = .unused ↔
      e.scope check_1924b68527be_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1924b68527be_30 e, unused_iff check_1924b68527be_30 e⟩
example : tests check_1924b68527be_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
