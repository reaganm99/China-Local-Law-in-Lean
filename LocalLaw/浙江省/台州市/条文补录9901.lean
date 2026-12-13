import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十三条（节选）　经业主依法共同决定，业主共有的设施与公共空间，可以依法通过改建、扩建用于补充小区便民服务设施等。
可选行为记录
-/
def check_4464008d9449_23 : Rule :=
  ⟨"经业主依法共同决定，业主共有的设施与公共空间，", "依法通过改建、扩建用于补充小区便民服务设施等", .ordinary⟩
theorem rule_4464008d9449_23 (e : Evidence) :
    (review check_4464008d9449_23 e = success check_4464008d9449_23.mode ↔
      e.scope check_4464008d9449_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4464008d9449_23 e = .yes ∧ e.actionRecord check_4464008d9449_23.action = .yes) ∧
    (review check_4464008d9449_23 e = .unused ↔
      e.scope check_4464008d9449_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4464008d9449_23 e, unused_iff check_4464008d9449_23 e⟩
example : tests check_4464008d9449_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第十七条（节选）　在确保业主意思表示真实、有效的前提下，集体讨论、书面征求意见可以运用电子信息技术方式进行。
可选行为记录
-/
def check_2a6797460486_17 : Rule :=
  ⟨"在确保业主意思表示真实、有效的前提下，集体讨论、书面征求意见", "运用电子信息技术方式进行", .ordinary⟩
theorem rule_2a6797460486_17 (e : Evidence) :
    (review check_2a6797460486_17 e = success check_2a6797460486_17.mode ↔
      e.scope check_2a6797460486_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2a6797460486_17 e = .yes ∧ e.actionRecord check_2a6797460486_17.action = .yes) ∧
    (review check_2a6797460486_17 e = .unused ↔
      e.scope check_2a6797460486_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2a6797460486_17 e, unused_iff check_2a6797460486_17 e⟩
example : tests check_2a6797460486_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
