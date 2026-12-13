import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第二十七条（节选）　本市各级人民政府可以采取奖励或者补助的方式，支持列入保护名录的客家围龙屋的维护修缮。
可选行为记录
-/
def check_45641bf89798_27 : Rule :=
  ⟨"本市各级人民政府", "采取奖励或者补助的方式，支持列入保护名录的客家围龙屋的维护修缮", .ordinary⟩
theorem rule_45641bf89798_27 (e : Evidence) :
    (review check_45641bf89798_27 e = success check_45641bf89798_27.mode ↔
      e.scope check_45641bf89798_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_45641bf89798_27 e = .yes ∧ e.actionRecord check_45641bf89798_27.action = .yes) ∧
    (review check_45641bf89798_27 e = .unused ↔
      e.scope check_45641bf89798_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_45641bf89798_27 e, unused_iff check_45641bf89798_27 e⟩
example : tests check_45641bf89798_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第十四条（节选）　建设项目可以汲取和借鉴客家围龙屋顺应自然地势地貌、涵养水源等建设理念，与海绵城市建设要求相结合，建设与客家优秀传统建筑文化相融合的示范项目。
可选行为记录
-/
def check_28e0f18d3994_14 : Rule :=
  ⟨"建设项目", "汲取和借鉴客家围龙屋顺应自然地势地貌、涵养水源等建设理念，与海绵城市建设要求相结合，建设与客家优秀传统建筑文化相融合的示范项目", .ordinary⟩
theorem rule_28e0f18d3994_14 (e : Evidence) :
    (review check_28e0f18d3994_14 e = success check_28e0f18d3994_14.mode ↔
      e.scope check_28e0f18d3994_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_28e0f18d3994_14 e = .yes ∧ e.actionRecord check_28e0f18d3994_14.action = .yes) ∧
    (review check_28e0f18d3994_14 e = .unused ↔
      e.scope check_28e0f18d3994_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_28e0f18d3994_14 e, unused_iff check_28e0f18d3994_14 e⟩
example : tests check_28e0f18d3994_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
