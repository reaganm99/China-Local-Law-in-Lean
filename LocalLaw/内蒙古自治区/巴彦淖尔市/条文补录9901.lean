import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第三十一条（节选）　根据需要，也可以召开联组会议或者全体会议，对地方性法规草案中的主要问题进行讨论。
可选行为记录
-/
def check_d40e41838301_31 : Rule :=
  ⟨"根据需要，也", "召开联组会议或者全体会议，对地方性法规草案中的主要问题进行讨论", .ordinary⟩
theorem rule_d40e41838301_31 (e : Evidence) :
    (review check_d40e41838301_31 e = success check_d40e41838301_31.mode ↔
      e.scope check_d40e41838301_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d40e41838301_31 e = .yes ∧ e.actionRecord check_d40e41838301_31.action = .yes) ∧
    (review check_d40e41838301_31 e = .unused ↔
      e.scope check_d40e41838301_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d40e41838301_31 e, unused_iff check_d40e41838301_31 e⟩
example : tests check_d40e41838301_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第四十二条（节选）　地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，可以暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
暂缓表决记录
-/
def check_d40e41838301_42 : Rule :=
  ⟨"地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，", "暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究", .deferVote⟩
theorem rule_d40e41838301_42 (e : Evidence) :
    (review check_d40e41838301_42 e = success check_d40e41838301_42.mode ↔
      e.scope check_d40e41838301_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d40e41838301_42 e = .yes ∧ e.actionRecord check_d40e41838301_42.action = .yes) ∧
    (review check_d40e41838301_42 e = .unused ↔
      e.scope check_d40e41838301_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d40e41838301_42 e, unused_iff check_d40e41838301_42 e⟩
example : tests check_d40e41838301_42 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
