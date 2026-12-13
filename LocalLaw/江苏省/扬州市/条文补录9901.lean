import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第二十四条（节选）　人民法院裁定强制清算或者裁定宣告破产的，有关清算组、破产管理人可以持人民法院终结强制清算程序的裁定或者终结破产程序的裁定，直接向登记机关申请办理注销登记。
可选行为记录
-/
def check_e58a39aaac9d_24 : Rule :=
  ⟨"人民法院裁定强制清算或者裁定宣告破产的，有关清算组、破产管理人", "持人民法院终结强制清算程序的裁定或者终结破产程序的裁定，直接向登记机关申请办理注销登记", .ordinary⟩
theorem rule_e58a39aaac9d_24 (e : Evidence) :
    (review check_e58a39aaac9d_24 e = success check_e58a39aaac9d_24.mode ↔
      e.scope check_e58a39aaac9d_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e58a39aaac9d_24 e = .yes ∧ e.actionRecord check_e58a39aaac9d_24.action = .yes) ∧
    (review check_e58a39aaac9d_24 e = .unused ↔
      e.scope check_e58a39aaac9d_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e58a39aaac9d_24 e, unused_iff check_e58a39aaac9d_24 e⟩
example : tests check_e58a39aaac9d_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十七条（节选）　专业性较强的地方性法规，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等起草。
可选行为记录
-/
def check_3416fc61315e_17 : Rule :=
  ⟨"专业性较强的地方性法规，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等起草", .ordinary⟩
theorem rule_3416fc61315e_17 (e : Evidence) :
    (review check_3416fc61315e_17 e = success check_3416fc61315e_17.mode ↔
      e.scope check_3416fc61315e_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3416fc61315e_17 e = .yes ∧ e.actionRecord check_3416fc61315e_17.action = .yes) ∧
    (review check_3416fc61315e_17 e = .unused ↔
      e.scope check_3416fc61315e_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3416fc61315e_17 e, unused_iff check_3416fc61315e_17 e⟩
example : tests check_3416fc61315e_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第五十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会、常务委员会有关工作机构进一步审议或者审查。
暂缓表决记录
-/
def check_3416fc61315e_53 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会和有关专门委员会、常务委员会有关工作机构进一步审议或者审查", .deferVote⟩
theorem rule_3416fc61315e_53 (e : Evidence) :
    (review check_3416fc61315e_53 e = success check_3416fc61315e_53.mode ↔
      e.scope check_3416fc61315e_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3416fc61315e_53 e = .yes ∧ e.actionRecord check_3416fc61315e_53.action = .yes) ∧
    (review check_3416fc61315e_53 e = .unused ↔
      e.scope check_3416fc61315e_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3416fc61315e_53 e, unused_iff check_3416fc61315e_53 e⟩
example : tests check_3416fc61315e_53 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
