import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第二十八条（节选）　群防群治工作所需的经费，可以本着谁受益、谁出资的原则解决。
可选行为记录
-/
def check_bafad276c53f_28 : Rule :=
  ⟨"群防群治工作所需的经费，", "本着谁受益、谁出资的原则解决", .ordinary⟩
theorem rule_bafad276c53f_28 (e : Evidence) :
    (review check_bafad276c53f_28 e = success check_bafad276c53f_28.mode ↔
      e.scope check_bafad276c53f_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bafad276c53f_28 e = .yes ∧ e.actionRecord check_bafad276c53f_28.action = .yes) ∧
    (review check_bafad276c53f_28 e = .unused ↔
      e.scope check_bafad276c53f_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bafad276c53f_28 e, unused_iff check_bafad276c53f_28 e⟩
example : tests check_bafad276c53f_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
