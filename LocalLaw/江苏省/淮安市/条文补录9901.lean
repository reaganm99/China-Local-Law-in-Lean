import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第十九条（节选）　推动投标领域数字证书兼容互认，市场主体在本市自由选择服务机构办理数字证书后，即可以在全市相关行业参与投标。
可选行为记录
-/
def check_86e46b5115c1_19 : Rule :=
  ⟨"推动投标领域数字证书兼容互认，市场主体在本市自由选择服务机构办理数字证书后，即", "在全市相关行业参与投标", .ordinary⟩
theorem rule_86e46b5115c1_19 (e : Evidence) :
    (review check_86e46b5115c1_19 e = success check_86e46b5115c1_19.mode ↔
      e.scope check_86e46b5115c1_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_86e46b5115c1_19 e = .yes ∧ e.actionRecord check_86e46b5115c1_19.action = .yes) ∧
    (review check_86e46b5115c1_19 e = .unused ↔
      e.scope check_86e46b5115c1_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_86e46b5115c1_19 e, unused_iff check_86e46b5115c1_19 e⟩
example : tests check_86e46b5115c1_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第四十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会、常务委员会有关工作机构进一步审议或者审查。
暂缓表决记录
-/
def check_979ba8366144_42 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会和有关专门委员会、常务委员会有关工作机构进一步审议或者审查", .deferVote⟩
theorem rule_979ba8366144_42 (e : Evidence) :
    (review check_979ba8366144_42 e = success check_979ba8366144_42.mode ↔
      e.scope check_979ba8366144_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_979ba8366144_42 e = .yes ∧ e.actionRecord check_979ba8366144_42.action = .yes) ∧
    (review check_979ba8366144_42 e = .unused ↔
      e.scope check_979ba8366144_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_979ba8366144_42 e, unused_iff check_979ba8366144_42 e⟩
example : tests check_979ba8366144_42 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
