import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第五十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经联组会议或者全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会、常务委员会工作机构进一步审议或者审查。
暂缓表决记录
-/
def check_f3d48d5c2350_55 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经联组会议或者全体会议同意，", "暂不付表决，交法制委员会和有关专门委员会、常务委员会工作机构进一步审议或者审查", .deferVote⟩
theorem rule_f3d48d5c2350_55 (e : Evidence) :
    (review check_f3d48d5c2350_55 e = success check_f3d48d5c2350_55.mode ↔
      e.scope check_f3d48d5c2350_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f3d48d5c2350_55 e = .yes ∧ e.actionRecord check_f3d48d5c2350_55.action = .yes) ∧
    (review check_f3d48d5c2350_55 e = .unused ↔
      e.scope check_f3d48d5c2350_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f3d48d5c2350_55 e, unused_iff check_f3d48d5c2350_55 e⟩
example : tests check_f3d48d5c2350_55 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
