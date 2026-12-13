import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第九条（节选）　常务委员会在市人民代表大会会议举行前，可以组织代表讨论有关法规草案，征求代表的意见，并通报会议拟讨论的其他主要事项的有关情况。
可选行为记录
-/
def check_7867c84ff0fc_9 : Rule :=
  ⟨"常务委员会在市人民代表大会会议举行前，", "组织代表讨论有关法规草案，征求代表的意见，并通报会议拟讨论的其他主要事项的有关情况", .ordinary⟩
theorem rule_7867c84ff0fc_9 (e : Evidence) :
    (review check_7867c84ff0fc_9 e = success check_7867c84ff0fc_9.mode ↔
      e.scope check_7867c84ff0fc_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7867c84ff0fc_9 e = .yes ∧ e.actionRecord check_7867c84ff0fc_9.action = .yes) ∧
    (review check_7867c84ff0fc_9 e = .unused ↔
      e.scope check_7867c84ff0fc_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7867c84ff0fc_9 e, unused_iff check_7867c84ff0fc_9 e⟩
example : tests check_7867c84ff0fc_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第十一条（节选）　常务委员会主任会议，根据各代表团提出的意见，可以对主席团和秘书长名单草案、需要临时设立的委员会的组成人员名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请市人民代表大会预备会议审议。
可选行为记录
-/
def check_7867c84ff0fc_11 : Rule :=
  ⟨"常务委员会主任会议，根据各代表团提出的意见，", "对主席团和秘书长名单草案、需要临时设立的委员会的组成人员名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请市人民代表大会预备会议审议", .ordinary⟩
theorem rule_7867c84ff0fc_11 (e : Evidence) :
    (review check_7867c84ff0fc_11 e = success check_7867c84ff0fc_11.mode ↔
      e.scope check_7867c84ff0fc_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7867c84ff0fc_11 e = .yes ∧ e.actionRecord check_7867c84ff0fc_11.action = .yes) ∧
    (review check_7867c84ff0fc_11 e = .unused ↔
      e.scope check_7867c84ff0fc_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7867c84ff0fc_11 e, unused_iff check_7867c84ff0fc_11 e⟩
example : tests check_7867c84ff0fc_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第五十二条（节选）　市人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_7867c84ff0fc_52 : Rule :=
  ⟨"市人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_7867c84ff0fc_52 (e : Evidence) :
    (review check_7867c84ff0fc_52 e = success check_7867c84ff0fc_52.mode ↔
      e.scope check_7867c84ff0fc_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7867c84ff0fc_52 e = .yes ∧ e.actionRecord check_7867c84ff0fc_52.action = .yes) ∧
    (review check_7867c84ff0fc_52 e = .unused ↔
      e.scope check_7867c84ff0fc_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7867c84ff0fc_52 e, unused_iff check_7867c84ff0fc_52 e⟩
example : tests check_7867c84ff0fc_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十八条（节选）　市场信用信息提供主体，在生产经营、社会服务或者行业自律管理活动中，可以依法、依约采集经营者、服务对象或者会员等相关信用主体的市场信用信息。
可选行为记录
-/
def check_7d8aeb5944ad_18 : Rule :=
  ⟨"市场信用信息提供主体，在生产经营、社会服务或者行业自律管理活动中，", "依法、依约采集经营者、服务对象或者会员等相关信用主体的市场信用信息", .ordinary⟩
theorem rule_7d8aeb5944ad_18 (e : Evidence) :
    (review check_7d8aeb5944ad_18 e = success check_7d8aeb5944ad_18.mode ↔
      e.scope check_7d8aeb5944ad_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7d8aeb5944ad_18 e = .yes ∧ e.actionRecord check_7d8aeb5944ad_18.action = .yes) ∧
    (review check_7d8aeb5944ad_18 e = .unused ↔
      e.scope check_7d8aeb5944ad_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7d8aeb5944ad_18 e, unused_iff check_7d8aeb5944ad_18 e⟩
example : tests check_7d8aeb5944ad_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
