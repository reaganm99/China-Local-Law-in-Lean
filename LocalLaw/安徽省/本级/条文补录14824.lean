import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第五十七条（节选）　设区的市、县级人民政府根据本地实际，经法定程序批准，可以采取综合执法等方式实施旅游监督管理。
可选行为记录
-/
def check_950f5ebbbdd9_57 : Rule :=
  ⟨"设区的市、县级人民政府根据本地实际，经法定程序批准，", "采取综合执法等方式实施旅游监督管理", .ordinary⟩
theorem rule_950f5ebbbdd9_57 (e : Evidence) :
    (review check_950f5ebbbdd9_57 e = success check_950f5ebbbdd9_57.mode ↔
      e.scope check_950f5ebbbdd9_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_950f5ebbbdd9_57 e = .yes ∧ e.actionRecord check_950f5ebbbdd9_57.action = .yes) ∧
    (review check_950f5ebbbdd9_57 e = .unused ↔
      e.scope check_950f5ebbbdd9_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_950f5ebbbdd9_57 e, unused_iff check_950f5ebbbdd9_57 e⟩
example : tests check_950f5ebbbdd9_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
