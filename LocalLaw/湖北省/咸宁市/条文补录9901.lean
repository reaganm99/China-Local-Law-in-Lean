import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第四十三条（节选）　法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议。
暂缓表决记录
-/
def check_e2c60e2ae236_43 : Rule :=
  ⟨"法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，", "暂不付表决，交法制委员会和有关专门委员会进一步审议", .deferVote⟩
theorem rule_e2c60e2ae236_43 (e : Evidence) :
    (review check_e2c60e2ae236_43 e = success check_e2c60e2ae236_43.mode ↔
      e.scope check_e2c60e2ae236_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e2c60e2ae236_43 e = .yes ∧ e.actionRecord check_e2c60e2ae236_43.action = .yes) ∧
    (review check_e2c60e2ae236_43 e = .unused ↔
      e.scope check_e2c60e2ae236_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e2c60e2ae236_43 e, unused_iff check_e2c60e2ae236_43 e⟩
example : tests check_e2c60e2ae236_43 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第七条（节选）　实施主体可以委托业主代表、业主委员会、物业服务企业、电梯安装单位等，办理加装电梯相关事务，并与受委托方签订委托协议，明确双方权利义务。
可选委托记录
-/
def check_d9457914818a_7 : Rule :=
  ⟨"实施主体", "委托业主代表、业主委员会、物业服务企业、电梯安装单位等，办理加装电梯相关事务，并与受委托方签订委托协议，明确双方权利义务", .delegate⟩
theorem rule_d9457914818a_7 (e : Evidence) :
    (review check_d9457914818a_7 e = success check_d9457914818a_7.mode ↔
      e.scope check_d9457914818a_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d9457914818a_7 e = .yes ∧ e.actionRecord check_d9457914818a_7.action = .yes) ∧
    (review check_d9457914818a_7 e = .unused ↔
      e.scope check_d9457914818a_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d9457914818a_7 e, unused_iff check_d9457914818a_7 e⟩
example : tests check_d9457914818a_7 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第十条（节选）　既有住宅加装电梯所需资金，可以通过实施主体协商分摊、使用符合条件的财政补贴、使用符合规定的住房公积金以及社会投资、社会捐赠等途径筹集。
可选行为记录
-/
def check_d9457914818a_10 : Rule :=
  ⟨"既有住宅加装电梯所需资金，", "通过实施主体协商分摊、使用符合条件的财政补贴、使用符合规定的住房公积金以及社会投资、社会捐赠等途径筹集", .ordinary⟩
theorem rule_d9457914818a_10 (e : Evidence) :
    (review check_d9457914818a_10 e = success check_d9457914818a_10.mode ↔
      e.scope check_d9457914818a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d9457914818a_10 e = .yes ∧ e.actionRecord check_d9457914818a_10.action = .yes) ∧
    (review check_d9457914818a_10 e = .unused ↔
      e.scope check_d9457914818a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d9457914818a_10 e, unused_iff check_d9457914818a_10 e⟩
example : tests check_d9457914818a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
