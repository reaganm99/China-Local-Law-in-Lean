import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第三十四条（节选）　常务委员会会议审议法规案，一般采用分组会议，根据需要也可以采用联组会议或者全体会议。
可选行为记录
-/
def check_098a6b3f1848_34 : Rule :=
  ⟨"常务委员会会议审议法规案，一般采用分组会议，根据需要也", "采用联组会议或者全体会议", .ordinary⟩
theorem rule_098a6b3f1848_34 (e : Evidence) :
    (review check_098a6b3f1848_34 e = success check_098a6b3f1848_34.mode ↔
      e.scope check_098a6b3f1848_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_098a6b3f1848_34 e = .yes ∧ e.actionRecord check_098a6b3f1848_34.action = .yes) ∧
    (review check_098a6b3f1848_34 e = .unused ↔
      e.scope check_098a6b3f1848_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_098a6b3f1848_34 e, unused_iff check_098a6b3f1848_34 e⟩
example : tests check_098a6b3f1848_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第四十四条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规案的必要性、可行性和合法性等重大问题存在较大意见分歧的，经主任会议同意，可以搁置审议。
可选行为记录
-/
def check_098a6b3f1848_44 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规案的必要性、可行性和合法性等重大问题存在较大意见分歧的，经主任会议同意，", "搁置审议", .ordinary⟩
theorem rule_098a6b3f1848_44 (e : Evidence) :
    (review check_098a6b3f1848_44 e = success check_098a6b3f1848_44.mode ↔
      e.scope check_098a6b3f1848_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_098a6b3f1848_44 e = .yes ∧ e.actionRecord check_098a6b3f1848_44.action = .yes) ∧
    (review check_098a6b3f1848_44 e = .unused ↔
      e.scope check_098a6b3f1848_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_098a6b3f1848_44 e, unused_iff check_098a6b3f1848_44 e⟩
example : tests check_098a6b3f1848_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
