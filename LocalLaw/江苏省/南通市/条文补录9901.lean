import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第四十七条（节选）　拟提请审议通过的地方性法规案经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会或者常务委员会工作机构进一步审议或者审查。
暂缓表决记录
-/
def check_87603b381bc0_47 : Rule :=
  ⟨"拟提请审议通过的地方性法规案经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会和有关专门委员会或者常务委员会工作机构进一步审议或者审查", .deferVote⟩
theorem rule_87603b381bc0_47 (e : Evidence) :
    (review check_87603b381bc0_47 e = success check_87603b381bc0_47.mode ↔
      e.scope check_87603b381bc0_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_87603b381bc0_47 e = .yes ∧ e.actionRecord check_87603b381bc0_47.action = .yes) ∧
    (review check_87603b381bc0_47 e = .unused ↔
      e.scope check_87603b381bc0_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_87603b381bc0_47 e, unused_iff check_87603b381bc0_47 e⟩
example : tests check_87603b381bc0_47 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第十三条（节选）　轨道交通建设用地使用权可以依法在土地的地表、地上或者地下分别设立、分别登记。
可选行为记录
-/
def check_512384e65fdf_13 : Rule :=
  ⟨"轨道交通建设用地使用权", "依法在土地的地表、地上或者地下分别设立、分别登记", .ordinary⟩
theorem rule_512384e65fdf_13 (e : Evidence) :
    (review check_512384e65fdf_13 e = success check_512384e65fdf_13.mode ↔
      e.scope check_512384e65fdf_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_512384e65fdf_13 e = .yes ∧ e.actionRecord check_512384e65fdf_13.action = .yes) ∧
    (review check_512384e65fdf_13 e = .unused ↔
      e.scope check_512384e65fdf_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_512384e65fdf_13 e, unused_iff check_512384e65fdf_13 e⟩
example : tests check_512384e65fdf_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
