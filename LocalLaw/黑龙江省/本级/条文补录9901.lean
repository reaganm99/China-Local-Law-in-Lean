import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第二十五条（节选）　省人大常委会根据需要，可以对其任命的国家机关工作人员采取适当形式进行了解。
可选行为记录
-/
def check_95416d903dba_25 : Rule :=
  ⟨"省人大常委会根据需要，", "对其任命的国家机关工作人员采取适当形式进行了解", .ordinary⟩
theorem rule_95416d903dba_25 (e : Evidence) :
    (review check_95416d903dba_25 e = success check_95416d903dba_25.mode ↔
      e.scope check_95416d903dba_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_95416d903dba_25 e = .yes ∧ e.actionRecord check_95416d903dba_25.action = .yes) ∧
    (review check_95416d903dba_25 e = .unused ↔
      e.scope check_95416d903dba_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_95416d903dba_25 e, unused_iff check_95416d903dba_25 e⟩
example : tests check_95416d903dba_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第十四条（节选）　地区人大工委可以根据本条例制定具体实施办法。
可选行为记录
-/
def check_4327833460a0_14 : Rule :=
  ⟨"地区人大工委", "根据本条例制定具体实施办法", .ordinary⟩
theorem rule_4327833460a0_14 (e : Evidence) :
    (review check_4327833460a0_14 e = success check_4327833460a0_14.mode ↔
      e.scope check_4327833460a0_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4327833460a0_14 e = .yes ∧ e.actionRecord check_4327833460a0_14.action = .yes) ∧
    (review check_4327833460a0_14 e = .unused ↔
      e.scope check_4327833460a0_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4327833460a0_14 e, unused_iff check_4327833460a0_14 e⟩
example : tests check_4327833460a0_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十九条（节选）　提议案的机关的负责人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_7e6495edd671_29 : Rule :=
  ⟨"提议案的机关的负责人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_7e6495edd671_29 (e : Evidence) :
    (review check_7e6495edd671_29 e = success check_7e6495edd671_29.mode ↔
      e.scope check_7e6495edd671_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7e6495edd671_29 e = .yes ∧ e.actionRecord check_7e6495edd671_29.action = .yes) ∧
    (review check_7e6495edd671_29 e = .unused ↔
      e.scope check_7e6495edd671_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7e6495edd671_29 e, unused_iff check_7e6495edd671_29 e⟩
example : tests check_7e6495edd671_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第三十一条（节选）　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，可以暂不付表决，交有关专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_7e6495edd671_31 : Rule :=
  ⟨"拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，", "暂不付表决，交有关专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_7e6495edd671_31 (e : Evidence) :
    (review check_7e6495edd671_31 e = success check_7e6495edd671_31.mode ↔
      e.scope check_7e6495edd671_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7e6495edd671_31 e = .yes ∧ e.actionRecord check_7e6495edd671_31.action = .yes) ∧
    (review check_7e6495edd671_31 e = .unused ↔
      e.scope check_7e6495edd671_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7e6495edd671_31 e, unused_iff check_7e6495edd671_31 e⟩
example : tests check_7e6495edd671_31 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第三十二条（节选）　常务委员会认为必要的时候，可以组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议。
可选行为记录
-/
def check_7e6495edd671_32 : Rule :=
  ⟨"常务委员会认为必要的时候，", "组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议", .ordinary⟩
theorem rule_7e6495edd671_32 (e : Evidence) :
    (review check_7e6495edd671_32 e = success check_7e6495edd671_32.mode ↔
      e.scope check_7e6495edd671_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7e6495edd671_32 e = .yes ∧ e.actionRecord check_7e6495edd671_32.action = .yes) ∧
    (review check_7e6495edd671_32 e = .unused ↔
      e.scope check_7e6495edd671_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7e6495edd671_32 e, unused_iff check_7e6495edd671_32 e⟩
example : tests check_7e6495edd671_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第三十三条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院也可以根据需要向常务委员会提请报告专项工作。
可选行为记录
-/
def check_7e6495edd671_33 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院也", "根据需要向常务委员会提请报告专项工作", .ordinary⟩
theorem rule_7e6495edd671_33 (e : Evidence) :
    (review check_7e6495edd671_33 e = success check_7e6495edd671_33.mode ↔
      e.scope check_7e6495edd671_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7e6495edd671_33 e = .yes ∧ e.actionRecord check_7e6495edd671_33.action = .yes) ∧
    (review check_7e6495edd671_33 e = .unused ↔
      e.scope check_7e6495edd671_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7e6495edd671_33 e, unused_iff check_7e6495edd671_33 e⟩
example : tests check_7e6495edd671_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十三条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_7e6495edd671_43 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_7e6495edd671_43 (e : Evidence) :
    (review check_7e6495edd671_43 e = success check_7e6495edd671_43.mode ↔
      e.scope check_7e6495edd671_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7e6495edd671_43 e = .yes ∧ e.actionRecord check_7e6495edd671_43.action = .yes) ∧
    (review check_7e6495edd671_43 e = .unused ↔
      e.scope check_7e6495edd671_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7e6495edd671_43 e, unused_iff check_7e6495edd671_43 e⟩
example : tests check_7e6495edd671_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五十三条（节选）　任免案、撤职案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_7e6495edd671_53 : Rule :=
  ⟨"任免案、撤职案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_7e6495edd671_53 (e : Evidence) :
    (review check_7e6495edd671_53 e = success check_7e6495edd671_53.mode ↔
      e.scope check_7e6495edd671_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7e6495edd671_53 e = .yes ∧ e.actionRecord check_7e6495edd671_53.action = .yes) ∧
    (review check_7e6495edd671_53 e = .unused ↔
      e.scope check_7e6495edd671_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7e6495edd671_53 e, unused_iff check_7e6495edd671_53 e⟩
example : tests check_7e6495edd671_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第十四条（节选）　省人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_812790524f39_14 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_812790524f39_14 (e : Evidence) :
    (review check_812790524f39_14 e = success check_812790524f39_14.mode ↔
      e.scope check_812790524f39_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_812790524f39_14 e = .yes ∧ e.actionRecord check_812790524f39_14.action = .yes) ∧
    (review check_812790524f39_14 e = .unused ↔
      e.scope check_812790524f39_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_812790524f39_14 e, unused_iff check_812790524f39_14 e⟩
example : tests check_812790524f39_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第四十一条（节选）　物业服务收费可以采取包干制或者酬金制等形式，具体收费形式在物业服务合同中约定。
可选行为记录
-/
def check_e2ed5c52b1e0_41 : Rule :=
  ⟨"物业服务收费", "采取包干制或者酬金制等形式，具体收费形式在物业服务合同中约定", .ordinary⟩
theorem rule_e2ed5c52b1e0_41 (e : Evidence) :
    (review check_e2ed5c52b1e0_41 e = success check_e2ed5c52b1e0_41.mode ↔
      e.scope check_e2ed5c52b1e0_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e2ed5c52b1e0_41 e = .yes ∧ e.actionRecord check_e2ed5c52b1e0_41.action = .yes) ∧
    (review check_e2ed5c52b1e0_41 e = .unused ↔
      e.scope check_e2ed5c52b1e0_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e2ed5c52b1e0_41 e, unused_iff check_e2ed5c52b1e0_41 e⟩
example : tests check_e2ed5c52b1e0_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第十三条（节选）　经同级人民政府人力资源社会保障部门批准，招聘急需紧缺人才可以适当简化程序。
可选行为记录
-/
def check_1c05df9149d2_13 : Rule :=
  ⟨"经同级人民政府人力资源社会保障部门批准，招聘急需紧缺人才", "适当简化程序", .ordinary⟩
theorem rule_1c05df9149d2_13 (e : Evidence) :
    (review check_1c05df9149d2_13 e = success check_1c05df9149d2_13.mode ↔
      e.scope check_1c05df9149d2_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1c05df9149d2_13 e = .yes ∧ e.actionRecord check_1c05df9149d2_13.action = .yes) ∧
    (review check_1c05df9149d2_13 e = .unused ↔
      e.scope check_1c05df9149d2_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1c05df9149d2_13 e, unused_iff check_1c05df9149d2_13 e⟩
example : tests check_1c05df9149d2_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第十一条（节选）　集体统一经营的资源性资产收益可以依据股份比例对集体经济组织及其成员进行量化分配。
可选行为记录
-/
def check_dfdb2f762c2a_11 : Rule :=
  ⟨"集体统一经营的资源性资产收益", "依据股份比例对集体经济组织及其成员进行量化分配", .ordinary⟩
theorem rule_dfdb2f762c2a_11 (e : Evidence) :
    (review check_dfdb2f762c2a_11 e = success check_dfdb2f762c2a_11.mode ↔
      e.scope check_dfdb2f762c2a_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dfdb2f762c2a_11 e = .yes ∧ e.actionRecord check_dfdb2f762c2a_11.action = .yes) ∧
    (review check_dfdb2f762c2a_11 e = .unused ↔
      e.scope check_dfdb2f762c2a_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dfdb2f762c2a_11 e, unused_iff check_dfdb2f762c2a_11 e⟩
example : tests check_dfdb2f762c2a_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第八条（节选）　两个以上农民专业合作社可以根据自愿、平等的原则组成联合社，并享受农民专业合作社的相关优惠政策。
可选行为记录
-/
def check_6d6745983cbc_8 : Rule :=
  ⟨"两个以上农民专业合作社", "根据自愿、平等的原则组成联合社，并享受农民专业合作社的相关优惠政策", .ordinary⟩
theorem rule_6d6745983cbc_8 (e : Evidence) :
    (review check_6d6745983cbc_8 e = success check_6d6745983cbc_8.mode ↔
      e.scope check_6d6745983cbc_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6d6745983cbc_8 e = .yes ∧ e.actionRecord check_6d6745983cbc_8.action = .yes) ∧
    (review check_6d6745983cbc_8 e = .unused ↔
      e.scope check_6d6745983cbc_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6d6745983cbc_8 e, unused_iff check_6d6745983cbc_8 e⟩
example : tests check_6d6745983cbc_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第十一条（节选）　章程未作规定的，经理事会审核或者成员大会讨论同意，可以转让给本社其他成员。
可选行为记录
-/
def check_6d6745983cbc_11 : Rule :=
  ⟨"章程未作规定的，经理事会审核或者成员大会讨论同意，", "转让给本社其他成员", .ordinary⟩
theorem rule_6d6745983cbc_11 (e : Evidence) :
    (review check_6d6745983cbc_11 e = success check_6d6745983cbc_11.mode ↔
      e.scope check_6d6745983cbc_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6d6745983cbc_11 e = .yes ∧ e.actionRecord check_6d6745983cbc_11.action = .yes) ∧
    (review check_6d6745983cbc_11 e = .unused ↔
      e.scope check_6d6745983cbc_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6d6745983cbc_11 e, unused_iff check_6d6745983cbc_11 e⟩
example : tests check_6d6745983cbc_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第八条（节选）　本省行政区域内有劳动能力、有就业要求、符合法定条件的劳动者，不分民族、种族、性别、宗教信仰，都可以通过职业中介机构或者直接联系用人单位实现就业。
可选行为记录
-/
def check_84da2867285b_8 : Rule :=
  ⟨"本省行政区域内有劳动能力、有就业要求、符合法定条件的劳动者，不分民族、种族、性别、宗教信仰，都", "通过职业中介机构或者直接联系用人单位实现就业", .ordinary⟩
theorem rule_84da2867285b_8 (e : Evidence) :
    (review check_84da2867285b_8 e = success check_84da2867285b_8.mode ↔
      e.scope check_84da2867285b_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_84da2867285b_8 e = .yes ∧ e.actionRecord check_84da2867285b_8.action = .yes) ∧
    (review check_84da2867285b_8 e = .unused ↔
      e.scope check_84da2867285b_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_84da2867285b_8 e, unused_iff check_84da2867285b_8 e⟩
example : tests check_84da2867285b_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二十三条（节选）　散居的少数民族应选当地人民代表大会的代表，每一代表所代表的人口数可以少于当地人民代表大会每一代表所代表的人口数。
可选行为记录
-/
def check_187968d4aeae_23 : Rule :=
  ⟨"散居的少数民族应选当地人民代表大会的代表，每一代表所代表的人口数", "少于当地人民代表大会每一代表所代表的人口数", .ordinary⟩
theorem rule_187968d4aeae_23 (e : Evidence) :
    (review check_187968d4aeae_23 e = success check_187968d4aeae_23.mode ↔
      e.scope check_187968d4aeae_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_187968d4aeae_23 e = .yes ∧ e.actionRecord check_187968d4aeae_23.action = .yes) ∧
    (review check_187968d4aeae_23 e = .unused ↔
      e.scope check_187968d4aeae_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_187968d4aeae_23 e, unused_iff check_187968d4aeae_23 e⟩
example : tests check_187968d4aeae_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二十七条（节选）　县级以上各级人民代表大会常务委员会根据需要，可以对有关规范性文件组织开展集中清理或者向有关制定机关提出集中清理建议，督促有关方面及时修改或者废止不符合、不衔接、不适应法律规定、中央精神、时代要求的规定。
可选行为记录
-/
def check_f488c3c61add_27 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会根据需要，", "对有关规范性文件组织开展集中清理或者向有关制定机关提出集中清理建议，督促有关方面及时修改或者废止不符合、不衔接、不适应法律规定、中央精神、时代要求的规定", .ordinary⟩
theorem rule_f488c3c61add_27 (e : Evidence) :
    (review check_f488c3c61add_27 e = success check_f488c3c61add_27.mode ↔
      e.scope check_f488c3c61add_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f488c3c61add_27 e = .yes ∧ e.actionRecord check_f488c3c61add_27.action = .yes) ∧
    (review check_f488c3c61add_27 e = .unused ↔
      e.scope check_f488c3c61add_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f488c3c61add_27 e, unused_iff check_f488c3c61add_27 e⟩
example : tests check_f488c3c61add_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十条（节选）　人大常委会主任会议、人民政府、监察委员会、人民法院、人民检察院、人民代表大会专门委员会，省、设区的市人大常委会组成人员五人以上联名，县级人大常委会组成人员三人以上联名，可以依法向人大常委会提出有关重大事项的议案或者报告。
可选行为记录
-/
def check_bfd7338bf585_10 : Rule :=
  ⟨"人大常委会主任会议、人民政府、监察委员会、人民法院、人民检察院、人民代表大会专门委员会，省、设区的市人大常委会组成人员五人以上联名，县级人大常委会组成人员三人以上联名，", "依法向人大常委会提出有关重大事项的议案或者报告", .ordinary⟩
theorem rule_bfd7338bf585_10 (e : Evidence) :
    (review check_bfd7338bf585_10 e = success check_bfd7338bf585_10.mode ↔
      e.scope check_bfd7338bf585_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bfd7338bf585_10 e = .yes ∧ e.actionRecord check_bfd7338bf585_10.action = .yes) ∧
    (review check_bfd7338bf585_10 e = .unused ↔
      e.scope check_bfd7338bf585_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bfd7338bf585_10 e, unused_iff check_bfd7338bf585_10 e⟩
example : tests check_bfd7338bf585_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第五十条（节选）　省人民政府授权的机构可以约谈被督察的人民政府有关负责人，对发现的违法问题依法移送有关机关处理。
可选行为记录
-/
def check_c35184502caf_50 : Rule :=
  ⟨"省人民政府授权的机构", "约谈被督察的人民政府有关负责人，对发现的违法问题依法移送有关机关处理", .ordinary⟩
theorem rule_c35184502caf_50 (e : Evidence) :
    (review check_c35184502caf_50 e = success check_c35184502caf_50.mode ↔
      e.scope check_c35184502caf_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c35184502caf_50 e = .yes ∧ e.actionRecord check_c35184502caf_50.action = .yes) ∧
    (review check_c35184502caf_50 e = .unused ↔
      e.scope check_c35184502caf_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c35184502caf_50 e, unused_iff check_c35184502caf_50 e⟩
example : tests check_c35184502caf_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十九条（节选）　根据安排，设区的市级以上的地方各级人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。
可选行为记录
-/
def check_84ad85b43a94_29 : Rule :=
  ⟨"根据安排，设区的市级以上的地方各级人民代表大会代表也", "在本行政区域内跨原选举单位开展专题调研", .ordinary⟩
theorem rule_84ad85b43a94_29 (e : Evidence) :
    (review check_84ad85b43a94_29 e = success check_84ad85b43a94_29.mode ↔
      e.scope check_84ad85b43a94_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_84ad85b43a94_29 e = .yes ∧ e.actionRecord check_84ad85b43a94_29.action = .yes) ∧
    (review check_84ad85b43a94_29 e = .unused ↔
      e.scope check_84ad85b43a94_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_84ad85b43a94_29 e, unused_iff check_84ad85b43a94_29 e⟩
example : tests check_84ad85b43a94_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第四十三条（节选）　供热单位未向用户公示《供热许可证》的，用户可以拒绝交纳热费，并向供热主管部门举报。
可选行为记录
-/
def check_4e963ceef32e_43 : Rule :=
  ⟨"供热单位未向用户公示《供热许可证》的，用户", "拒绝交纳热费，并向供热主管部门举报", .ordinary⟩
theorem rule_4e963ceef32e_43 (e : Evidence) :
    (review check_4e963ceef32e_43 e = success check_4e963ceef32e_43.mode ↔
      e.scope check_4e963ceef32e_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4e963ceef32e_43 e = .yes ∧ e.actionRecord check_4e963ceef32e_43.action = .yes) ∧
    (review check_4e963ceef32e_43 e = .unused ↔
      e.scope check_4e963ceef32e_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4e963ceef32e_43 e, unused_iff check_4e963ceef32e_43 e⟩
example : tests check_4e963ceef32e_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十四条（节选）　公有房产使用权经产权单位同意可以转让、转租。
可选行为记录
-/
def check_3cb78e362f64_14 : Rule :=
  ⟨"公有房产使用权经产权单位同意", "转让、转租", .ordinary⟩
theorem rule_3cb78e362f64_14 (e : Evidence) :
    (review check_3cb78e362f64_14 e = success check_3cb78e362f64_14.mode ↔
      e.scope check_3cb78e362f64_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3cb78e362f64_14 e = .yes ∧ e.actionRecord check_3cb78e362f64_14.action = .yes) ∧
    (review check_3cb78e362f64_14 e = .unused ↔
      e.scope check_3cb78e362f64_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3cb78e362f64_14 e, unused_iff check_3cb78e362f64_14 e⟩
example : tests check_3cb78e362f64_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十六条（节选）　公有房屋经产权单位同意可以改变用途。
可选行为记录
-/
def check_3cb78e362f64_16 : Rule :=
  ⟨"公有房屋经产权单位同意", "改变用途", .ordinary⟩
theorem rule_3cb78e362f64_16 (e : Evidence) :
    (review check_3cb78e362f64_16 e = success check_3cb78e362f64_16.mode ↔
      e.scope check_3cb78e362f64_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3cb78e362f64_16 e = .yes ∧ e.actionRecord check_3cb78e362f64_16.action = .yes) ∧
    (review check_3cb78e362f64_16 e = .unused ↔
      e.scope check_3cb78e362f64_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3cb78e362f64_16 e, unused_iff check_3cb78e362f64_16 e⟩
example : tests check_3cb78e362f64_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四十六条（节选）　执法检查可以采取座谈会、实地检查、第三方评估、问卷调查或者抽查等形式，深入了解情况，广泛听取意见。
可选行为记录
-/
def check_4c1bc09cc0a7_46 : Rule :=
  ⟨"执法检查", "采取座谈会、实地检查、第三方评估、问卷调查或者抽查等形式，深入了解情况，广泛听取意见", .ordinary⟩
theorem rule_4c1bc09cc0a7_46 (e : Evidence) :
    (review check_4c1bc09cc0a7_46 e = success check_4c1bc09cc0a7_46.mode ↔
      e.scope check_4c1bc09cc0a7_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4c1bc09cc0a7_46 e = .yes ∧ e.actionRecord check_4c1bc09cc0a7_46.action = .yes) ∧
    (review check_4c1bc09cc0a7_46 e = .unused ↔
      e.scope check_4c1bc09cc0a7_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4c1bc09cc0a7_46 e, unused_iff check_4c1bc09cc0a7_46 e⟩
example : tests check_4c1bc09cc0a7_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十二条（节选）　专题询问可以结合审议专项工作报告、执法检查报告或者其他报告进行。
可选行为记录
-/
def check_4c1bc09cc0a7_52 : Rule :=
  ⟨"专题询问", "结合审议专项工作报告、执法检查报告或者其他报告进行", .ordinary⟩
theorem rule_4c1bc09cc0a7_52 (e : Evidence) :
    (review check_4c1bc09cc0a7_52 e = success check_4c1bc09cc0a7_52.mode ↔
      e.scope check_4c1bc09cc0a7_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4c1bc09cc0a7_52 e = .yes ∧ e.actionRecord check_4c1bc09cc0a7_52.action = .yes) ∧
    (review check_4c1bc09cc0a7_52 e = .unused ↔
      e.scope check_4c1bc09cc0a7_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4c1bc09cc0a7_52 e, unused_iff check_4c1bc09cc0a7_52 e⟩
example : tests check_4c1bc09cc0a7_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第二十条（节选）　市、县级文明单位在建设工作中满三年，社会示范作用特别突出，可以直接申报上一级文明单位。
可选行为记录
-/
def check_199f3cada03f_20 : Rule :=
  ⟨"市、县级文明单位在建设工作中满三年，社会示范作用特别突出，", "直接申报上一级文明单位", .ordinary⟩
theorem rule_199f3cada03f_20 (e : Evidence) :
    (review check_199f3cada03f_20 e = success check_199f3cada03f_20.mode ↔
      e.scope check_199f3cada03f_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_199f3cada03f_20 e = .yes ∧ e.actionRecord check_199f3cada03f_20.action = .yes) ∧
    (review check_199f3cada03f_20 e = .unused ↔
      e.scope check_199f3cada03f_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_199f3cada03f_20 e, unused_iff check_199f3cada03f_20 e⟩
example : tests check_199f3cada03f_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第三十三条（节选）　残疾人持残疾人证可以在政府举办的图书馆免费办理借书、阅览等有关证件。
可选行为记录
-/
def check_0c10d98d54c1_33 : Rule :=
  ⟨"残疾人持残疾人证", "在政府举办的图书馆免费办理借书、阅览等有关证件", .ordinary⟩
theorem rule_0c10d98d54c1_33 (e : Evidence) :
    (review check_0c10d98d54c1_33 e = success check_0c10d98d54c1_33.mode ↔
      e.scope check_0c10d98d54c1_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0c10d98d54c1_33 e = .yes ∧ e.actionRecord check_0c10d98d54c1_33.action = .yes) ∧
    (review check_0c10d98d54c1_33 e = .unused ↔
      e.scope check_0c10d98d54c1_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0c10d98d54c1_33 e, unused_iff check_0c10d98d54c1_33 e⟩
example : tests check_0c10d98d54c1_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第十八条（节选）　实施高等教育和中等职业技术教育的民办学校，可以按照办学宗旨和培养目标，自行设置专业、开设课程，资助选用教材，并报审批机关备案。
可选行为记录
-/
def check_22f965fc617c_18 : Rule :=
  ⟨"实施高等教育和中等职业技术教育的民办学校，", "按照办学宗旨和培养目标，自行设置专业、开设课程，资助选用教材，并报审批机关备案", .ordinary⟩
theorem rule_22f965fc617c_18 (e : Evidence) :
    (review check_22f965fc617c_18 e = success check_22f965fc617c_18.mode ↔
      e.scope check_22f965fc617c_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_22f965fc617c_18 e = .yes ∧ e.actionRecord check_22f965fc617c_18.action = .yes) ∧
    (review check_22f965fc617c_18 e = .unused ↔
      e.scope check_22f965fc617c_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_22f965fc617c_18 e, unused_iff check_22f965fc617c_18 e⟩
example : tests check_22f965fc617c_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第九条（节选）　民族自治地方的自治机关根据法律规定和国家统一规划，对可以由本地方开发的矿产资源，优先合理开发利用。
可选行为记录
-/
def check_0ec45ceee83f_9 : Rule :=
  ⟨"民族自治地方的自治机关根据法律规定和国家统一规划，对", "由本地方开发的矿产资源，优先合理开发利用", .ordinary⟩
theorem rule_0ec45ceee83f_9 (e : Evidence) :
    (review check_0ec45ceee83f_9 e = success check_0ec45ceee83f_9.mode ↔
      e.scope check_0ec45ceee83f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0ec45ceee83f_9 e = .yes ∧ e.actionRecord check_0ec45ceee83f_9.action = .yes) ∧
    (review check_0ec45ceee83f_9 e = .unused ↔
      e.scope check_0ec45ceee83f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0ec45ceee83f_9 e, unused_iff check_0ec45ceee83f_9 e⟩
example : tests check_0ec45ceee83f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
