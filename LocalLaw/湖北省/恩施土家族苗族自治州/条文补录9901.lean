import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第四十五条（节选）　法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议。
暂缓表决记录
-/
def check_e974b325f56d_45 : Rule :=
  ⟨"法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，", "暂不付表决，交法制委员会和有关专门委员会进一步审议", .deferVote⟩
theorem rule_e974b325f56d_45 (e : Evidence) :
    (review check_e974b325f56d_45 e = success check_e974b325f56d_45.mode ↔
      e.scope check_e974b325f56d_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e974b325f56d_45 e = .yes ∧ e.actionRecord check_e974b325f56d_45.action = .yes) ∧
    (review check_e974b325f56d_45 e = .unused ↔
      e.scope check_e974b325f56d_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e974b325f56d_45 e, unused_iff check_e974b325f56d_45 e⟩
example : tests check_e974b325f56d_45 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
