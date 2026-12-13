import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第二十四条（节选）　政府投资建设的公共停车场，根据需要可以采取市场化运营模式，依法通过招标、拍卖等方式确定经营管理者进行运营、维护和管理。
可选行为记录
-/
def check_be880f346a46_24 : Rule :=
  ⟨"政府投资建设的公共停车场，根据需要", "采取市场化运营模式，依法通过招标、拍卖等方式确定经营管理者进行运营、维护和管理", .ordinary⟩
theorem rule_be880f346a46_24 (e : Evidence) :
    (review check_be880f346a46_24 e = success check_be880f346a46_24.mode ↔
      e.scope check_be880f346a46_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_be880f346a46_24 e = .yes ∧ e.actionRecord check_be880f346a46_24.action = .yes) ∧
    (review check_be880f346a46_24 e = .unused ↔
      e.scope check_be880f346a46_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_be880f346a46_24 e, unused_iff check_be880f346a46_24 e⟩
example : tests check_be880f346a46_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
