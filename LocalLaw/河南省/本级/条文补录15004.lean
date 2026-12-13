import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二十二条（节选）　按照国家和我省有关规定组建的群防群治组织所需经费，可以通过财政补贴，受益单位和个人适当投入人力、物力、财力以及社会捐助等合法渠道解决。
可选行为记录
-/
def check_e3c15382db1c_22 : Rule :=
  ⟨"按照国家和我省有关规定组建的群防群治组织所需经费，", "通过财政补贴，受益单位和个人适当投入人力、物力、财力以及社会捐助等合法渠道解决", .ordinary⟩
theorem rule_e3c15382db1c_22 (e : Evidence) :
    (review check_e3c15382db1c_22 e = success check_e3c15382db1c_22.mode ↔
      e.scope check_e3c15382db1c_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e3c15382db1c_22 e = .yes ∧ e.actionRecord check_e3c15382db1c_22.action = .yes) ∧
    (review check_e3c15382db1c_22 e = .unused ↔
      e.scope check_e3c15382db1c_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e3c15382db1c_22 e, unused_iff check_e3c15382db1c_22 e⟩
example : tests check_e3c15382db1c_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
