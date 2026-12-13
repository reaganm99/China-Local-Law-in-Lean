import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十四条（节选）　根据需要，也可以召开联组会议或者全体会议，对地方性法规案中的主要问题进行讨论。
可选行为记录
-/
def check_3cb1c0258161_34 : Rule :=
  ⟨"根据需要，也", "召开联组会议或者全体会议，对地方性法规案中的主要问题进行讨论", .ordinary⟩
theorem rule_3cb1c0258161_34 (e : Evidence) :
    (review check_3cb1c0258161_34 e = success check_3cb1c0258161_34.mode ↔
      e.scope check_3cb1c0258161_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3cb1c0258161_34 e = .yes ∧ e.actionRecord check_3cb1c0258161_34.action = .yes) ∧
    (review check_3cb1c0258161_34 e = .unused ↔
      e.scope check_3cb1c0258161_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3cb1c0258161_34 e, unused_iff check_3cb1c0258161_34 e⟩
example : tests check_3cb1c0258161_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第四十四条（节选）　地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，可以暂不付表决，交市人民代表大会法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
暂缓表决记录
-/
def check_3cb1c0258161_44 : Rule :=
  ⟨"地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，", "暂不付表决，交市人民代表大会法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究", .deferVote⟩
theorem rule_3cb1c0258161_44 (e : Evidence) :
    (review check_3cb1c0258161_44 e = success check_3cb1c0258161_44.mode ↔
      e.scope check_3cb1c0258161_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3cb1c0258161_44 e = .yes ∧ e.actionRecord check_3cb1c0258161_44.action = .yes) ∧
    (review check_3cb1c0258161_44 e = .unused ↔
      e.scope check_3cb1c0258161_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3cb1c0258161_44 e, unused_iff check_3cb1c0258161_44 e⟩
example : tests check_3cb1c0258161_44 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
