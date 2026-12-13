import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第十二条（节选）　村庄规划以行政村或者若干个相邻行政村为单元编制，也可以以自然村或者相对集中的若干个自然村为单元编制。
可选行为记录
-/
def check_d03d68c0bed9_12 : Rule :=
  ⟨"村庄规划以行政村或者若干个相邻行政村为单元编制，也", "以自然村或者相对集中的若干个自然村为单元编制", .ordinary⟩
theorem rule_d03d68c0bed9_12 (e : Evidence) :
    (review check_d03d68c0bed9_12 e = success check_d03d68c0bed9_12.mode ↔
      e.scope check_d03d68c0bed9_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d03d68c0bed9_12 e = .yes ∧ e.actionRecord check_d03d68c0bed9_12.action = .yes) ∧
    (review check_d03d68c0bed9_12 e = .unused ↔
      e.scope check_d03d68c0bed9_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d03d68c0bed9_12 e, unused_iff check_d03d68c0bed9_12 e⟩
example : tests check_d03d68c0bed9_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第十八条（节选）　村庄规划可以预留建设用地，用于村民住宅、村庄公共设施、公益事业建设和产业发展等。
可选行为记录
-/
def check_d03d68c0bed9_18 : Rule :=
  ⟨"村庄规划", "预留建设用地，用于村民住宅、村庄公共设施、公益事业建设和产业发展等", .ordinary⟩
theorem rule_d03d68c0bed9_18 (e : Evidence) :
    (review check_d03d68c0bed9_18 e = success check_d03d68c0bed9_18.mode ↔
      e.scope check_d03d68c0bed9_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d03d68c0bed9_18 e = .yes ∧ e.actionRecord check_d03d68c0bed9_18.action = .yes) ∧
    (review check_d03d68c0bed9_18 e = .unused ↔
      e.scope check_d03d68c0bed9_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d03d68c0bed9_18 e, unused_iff check_d03d68c0bed9_18 e⟩
example : tests check_d03d68c0bed9_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
