import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第十三条（节选）　自贸试验区片区管理机构根据发展需要，可以提出行使省级、市级经济社会管理权限的目录，依照法定程序报省人民政府、自贸试验区片区所在设区的市人民政府批准。
可选行为记录
-/
def check_614625c854e5_13 : Rule :=
  ⟨"自贸试验区片区管理机构根据发展需要，", "提出行使省级、市级经济社会管理权限的目录，依照法定程序报省人民政府、自贸试验区片区所在设区的市人民政府批准", .ordinary⟩
theorem rule_614625c854e5_13 (e : Evidence) :
    (review check_614625c854e5_13 e = success check_614625c854e5_13.mode ↔
      e.scope check_614625c854e5_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_614625c854e5_13 e = .yes ∧ e.actionRecord check_614625c854e5_13.action = .yes) ∧
    (review check_614625c854e5_13 e = .unused ↔
      e.scope check_614625c854e5_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_614625c854e5_13 e, unused_iff check_614625c854e5_13 e⟩
example : tests check_614625c854e5_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十五条（节选）　符合条件的境外投资者可以自由转移其合法投资收益。
可选行为记录
-/
def check_614625c854e5_65 : Rule :=
  ⟨"符合条件的境外投资者", "自由转移其合法投资收益", .ordinary⟩
theorem rule_614625c854e5_65 (e : Evidence) :
    (review check_614625c854e5_65 e = success check_614625c854e5_65.mode ↔
      e.scope check_614625c854e5_65.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_614625c854e5_65 e = .yes ∧ e.actionRecord check_614625c854e5_65.action = .yes) ∧
    (review check_614625c854e5_65 e = .unused ↔
      e.scope check_614625c854e5_65.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_614625c854e5_65 e, unused_iff check_614625c854e5_65 e⟩
example : tests check_614625c854e5_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第十二条（节选）　企业为实施专利、开发专利产品发生的研究费用，税前列支并加计扣除，研究开发仪器设备等固定资产可以加速折旧。
可选行为记录
-/
def check_f7f5119d8a14_12 : Rule :=
  ⟨"企业为实施专利、开发专利产品发生的研究费用，税前列支并加计扣除，研究开发仪器设备等固定资产", "加速折旧", .ordinary⟩
theorem rule_f7f5119d8a14_12 (e : Evidence) :
    (review check_f7f5119d8a14_12 e = success check_f7f5119d8a14_12.mode ↔
      e.scope check_f7f5119d8a14_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f7f5119d8a14_12 e = .yes ∧ e.actionRecord check_f7f5119d8a14_12.action = .yes) ∧
    (review check_f7f5119d8a14_12 e = .unused ↔
      e.scope check_f7f5119d8a14_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f7f5119d8a14_12 e, unused_iff check_f7f5119d8a14_12 e⟩
example : tests check_f7f5119d8a14_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第十一条（节选）　具有完全民事行为能力的公民可以依法申请从事个体经营，或者开办私营企业。
可选行为记录
-/
def check_2b3f3302ce0d_11 : Rule :=
  ⟨"具有完全民事行为能力的公民", "依法申请从事个体经营，或者开办私营企业", .ordinary⟩
theorem rule_2b3f3302ce0d_11 (e : Evidence) :
    (review check_2b3f3302ce0d_11 e = success check_2b3f3302ce0d_11.mode ↔
      e.scope check_2b3f3302ce0d_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2b3f3302ce0d_11 e = .yes ∧ e.actionRecord check_2b3f3302ce0d_11.action = .yes) ∧
    (review check_2b3f3302ce0d_11 e = .unused ↔
      e.scope check_2b3f3302ce0d_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2b3f3302ce0d_11 e, unused_iff check_2b3f3302ce0d_11 e⟩
example : tests check_2b3f3302ce0d_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第二十二条（节选）　个体工商户和私营企业可以在国家法律、法规和政策规定的范围内，自主选择从事生产经营的行业和项目，自主确定生产经营组织形式，自主确定生产经营规模和发展速度。
可选行为记录
-/
def check_2b3f3302ce0d_22 : Rule :=
  ⟨"个体工商户和私营企业", "在国家法律、法规和政策规定的范围内，自主选择从事生产经营的行业和项目，自主确定生产经营组织形式，自主确定生产经营规模和发展速度", .ordinary⟩
theorem rule_2b3f3302ce0d_22 (e : Evidence) :
    (review check_2b3f3302ce0d_22 e = success check_2b3f3302ce0d_22.mode ↔
      e.scope check_2b3f3302ce0d_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2b3f3302ce0d_22 e = .yes ∧ e.actionRecord check_2b3f3302ce0d_22.action = .yes) ∧
    (review check_2b3f3302ce0d_22 e = .unused ↔
      e.scope check_2b3f3302ce0d_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2b3f3302ce0d_22 e, unused_iff check_2b3f3302ce0d_22 e⟩
example : tests check_2b3f3302ce0d_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第二十二条（节选）　山地、丘陵、沟壑地区的散居农户，可以因地制宜，利用地形地貌，相对集中建设住宅，不占或者少占农用地。
可选行为记录
-/
def check_8cf4d2f42fa4_22 : Rule :=
  ⟨"山地、丘陵、沟壑地区的散居农户，", "因地制宜，利用地形地貌，相对集中建设住宅，不占或者少占农用地", .ordinary⟩
theorem rule_8cf4d2f42fa4_22 (e : Evidence) :
    (review check_8cf4d2f42fa4_22 e = success check_8cf4d2f42fa4_22.mode ↔
      e.scope check_8cf4d2f42fa4_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8cf4d2f42fa4_22 e = .yes ∧ e.actionRecord check_8cf4d2f42fa4_22.action = .yes) ∧
    (review check_8cf4d2f42fa4_22 e = .unused ↔
      e.scope check_8cf4d2f42fa4_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8cf4d2f42fa4_22 e, unused_iff check_8cf4d2f42fa4_22 e⟩
example : tests check_8cf4d2f42fa4_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十一条（节选）　对拟表决的事项，审议时有重大分歧意见或者有重大问题需要进一步调查研究的，根据专门委员会、常务委员会工作委员会的建议，由主任会议提出，经常务委员会会议同意，可以暂不付表决。
暂缓表决记录
-/
def check_52d9ef2a5f71_31 : Rule :=
  ⟨"对拟表决的事项，审议时有重大分歧意见或者有重大问题需要进一步调查研究的，根据专门委员会、常务委员会工作委员会的建议，由主任会议提出，经常务委员会会议同意，", "暂不付表决", .deferVote⟩
theorem rule_52d9ef2a5f71_31 (e : Evidence) :
    (review check_52d9ef2a5f71_31 e = success check_52d9ef2a5f71_31.mode ↔
      e.scope check_52d9ef2a5f71_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_52d9ef2a5f71_31 e = .yes ∧ e.actionRecord check_52d9ef2a5f71_31.action = .yes) ∧
    (review check_52d9ef2a5f71_31 e = .unused ↔
      e.scope check_52d9ef2a5f71_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_52d9ef2a5f71_31 e, unused_iff check_52d9ef2a5f71_31 e⟩
example : tests check_52d9ef2a5f71_31 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十四条（节选）　执法检查的报告，由执法检查组组长向会议报告，也可以委托副组长向会议报告。
可选委托记录
-/
def check_52d9ef2a5f71_34 : Rule :=
  ⟨"执法检查的报告，由执法检查组组长向会议报告，也", "委托副组长向会议报告", .delegate⟩
theorem rule_52d9ef2a5f71_34 (e : Evidence) :
    (review check_52d9ef2a5f71_34 e = success check_52d9ef2a5f71_34.mode ↔
      e.scope check_52d9ef2a5f71_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_52d9ef2a5f71_34 e = .yes ∧ e.actionRecord check_52d9ef2a5f71_34.action = .yes) ∧
    (review check_52d9ef2a5f71_34 e = .unused ↔
      e.scope check_52d9ef2a5f71_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_52d9ef2a5f71_34 e, unused_iff check_52d9ef2a5f71_34 e⟩
example : tests check_52d9ef2a5f71_34 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十八条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会、常务委员会工作委员会可以就有关问题开展调研询问，并向常务委员会或者主任会议提出开展调研询问情况的报告。
可选行为记录
-/
def check_52d9ef2a5f71_38 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会、常务委员会工作委员会", "就有关问题开展调研询问，并向常务委员会或者主任会议提出开展调研询问情况的报告", .ordinary⟩
theorem rule_52d9ef2a5f71_38 (e : Evidence) :
    (review check_52d9ef2a5f71_38 e = success check_52d9ef2a5f71_38.mode ↔
      e.scope check_52d9ef2a5f71_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_52d9ef2a5f71_38 e = .yes ∧ e.actionRecord check_52d9ef2a5f71_38.action = .yes) ∧
    (review check_52d9ef2a5f71_38 e = .unused ↔
      e.scope check_52d9ef2a5f71_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_52d9ef2a5f71_38 e, unused_iff check_52d9ef2a5f71_38 e⟩
example : tests check_52d9ef2a5f71_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第十条（节选）　常务委员会主任会议根据代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整建议，提请预备会议审议。
可选行为记录
-/
def check_39dd36ea59f5_10 : Rule :=
  ⟨"常务委员会主任会议根据代表团提出的意见，", "对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整建议，提请预备会议审议", .ordinary⟩
theorem rule_39dd36ea59f5_10 (e : Evidence) :
    (review check_39dd36ea59f5_10 e = success check_39dd36ea59f5_10.mode ↔
      e.scope check_39dd36ea59f5_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_39dd36ea59f5_10 e = .yes ∧ e.actionRecord check_39dd36ea59f5_10.action = .yes) ∧
    (review check_39dd36ea59f5_10 e = .unused ↔
      e.scope check_39dd36ea59f5_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_39dd36ea59f5_10 e, unused_iff check_39dd36ea59f5_10 e⟩
example : tests check_39dd36ea59f5_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第十九条（节选）　大会全体会议可以设旁听席，旁听人员由常务委员会决定，报主席团备案，或者由主席团决定。
可选行为记录
-/
def check_39dd36ea59f5_19 : Rule :=
  ⟨"大会全体会议", "设旁听席，旁听人员由常务委员会决定，报主席团备案，或者由主席团决定", .ordinary⟩
theorem rule_39dd36ea59f5_19 (e : Evidence) :
    (review check_39dd36ea59f5_19 e = success check_39dd36ea59f5_19.mode ↔
      e.scope check_39dd36ea59f5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_39dd36ea59f5_19 e = .yes ∧ e.actionRecord check_39dd36ea59f5_19.action = .yes) ∧
    (review check_39dd36ea59f5_19 e = .unused ↔
      e.scope check_39dd36ea59f5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_39dd36ea59f5_19 e, unused_iff check_39dd36ea59f5_19 e⟩
example : tests check_39dd36ea59f5_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十八条（节选）　省人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_39dd36ea59f5_48 : Rule :=
  ⟨"省人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_39dd36ea59f5_48 (e : Evidence) :
    (review check_39dd36ea59f5_48 e = success check_39dd36ea59f5_48.mode ↔
      e.scope check_39dd36ea59f5_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_39dd36ea59f5_48 e = .yes ∧ e.actionRecord check_39dd36ea59f5_48.action = .yes) ∧
    (review check_39dd36ea59f5_48 e = .unused ↔
      e.scope check_39dd36ea59f5_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_39dd36ea59f5_48 e, unused_iff check_39dd36ea59f5_48 e⟩
example : tests check_39dd36ea59f5_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十八条（节选）　人民调解委员会有固定调解场所的，一般在固定场所调解纠纷，也可以在便利纠纷当事人的其他场所调解纠纷。
可选行为记录
-/
def check_5f75d21c9deb_28 : Rule :=
  ⟨"人民调解委员会有固定调解场所的，一般在固定场所调解纠纷，也", "在便利纠纷当事人的其他场所调解纠纷", .ordinary⟩
theorem rule_5f75d21c9deb_28 (e : Evidence) :
    (review check_5f75d21c9deb_28 e = success check_5f75d21c9deb_28.mode ↔
      e.scope check_5f75d21c9deb_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5f75d21c9deb_28 e = .yes ∧ e.actionRecord check_5f75d21c9deb_28.action = .yes) ∧
    (review check_5f75d21c9deb_28 e = .unused ↔
      e.scope check_5f75d21c9deb_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5f75d21c9deb_28 e, unused_iff check_5f75d21c9deb_28 e⟩
example : tests check_5f75d21c9deb_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第三十四条（节选）　在合同有效期内，经双方协商一致，可以变更或者解除工资专项集体合同。
可选行为记录
-/
def check_99a20e2e8c05_34 : Rule :=
  ⟨"在合同有效期内，经双方协商一致，", "变更或者解除工资专项集体合同", .ordinary⟩
theorem rule_99a20e2e8c05_34 (e : Evidence) :
    (review check_99a20e2e8c05_34 e = success check_99a20e2e8c05_34.mode ↔
      e.scope check_99a20e2e8c05_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_99a20e2e8c05_34 e = .yes ∧ e.actionRecord check_99a20e2e8c05_34.action = .yes) ∧
    (review check_99a20e2e8c05_34 e = .unused ↔
      e.scope check_99a20e2e8c05_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_99a20e2e8c05_34 e, unused_iff check_99a20e2e8c05_34 e⟩
example : tests check_99a20e2e8c05_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二十四条（节选）　〔区域行业职代会〕县级以下一定区域内或者性质相近的行业内,尚不具备单独建立职工代表大会制度条件的小型微型企业，可以通过选举职工代表联合建立区域、行业职工代表大会制度，开展企业民主管理活动。
可选行为记录
-/
def check_e69b71c6de7d_24 : Rule :=
  ⟨"〔区域行业职代会〕县级以下一定区域内或者性质相近的行业内,尚不具备单独建立职工代表大会制度条件的小型微型企业，", "通过选举职工代表联合建立区域、行业职工代表大会制度，开展企业民主管理活动", .ordinary⟩
theorem rule_e69b71c6de7d_24 (e : Evidence) :
    (review check_e69b71c6de7d_24 e = success check_e69b71c6de7d_24.mode ↔
      e.scope check_e69b71c6de7d_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e69b71c6de7d_24 e = .yes ∧ e.actionRecord check_e69b71c6de7d_24.action = .yes) ∧
    (review check_e69b71c6de7d_24 e = .unused ↔
      e.scope check_e69b71c6de7d_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e69b71c6de7d_24 e, unused_iff check_e69b71c6de7d_24 e⟩
example : tests check_e69b71c6de7d_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第二十一条（节选）　人大常委会及备案审查机构根据需要，可以对涉及法律制定或者修改、社会公共利益等方面的规范性文件组织开展集中清理，督促制定机关及时修改或者废止不符合、不衔接、不适应法律规定、中央精神、时代要求的规定，并及时制定配套规定。
可选行为记录
-/
def check_94ecc577ad9b_21 : Rule :=
  ⟨"人大常委会及备案审查机构根据需要，", "对涉及法律制定或者修改、社会公共利益等方面的规范性文件组织开展集中清理，督促制定机关及时修改或者废止不符合、不衔接、不适应法律规定、中央精神、时代要求的规定，并及时制定配套规定", .ordinary⟩
theorem rule_94ecc577ad9b_21 (e : Evidence) :
    (review check_94ecc577ad9b_21 e = success check_94ecc577ad9b_21.mode ↔
      e.scope check_94ecc577ad9b_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_94ecc577ad9b_21 e = .yes ∧ e.actionRecord check_94ecc577ad9b_21.action = .yes) ∧
    (review check_94ecc577ad9b_21 e = .unused ↔
      e.scope check_94ecc577ad9b_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_94ecc577ad9b_21 e, unused_iff check_94ecc577ad9b_21 e⟩
example : tests check_94ecc577ad9b_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二十七条（节选）　调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致，或者遇有紧急情况的，可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_83bf6fcfef56_27 : Rule :=
  ⟨"调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致，或者遇有紧急情况的，", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_83bf6fcfef56_27 (e : Evidence) :
    (review check_83bf6fcfef56_27 e = success check_83bf6fcfef56_27.mode ↔
      e.scope check_83bf6fcfef56_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_83bf6fcfef56_27 e = .yes ∧ e.actionRecord check_83bf6fcfef56_27.action = .yes) ∧
    (review check_83bf6fcfef56_27 e = .unused ↔
      e.scope check_83bf6fcfef56_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_83bf6fcfef56_27 e, unused_iff check_83bf6fcfef56_27 e⟩
example : tests check_83bf6fcfef56_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四十三条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民代表大会各专门委员会、省人民代表大会常务委员会各工作委员会以及设区的市人民代表大会常务委员会，可以向省人民代表大会常务委员会提出省地方性法规解释的要求，或者依法提出相关法规案。
可选行为记录
-/
def check_83bf6fcfef56_43 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民代表大会各专门委员会、省人民代表大会常务委员会各工作委员会以及设区的市人民代表大会常务委员会，", "向省人民代表大会常务委员会提出省地方性法规解释的要求，或者依法提出相关法规案", .ordinary⟩
theorem rule_83bf6fcfef56_43 (e : Evidence) :
    (review check_83bf6fcfef56_43 e = success check_83bf6fcfef56_43.mode ↔
      e.scope check_83bf6fcfef56_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_83bf6fcfef56_43 e = .yes ∧ e.actionRecord check_83bf6fcfef56_43.action = .yes) ∧
    (review check_83bf6fcfef56_43 e = .unused ↔
      e.scope check_83bf6fcfef56_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_83bf6fcfef56_43 e, unused_iff check_83bf6fcfef56_43 e⟩
example : tests check_83bf6fcfef56_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第十三条（节选）　具有民事行为能力的公民，以及从事与农民专业合作社业务直接有关的生产经营活动的企业、事业单位或者社会组织，能够利用农民专业合作社提供的服务，承认并遵守农民专业合作社章程，履行章程规定的入社手续的，可以成为农民专业合作社的成员。
可选行为记录
-/
def check_b9076149f48b_13 : Rule :=
  ⟨"具有民事行为能力的公民，以及从事与农民专业合作社业务直接有关的生产经营活动的企业、事业单位或者社会组织，能够利用农民专业合作社提供的服务，承认并遵守农民专业合作社章程，履行章程规定的入社手续的，", "成为农民专业合作社的成员", .ordinary⟩
theorem rule_b9076149f48b_13 (e : Evidence) :
    (review check_b9076149f48b_13 e = success check_b9076149f48b_13.mode ↔
      e.scope check_b9076149f48b_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b9076149f48b_13 e = .yes ∧ e.actionRecord check_b9076149f48b_13.action = .yes) ∧
    (review check_b9076149f48b_13 e = .unused ↔
      e.scope check_b9076149f48b_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b9076149f48b_13 e, unused_iff check_b9076149f48b_13 e⟩
example : tests check_b9076149f48b_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十六条（节选）　农民专业合作社可以根据自身需要和盈利状况，依照章程规定或者成员大会决议确定的比例从当年盈余中提取公积金，用于弥补亏损、扩大生产经营或者转为成员出资。
可选行为记录
-/
def check_b9076149f48b_26 : Rule :=
  ⟨"农民专业合作社", "根据自身需要和盈利状况，依照章程规定或者成员大会决议确定的比例从当年盈余中提取公积金，用于弥补亏损、扩大生产经营或者转为成员出资", .ordinary⟩
theorem rule_b9076149f48b_26 (e : Evidence) :
    (review check_b9076149f48b_26 e = success check_b9076149f48b_26.mode ↔
      e.scope check_b9076149f48b_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b9076149f48b_26 e = .yes ∧ e.actionRecord check_b9076149f48b_26.action = .yes) ∧
    (review check_b9076149f48b_26 e = .unused ↔
      e.scope check_b9076149f48b_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b9076149f48b_26 e, unused_iff check_b9076149f48b_26 e⟩
example : tests check_b9076149f48b_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十七条（节选）　经成员大会或者成员代表大会表决同意，可以将全部或者部分可分配盈余转为对农民专业合作社的出资，并记载在成员账户中。
可选行为记录
-/
def check_b9076149f48b_27 : Rule :=
  ⟨"经成员大会或者成员代表大会表决同意，", "将全部或者部分可分配盈余转为对农民专业合作社的出资，并记载在成员账户中", .ordinary⟩
theorem rule_b9076149f48b_27 (e : Evidence) :
    (review check_b9076149f48b_27 e = success check_b9076149f48b_27.mode ↔
      e.scope check_b9076149f48b_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b9076149f48b_27 e = .yes ∧ e.actionRecord check_b9076149f48b_27.action = .yes) ∧
    (review check_b9076149f48b_27 e = .unused ↔
      e.scope check_b9076149f48b_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b9076149f48b_27 e, unused_iff check_b9076149f48b_27 e⟩
example : tests check_b9076149f48b_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第六十一条（节选）　老年人可以根据自身特点、业务专长、健康状况，依法从事生产经营、传授文化科学知识、进行科技开发、写作编译、提供咨询服务等活动，并有依法取得劳动报酬的权利。
可选行为记录
-/
def check_d8db80da7842_61 : Rule :=
  ⟨"老年人", "根据自身特点、业务专长、健康状况，依法从事生产经营、传授文化科学知识、进行科技开发、写作编译、提供咨询服务等活动，并有依法取得劳动报酬的权利", .ordinary⟩
theorem rule_d8db80da7842_61 (e : Evidence) :
    (review check_d8db80da7842_61 e = success check_d8db80da7842_61.mode ↔
      e.scope check_d8db80da7842_61.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d8db80da7842_61 e = .yes ∧ e.actionRecord check_d8db80da7842_61.action = .yes) ∧
    (review check_d8db80da7842_61 e = .unused ↔
      e.scope check_d8db80da7842_61.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d8db80da7842_61 e, unused_iff check_d8db80da7842_61 e⟩
example : tests check_d8db80da7842_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第六十二条（节选）　对有专业知识、特殊技能的老年人，人才交流服务机构可以根据本人申请，把他们的有关情况录入人才信息库，供有关用人单位征聘时查询。
可选行为记录
-/
def check_d8db80da7842_62 : Rule :=
  ⟨"对有专业知识、特殊技能的老年人，人才交流服务机构", "根据本人申请，把他们的有关情况录入人才信息库，供有关用人单位征聘时查询", .ordinary⟩
theorem rule_d8db80da7842_62 (e : Evidence) :
    (review check_d8db80da7842_62 e = success check_d8db80da7842_62.mode ↔
      e.scope check_d8db80da7842_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d8db80da7842_62 e = .yes ∧ e.actionRecord check_d8db80da7842_62.action = .yes) ∧
    (review check_d8db80da7842_62 e = .unused ↔
      e.scope check_d8db80da7842_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d8db80da7842_62 e, unused_iff check_d8db80da7842_62 e⟩
example : tests check_d8db80da7842_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第十二条（节选）　对典型沙地生态区域、优良固沙植物集中分布区域和其他对防沙治沙具有特殊保护价值的区域，可以依法划定为自然保护区，进行保护和管理。
可选行为记录
-/
def check_b330a62c6896_12 : Rule :=
  ⟨"对典型沙地生态区域、优良固沙植物集中分布区域和其他对防沙治沙具有特殊保护价值的区域，", "依法划定为自然保护区，进行保护和管理", .ordinary⟩
theorem rule_b330a62c6896_12 (e : Evidence) :
    (review check_b330a62c6896_12 e = success check_b330a62c6896_12.mode ↔
      e.scope check_b330a62c6896_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b330a62c6896_12 e = .yes ∧ e.actionRecord check_b330a62c6896_12.action = .yes) ∧
    (review check_b330a62c6896_12 e = .unused ↔
      e.scope check_b330a62c6896_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b330a62c6896_12 e, unused_iff check_b330a62c6896_12 e⟩
example : tests check_b330a62c6896_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第十二条（节选）　负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对宣誓的具体事项作出规定。
可选行为记录
-/
def check_53526cf54b87_12 : Rule :=
  ⟨"负责组织宣誓仪式的机关，", "根据本办法并结合实际情况，对宣誓的具体事项作出规定", .ordinary⟩
theorem rule_53526cf54b87_12 (e : Evidence) :
    (review check_53526cf54b87_12 e = success check_53526cf54b87_12.mode ↔
      e.scope check_53526cf54b87_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_53526cf54b87_12 e = .yes ∧ e.actionRecord check_53526cf54b87_12.action = .yes) ∧
    (review check_53526cf54b87_12 e = .unused ↔
      e.scope check_53526cf54b87_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_53526cf54b87_12 e, unused_iff check_53526cf54b87_12 e⟩
example : tests check_53526cf54b87_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三十五条（节选）　具备条件的人民检察院、人民法院可以推行电子阅卷，允许刻录、下载材料。
可选行为记录
-/
def check_90dd1051502b_35 : Rule :=
  ⟨"具备条件的人民检察院、人民法院", "推行电子阅卷，允许刻录、下载材料", .ordinary⟩
theorem rule_90dd1051502b_35 (e : Evidence) :
    (review check_90dd1051502b_35 e = success check_90dd1051502b_35.mode ↔
      e.scope check_90dd1051502b_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_90dd1051502b_35 e = .yes ∧ e.actionRecord check_90dd1051502b_35.action = .yes) ∧
    (review check_90dd1051502b_35 e = .unused ↔
      e.scope check_90dd1051502b_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_90dd1051502b_35 e, unused_iff check_90dd1051502b_35 e⟩
example : tests check_90dd1051502b_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第二十六条（节选）　在不破坏石峁遗址本体和景观环境的前提下，石峁遗址所在地县级以上人民政府可以通过建立石峁国家考古遗址公园和石峁遗址博物馆等方式，对遗址及其所属文物进行适度的展示。
可选行为记录
-/
def check_e26d9d33de57_26 : Rule :=
  ⟨"在不破坏石峁遗址本体和景观环境的前提下，石峁遗址所在地县级以上人民政府", "通过建立石峁国家考古遗址公园和石峁遗址博物馆等方式，对遗址及其所属文物进行适度的展示", .ordinary⟩
theorem rule_e26d9d33de57_26 (e : Evidence) :
    (review check_e26d9d33de57_26 e = success check_e26d9d33de57_26.mode ↔
      e.scope check_e26d9d33de57_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e26d9d33de57_26 e = .yes ∧ e.actionRecord check_e26d9d33de57_26.action = .yes) ∧
    (review check_e26d9d33de57_26 e = .unused ↔
      e.scope check_e26d9d33de57_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e26d9d33de57_26 e, unused_iff check_e26d9d33de57_26 e⟩
example : tests check_e26d9d33de57_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十七条（节选）　高等院校、科研机构的教学科研人员经本单位同意，可以到企业兼职或者接受企业委托，从事高新技术研发、成果转化和产业化工作。
可选行为记录
-/
def check_28b65dc24aef_37 : Rule :=
  ⟨"高等院校、科研机构的教学科研人员经本单位同意，", "到企业兼职或者接受企业委托，从事高新技术研发、成果转化和产业化工作", .ordinary⟩
theorem rule_28b65dc24aef_37 (e : Evidence) :
    (review check_28b65dc24aef_37 e = success check_28b65dc24aef_37.mode ↔
      e.scope check_28b65dc24aef_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_28b65dc24aef_37 e = .yes ∧ e.actionRecord check_28b65dc24aef_37.action = .yes) ∧
    (review check_28b65dc24aef_37 e = .unused ↔
      e.scope check_28b65dc24aef_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_28b65dc24aef_37 e, unused_iff check_28b65dc24aef_37 e⟩
example : tests check_28b65dc24aef_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第十二条（节选）　根据黄帝陵保护规划和文物保护工作需要，保护区域内农村集体所有土地可以依法征收为国有土地。
可选行为记录
-/
def check_8a1329c7f4f4_12 : Rule :=
  ⟨"根据黄帝陵保护规划和文物保护工作需要，保护区域内农村集体所有土地", "依法征收为国有土地", .ordinary⟩
theorem rule_8a1329c7f4f4_12 (e : Evidence) :
    (review check_8a1329c7f4f4_12 e = success check_8a1329c7f4f4_12.mode ↔
      e.scope check_8a1329c7f4f4_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8a1329c7f4f4_12 e = .yes ∧ e.actionRecord check_8a1329c7f4f4_12.action = .yes) ∧
    (review check_8a1329c7f4f4_12 e = .unused ↔
      e.scope check_8a1329c7f4f4_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8a1329c7f4f4_12 e, unused_iff check_8a1329c7f4f4_12 e⟩
example : tests check_8a1329c7f4f4_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
