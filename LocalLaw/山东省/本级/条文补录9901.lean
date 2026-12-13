import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第十七条（节选）　自贸试验区可以借鉴国内外先进经验，结合片区实际，采用市场化运营管理模式，委托专业运营公司负责片区专业性、技术性较强的管理和服务等工作。
可选行为记录
-/
def check_4568229a5cfb_17 : Rule :=
  ⟨"自贸试验区", "借鉴国内外先进经验，结合片区实际，采用市场化运营管理模式，委托专业运营公司负责片区专业性、技术性较强的管理和服务等工作", .ordinary⟩
theorem rule_4568229a5cfb_17 (e : Evidence) :
    (review check_4568229a5cfb_17 e = success check_4568229a5cfb_17.mode ↔
      e.scope check_4568229a5cfb_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4568229a5cfb_17 e = .yes ∧ e.actionRecord check_4568229a5cfb_17.action = .yes) ∧
    (review check_4568229a5cfb_17 e = .unused ↔
      e.scope check_4568229a5cfb_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4568229a5cfb_17 e, unused_iff check_4568229a5cfb_17 e⟩
example : tests check_4568229a5cfb_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第十四条（节选）　提交本次代表大会的议案须在大会规定的截止日期前提出，也可以在乡镇人民代表大会会议举行前提出。
可选行为记录
-/
def check_f76d631a3164_14 : Rule :=
  ⟨"提交本次代表大会的议案须在大会规定的截止日期前提出，也", "在乡镇人民代表大会会议举行前提出", .ordinary⟩
theorem rule_f76d631a3164_14 (e : Evidence) :
    (review check_f76d631a3164_14 e = success check_f76d631a3164_14.mode ↔
      e.scope check_f76d631a3164_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f76d631a3164_14 e = .yes ∧ e.actionRecord check_f76d631a3164_14.action = .yes) ∧
    (review check_f76d631a3164_14 e = .unused ↔
      e.scope check_f76d631a3164_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f76d631a3164_14 e, unused_iff check_f76d631a3164_14 e⟩
example : tests check_f76d631a3164_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第二十九条（节选）　街道办事处履行职责和有关人民政府、部门处理涉及街道办事处的工作，可以参照执行本条例规定的属地管理事项责任清单、阶段性临时性工作任务交办批准、联动响应和委托执法、服务管理事项下放、优化和保障公共服务以及考核等制度。
可选行为记录
-/
def check_4b1bbe0b176b_29 : Rule :=
  ⟨"街道办事处履行职责和有关人民政府、部门处理涉及街道办事处的工作，", "参照执行本条例规定的属地管理事项责任清单、阶段性临时性工作任务交办批准、联动响应和委托执法、服务管理事项下放、优化和保障公共服务以及考核等制度", .ordinary⟩
theorem rule_4b1bbe0b176b_29 (e : Evidence) :
    (review check_4b1bbe0b176b_29 e = success check_4b1bbe0b176b_29.mode ↔
      e.scope check_4b1bbe0b176b_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4b1bbe0b176b_29 e = .yes ∧ e.actionRecord check_4b1bbe0b176b_29.action = .yes) ∧
    (review check_4b1bbe0b176b_29 e = .unused ↔
      e.scope check_4b1bbe0b176b_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4b1bbe0b176b_29 e, unused_iff check_4b1bbe0b176b_29 e⟩
example : tests check_4b1bbe0b176b_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第三十条（节选）　对来本省创新创业的国际一流或者顶尖人才团队，省和设区的市人才工作主管部门可以在引进程序、扶持政策等方面一事一议，给予支持。
可选行为记录
-/
def check_1322f8e03c76_30 : Rule :=
  ⟨"对来本省创新创业的国际一流或者顶尖人才团队，省和设区的市人才工作主管部门", "在引进程序、扶持政策等方面一事一议，给予支持", .ordinary⟩
theorem rule_1322f8e03c76_30 (e : Evidence) :
    (review check_1322f8e03c76_30 e = success check_1322f8e03c76_30.mode ↔
      e.scope check_1322f8e03c76_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1322f8e03c76_30 e = .yes ∧ e.actionRecord check_1322f8e03c76_30.action = .yes) ∧
    (review check_1322f8e03c76_30 e = .unused ↔
      e.scope check_1322f8e03c76_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1322f8e03c76_30 e, unused_iff check_1322f8e03c76_30 e⟩
example : tests check_1322f8e03c76_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第三条（节选）　省人民代表大会常务委员会组成人员可以应听证机构的邀请，作为听证人出席立法听证会。
可选行为记录
-/
def check_a853768c455c_3 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员", "应听证机构的邀请，作为听证人出席立法听证会", .ordinary⟩
theorem rule_a853768c455c_3 (e : Evidence) :
    (review check_a853768c455c_3 e = success check_a853768c455c_3.mode ↔
      e.scope check_a853768c455c_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a853768c455c_3 e = .yes ∧ e.actionRecord check_a853768c455c_3.action = .yes) ∧
    (review check_a853768c455c_3 e = .unused ↔
      e.scope check_a853768c455c_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a853768c455c_3 e, unused_iff check_a853768c455c_3 e⟩
example : tests check_a853768c455c_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二十三条（节选）　陈述人发言和听证人询问结束后，在主持人主持下，各方陈述人可以相互提问并进行辩论。
可选行为记录
-/
def check_a853768c455c_23 : Rule :=
  ⟨"陈述人发言和听证人询问结束后，在主持人主持下，各方陈述人", "相互提问并进行辩论", .ordinary⟩
theorem rule_a853768c455c_23 (e : Evidence) :
    (review check_a853768c455c_23 e = success check_a853768c455c_23.mode ↔
      e.scope check_a853768c455c_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a853768c455c_23 e = .yes ∧ e.actionRecord check_a853768c455c_23.action = .yes) ∧
    (review check_a853768c455c_23 e = .unused ↔
      e.scope check_a853768c455c_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a853768c455c_23 e, unused_iff check_a853768c455c_23 e⟩
example : tests check_a853768c455c_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十条（节选）　常务委员会举行会议时，召开全体会议、分组会议，也可以根据需要召开联组会议。
可选行为记录
-/
def check_0328901fc30f_10 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议、分组会议，也", "根据需要召开联组会议", .ordinary⟩
theorem rule_0328901fc30f_10 (e : Evidence) :
    (review check_0328901fc30f_10 e = success check_0328901fc30f_10.mode ↔
      e.scope check_0328901fc30f_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0328901fc30f_10 e = .yes ∧ e.actionRecord check_0328901fc30f_10.action = .yes) ∧
    (review check_0328901fc30f_10 e = .unused ↔
      e.scope check_0328901fc30f_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0328901fc30f_10 e, unused_iff check_0328901fc30f_10 e⟩
example : tests check_0328901fc30f_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十六条（节选）　提议案机关的负责人、提议案人在常务委员会全体会议、联组会议上可以对议案作补充说明。
可选行为记录
-/
def check_0328901fc30f_16 : Rule :=
  ⟨"提议案机关的负责人、提议案人在常务委员会全体会议、联组会议上", "对议案作补充说明", .ordinary⟩
theorem rule_0328901fc30f_16 (e : Evidence) :
    (review check_0328901fc30f_16 e = success check_0328901fc30f_16.mode ↔
      e.scope check_0328901fc30f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0328901fc30f_16 e = .yes ∧ e.actionRecord check_0328901fc30f_16.action = .yes) ∧
    (review check_0328901fc30f_16 e = .unused ↔
      e.scope check_0328901fc30f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0328901fc30f_16 e, unused_iff check_0328901fc30f_16 e⟩
example : tests check_0328901fc30f_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十九条（节选）　提请常务委员会会议审议的议案，在审议中有重大问题需要进一步研究的，经常务委员会主任会议研究决定，可以暂不付表决，交有关专门委员会进一步审议，并向常务委员会会议报告。
暂缓表决记录
-/
def check_0328901fc30f_19 : Rule :=
  ⟨"提请常务委员会会议审议的议案，在审议中有重大问题需要进一步研究的，经常务委员会主任会议研究决定，", "暂不付表决，交有关专门委员会进一步审议，并向常务委员会会议报告", .deferVote⟩
theorem rule_0328901fc30f_19 (e : Evidence) :
    (review check_0328901fc30f_19 e = success check_0328901fc30f_19.mode ↔
      e.scope check_0328901fc30f_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0328901fc30f_19 e = .yes ∧ e.actionRecord check_0328901fc30f_19.action = .yes) ∧
    (review check_0328901fc30f_19 e = .unused ↔
      e.scope check_0328901fc30f_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0328901fc30f_19 e, unused_iff check_0328901fc30f_19 e⟩
example : tests check_0328901fc30f_19 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三十七条（节选）　任免案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_0328901fc30f_37 : Rule :=
  ⟨"任免案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_0328901fc30f_37 (e : Evidence) :
    (review check_0328901fc30f_37 e = success check_0328901fc30f_37.mode ↔
      e.scope check_0328901fc30f_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0328901fc30f_37 e = .yes ∧ e.actionRecord check_0328901fc30f_37.action = .yes) ∧
    (review check_0328901fc30f_37 e = .unused ↔
      e.scope check_0328901fc30f_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0328901fc30f_37 e, unused_iff check_0328901fc30f_37 e⟩
example : tests check_0328901fc30f_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第十三条（节选）　省人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及其他事项的决定草案提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_54d1c01650ec_13 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对主席团和秘书长名单草案、会议议程草案以及其他事项的决定草案提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_54d1c01650ec_13 (e : Evidence) :
    (review check_54d1c01650ec_13 e = success check_54d1c01650ec_13.mode ↔
      e.scope check_54d1c01650ec_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_54d1c01650ec_13 e = .yes ∧ e.actionRecord check_54d1c01650ec_13.action = .yes) ∧
    (review check_54d1c01650ec_13 e = .unused ↔
      e.scope check_54d1c01650ec_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_54d1c01650ec_13 e, unused_iff check_54d1c01650ec_13 e⟩
example : tests check_54d1c01650ec_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第十三条（节选）　政府设立的科学技术研究开发机构、高等学校对其持有的科技成果，可以自主决定科技成果的实施、转让、许可或者作价投资等事项。
可选行为记录
-/
def check_e048484a5eee_13 : Rule :=
  ⟨"政府设立的科学技术研究开发机构、高等学校对其持有的科技成果，", "自主决定科技成果的实施、转让、许可或者作价投资等事项", .ordinary⟩
theorem rule_e048484a5eee_13 (e : Evidence) :
    (review check_e048484a5eee_13 e = success check_e048484a5eee_13.mode ↔
      e.scope check_e048484a5eee_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e048484a5eee_13 e = .yes ∧ e.actionRecord check_e048484a5eee_13.action = .yes) ∧
    (review check_e048484a5eee_13 e = .unused ↔
      e.scope check_e048484a5eee_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e048484a5eee_13 e, unused_iff check_e048484a5eee_13 e⟩
example : tests check_e048484a5eee_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第五十条（节选）　对农民专业合作社在绿色通道上运输鲜活农产品的车辆，可以适当降低车辆通行费的标准或者免交车辆通行费。
可选行为记录
-/
def check_902dd3cdc014_50 : Rule :=
  ⟨"对农民专业合作社在绿色通道上运输鲜活农产品的车辆，", "适当降低车辆通行费的标准或者免交车辆通行费", .ordinary⟩
theorem rule_902dd3cdc014_50 (e : Evidence) :
    (review check_902dd3cdc014_50 e = success check_902dd3cdc014_50.mode ↔
      e.scope check_902dd3cdc014_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_902dd3cdc014_50 e = .yes ∧ e.actionRecord check_902dd3cdc014_50.action = .yes) ∧
    (review check_902dd3cdc014_50 e = .unused ↔
      e.scope check_902dd3cdc014_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_902dd3cdc014_50 e, unused_iff check_902dd3cdc014_50 e⟩
example : tests check_902dd3cdc014_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第十八条（节选）　与劳动人事争议案件处理结果有利害关系的单位和个人，可以作为第三人申请参加仲裁活动，或者由劳动人事争议仲裁委员会通知其参加仲裁活动。
可选行为记录
-/
def check_ad20becafe1b_18 : Rule :=
  ⟨"与劳动人事争议案件处理结果有利害关系的单位和个人，", "作为第三人申请参加仲裁活动，或者由劳动人事争议仲裁委员会通知其参加仲裁活动", .ordinary⟩
theorem rule_ad20becafe1b_18 (e : Evidence) :
    (review check_ad20becafe1b_18 e = success check_ad20becafe1b_18.mode ↔
      e.scope check_ad20becafe1b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ad20becafe1b_18 e = .yes ∧ e.actionRecord check_ad20becafe1b_18.action = .yes) ∧
    (review check_ad20becafe1b_18 e = .unused ↔
      e.scope check_ad20becafe1b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ad20becafe1b_18 e, unused_iff check_ad20becafe1b_18 e⟩
example : tests check_ad20becafe1b_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第九条（节选）　对集约用地的鼓励类台湾同胞投资工业项目优先供应土地，在确定土地出让底价时,可以按照不低于所在地土地等别相应的工业用地出让最低价标准的百分之七十执行。
可选行为记录
-/
def check_78a160f67446_9 : Rule :=
  ⟨"对集约用地的鼓励类台湾同胞投资工业项目优先供应土地，在确定土地出让底价时,", "按照不低于所在地土地等别相应的工业用地出让最低价标准的百分之七十执行", .ordinary⟩
theorem rule_78a160f67446_9 (e : Evidence) :
    (review check_78a160f67446_9 e = success check_78a160f67446_9.mode ↔
      e.scope check_78a160f67446_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_78a160f67446_9 e = .yes ∧ e.actionRecord check_78a160f67446_9.action = .yes) ∧
    (review check_78a160f67446_9 e = .unused ↔
      e.scope check_78a160f67446_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_78a160f67446_9 e, unused_iff check_78a160f67446_9 e⟩
example : tests check_78a160f67446_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二十条（节选）　经县级以上人民政府林业行政主管部门和有关部门批准，国有林场可以与他人合资、合作或者联合开发利用林场内的森林资源。
可选行为记录
-/
def check_da28f18c756f_20 : Rule :=
  ⟨"经县级以上人民政府林业行政主管部门和有关部门批准，国有林场", "与他人合资、合作或者联合开发利用林场内的森林资源", .ordinary⟩
theorem rule_da28f18c756f_20 (e : Evidence) :
    (review check_da28f18c756f_20 e = success check_da28f18c756f_20.mode ↔
      e.scope check_da28f18c756f_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_da28f18c756f_20 e = .yes ∧ e.actionRecord check_da28f18c756f_20.action = .yes) ∧
    (review check_da28f18c756f_20 e = .unused ↔
      e.scope check_da28f18c756f_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_da28f18c756f_20 e, unused_iff check_da28f18c756f_20 e⟩
example : tests check_da28f18c756f_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第十九条（节选）　专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草。
可选行为记录
-/
def check_0a3ad8d73c99_19 : Rule :=
  ⟨"专业性较强的地方性法规草案，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草", .ordinary⟩
theorem rule_0a3ad8d73c99_19 (e : Evidence) :
    (review check_0a3ad8d73c99_19 e = success check_0a3ad8d73c99_19.mode ↔
      e.scope check_0a3ad8d73c99_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0a3ad8d73c99_19 e = .yes ∧ e.actionRecord check_0a3ad8d73c99_19.action = .yes) ∧
    (review check_0a3ad8d73c99_19 e = .unused ↔
      e.scope check_0a3ad8d73c99_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0a3ad8d73c99_19 e, unused_iff check_0a3ad8d73c99_19 e⟩
example : tests check_0a3ad8d73c99_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十条（节选）　根据安排，省、设区的市的人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。
可选行为记录
-/
def check_23bea56af515_30 : Rule :=
  ⟨"根据安排，省、设区的市的人民代表大会代表也", "在本行政区域内跨原选举单位开展专题调研", .ordinary⟩
theorem rule_23bea56af515_30 (e : Evidence) :
    (review check_23bea56af515_30 e = success check_23bea56af515_30.mode ↔
      e.scope check_23bea56af515_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_23bea56af515_30 e = .yes ∧ e.actionRecord check_23bea56af515_30.action = .yes) ∧
    (review check_23bea56af515_30 e = .unused ↔
      e.scope check_23bea56af515_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_23bea56af515_30 e, unused_iff check_23bea56af515_30 e⟩
example : tests check_23bea56af515_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第三十七条（节选）　经村民会议或者其授权的村民代表会议讨论同意，村民委员会可以与乡镇人民政府、街道办事处有关管理机构签订协议，实行村级会计委托代理服务。
可选行为记录
-/
def check_6b19ac689f38_37 : Rule :=
  ⟨"经村民会议或者其授权的村民代表会议讨论同意，村民委员会", "与乡镇人民政府、街道办事处有关管理机构签订协议，实行村级会计委托代理服务", .ordinary⟩
theorem rule_6b19ac689f38_37 (e : Evidence) :
    (review check_6b19ac689f38_37 e = success check_6b19ac689f38_37.mode ↔
      e.scope check_6b19ac689f38_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6b19ac689f38_37 e = .yes ∧ e.actionRecord check_6b19ac689f38_37.action = .yes) ∧
    (review check_6b19ac689f38_37 e = .unused ↔
      e.scope check_6b19ac689f38_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6b19ac689f38_37 e, unused_iff check_6b19ac689f38_37 e⟩
example : tests check_6b19ac689f38_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第四十一条（节选）　村民会议可以制定和修改村民自治章程、村规民约，并报乡镇人民政府、街道办事处备案。
可选行为记录
-/
def check_6b19ac689f38_41 : Rule :=
  ⟨"村民会议", "制定和修改村民自治章程、村规民约，并报乡镇人民政府、街道办事处备案", .ordinary⟩
theorem rule_6b19ac689f38_41 (e : Evidence) :
    (review check_6b19ac689f38_41 e = success check_6b19ac689f38_41.mode ↔
      e.scope check_6b19ac689f38_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6b19ac689f38_41 e = .yes ∧ e.actionRecord check_6b19ac689f38_41.action = .yes) ∧
    (review check_6b19ac689f38_41 e = .unused ↔
      e.scope check_6b19ac689f38_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6b19ac689f38_41 e, unused_iff check_6b19ac689f38_41 e⟩
example : tests check_6b19ac689f38_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第十条（节选）　进行河道整治新增加的可利用土地，属国家所有，由县级以上人民政府统一安排使用，可以用于移民安置和防洪工程设施的建设与管理。
可选行为记录
-/
def check_765f52c60101_10 : Rule :=
  ⟨"进行河道整治新增加的可利用土地，属国家所有，由县级以上人民政府统一安排使用，", "用于移民安置和防洪工程设施的建设与管理", .ordinary⟩
theorem rule_765f52c60101_10 (e : Evidence) :
    (review check_765f52c60101_10 e = success check_765f52c60101_10.mode ↔
      e.scope check_765f52c60101_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_765f52c60101_10 e = .yes ∧ e.actionRecord check_765f52c60101_10.action = .yes) ∧
    (review check_765f52c60101_10 e = .unused ↔
      e.scope check_765f52c60101_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_765f52c60101_10 e, unused_iff check_765f52c60101_10 e⟩
example : tests check_765f52c60101_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第二十七条（节选）　特殊情况下，省人民政府防汛指挥机构根据汛情及气候异常变化情况，可以宣布提前或者延长汛期时间。
可选行为记录
-/
def check_765f52c60101_27 : Rule :=
  ⟨"特殊情况下，省人民政府防汛指挥机构根据汛情及气候异常变化情况，", "宣布提前或者延长汛期时间", .ordinary⟩
theorem rule_765f52c60101_27 (e : Evidence) :
    (review check_765f52c60101_27 e = success check_765f52c60101_27.mode ↔
      e.scope check_765f52c60101_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_765f52c60101_27 e = .yes ∧ e.actionRecord check_765f52c60101_27.action = .yes) ∧
    (review check_765f52c60101_27 e = .unused ↔
      e.scope check_765f52c60101_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_765f52c60101_27 e, unused_iff check_765f52c60101_27 e⟩
example : tests check_765f52c60101_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第三十四条（节选）　港澳同胞、港澳同胞和外籍华人在本省的具有中国国籍的眷属权益的保护，可以参照本条例。
可选行为记录
-/
def check_91da483a32ec_34 : Rule :=
  ⟨"港澳同胞、港澳同胞和外籍华人在本省的具有中国国籍的眷属权益的保护，", "参照本条例", .ordinary⟩
theorem rule_91da483a32ec_34 (e : Evidence) :
    (review check_91da483a32ec_34 e = success check_91da483a32ec_34.mode ↔
      e.scope check_91da483a32ec_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_91da483a32ec_34 e = .yes ∧ e.actionRecord check_91da483a32ec_34.action = .yes) ∧
    (review check_91da483a32ec_34 e = .unused ↔
      e.scope check_91da483a32ec_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_91da483a32ec_34 e, unused_iff check_91da483a32ec_34 e⟩
example : tests check_91da483a32ec_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第四十四条（节选）　根据慈善信托文件的约定或者经委托人同意，慈善信托可以变更受托人、增加新的委托人、增加信托财产或者变更信托受益人范围等事项，并按照国家有关规定向县级以上人民政府民政部门备案。
可选行为记录
-/
def check_5f75e283cdf8_44 : Rule :=
  ⟨"根据慈善信托文件的约定或者经委托人同意，慈善信托", "变更受托人、增加新的委托人、增加信托财产或者变更信托受益人范围等事项，并按照国家有关规定向县级以上人民政府民政部门备案", .ordinary⟩
theorem rule_5f75e283cdf8_44 (e : Evidence) :
    (review check_5f75e283cdf8_44 e = success check_5f75e283cdf8_44.mode ↔
      e.scope check_5f75e283cdf8_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5f75e283cdf8_44 e = .yes ∧ e.actionRecord check_5f75e283cdf8_44.action = .yes) ∧
    (review check_5f75e283cdf8_44 e = .unused ↔
      e.scope check_5f75e283cdf8_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5f75e283cdf8_44 e, unused_iff check_5f75e283cdf8_44 e⟩
example : tests check_5f75e283cdf8_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第四十八条（节选）　县级以上人民政府和社会力量可以通过公益创投、孵化培育、人员培训、项目指导等方式，为初创期慈善组织提供资金支持和能力建设服务。
可选行为记录
-/
def check_5f75e283cdf8_48 : Rule :=
  ⟨"县级以上人民政府和社会力量", "通过公益创投、孵化培育、人员培训、项目指导等方式，为初创期慈善组织提供资金支持和能力建设服务", .ordinary⟩
theorem rule_5f75e283cdf8_48 (e : Evidence) :
    (review check_5f75e283cdf8_48 e = success check_5f75e283cdf8_48.mode ↔
      e.scope check_5f75e283cdf8_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5f75e283cdf8_48 e = .yes ∧ e.actionRecord check_5f75e283cdf8_48.action = .yes) ∧
    (review check_5f75e283cdf8_48 e = .unused ↔
      e.scope check_5f75e283cdf8_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5f75e283cdf8_48 e, unused_iff check_5f75e283cdf8_48 e⟩
example : tests check_5f75e283cdf8_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第十三条（节选）　省无线电管理机构根据国家无线电频率划分规定和频率审批权限，可以依法对部分无线电频率采取招标、拍卖等方式配置频谱资源。
可选行为记录
-/
def check_64bbfdf49564_13 : Rule :=
  ⟨"省无线电管理机构根据国家无线电频率划分规定和频率审批权限，", "依法对部分无线电频率采取招标、拍卖等方式配置频谱资源", .ordinary⟩
theorem rule_64bbfdf49564_13 (e : Evidence) :
    (review check_64bbfdf49564_13 e = success check_64bbfdf49564_13.mode ↔
      e.scope check_64bbfdf49564_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_64bbfdf49564_13 e = .yes ∧ e.actionRecord check_64bbfdf49564_13.action = .yes) ∧
    (review check_64bbfdf49564_13 e = .unused ↔
      e.scope check_64bbfdf49564_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_64bbfdf49564_13 e, unused_iff check_64bbfdf49564_13 e⟩
example : tests check_64bbfdf49564_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第十条（节选）　为满足地方自然条件、风俗习惯等特殊技术要求，可以制定地方标准。
可选行为记录
-/
def check_9a2c971c9263_10 : Rule :=
  ⟨"为满足地方自然条件、风俗习惯等特殊技术要求，", "制定地方标准", .ordinary⟩
theorem rule_9a2c971c9263_10 (e : Evidence) :
    (review check_9a2c971c9263_10 e = success check_9a2c971c9263_10.mode ↔
      e.scope check_9a2c971c9263_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9a2c971c9263_10 e = .yes ∧ e.actionRecord check_9a2c971c9263_10.action = .yes) ∧
    (review check_9a2c971c9263_10 e = .unused ↔
      e.scope check_9a2c971c9263_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9a2c971c9263_10 e, unused_iff check_9a2c971c9263_10 e⟩
example : tests check_9a2c971c9263_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第七条（节选）　综合档案馆按照县级以上行政区划分级设置，负责接收、收集、整理、保管和提供利用分管范围内各种门类的档案以及其他可以由综合档案馆保管的档案。
可选行为记录
-/
def check_053f8eff7652_7 : Rule :=
  ⟨"综合档案馆按照县级以上行政区划分级设置，负责接收、收集、整理、保管和提供利用分管范围内各种门类的档案以及其他", "由综合档案馆保管的档案", .ordinary⟩
theorem rule_053f8eff7652_7 (e : Evidence) :
    (review check_053f8eff7652_7 e = success check_053f8eff7652_7.mode ↔
      e.scope check_053f8eff7652_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_053f8eff7652_7 e = .yes ∧ e.actionRecord check_053f8eff7652_7.action = .yes) ∧
    (review check_053f8eff7652_7 e = .unused ↔
      e.scope check_053f8eff7652_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_053f8eff7652_7 e, unused_iff check_053f8eff7652_7 e⟩
example : tests check_053f8eff7652_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第四十一条（节选）　法律、行政法规规定由省自然资源主管部门负责审核的地图，可以委托设区的市自然资源主管部门或者其他部门进行审核。
可选委托记录
-/
def check_c01ec17fe3ce_41 : Rule :=
  ⟨"法律、行政法规规定由省自然资源主管部门负责审核的地图，", "委托设区的市自然资源主管部门或者其他部门进行审核", .delegate⟩
theorem rule_c01ec17fe3ce_41 (e : Evidence) :
    (review check_c01ec17fe3ce_41 e = success check_c01ec17fe3ce_41.mode ↔
      e.scope check_c01ec17fe3ce_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c01ec17fe3ce_41 e = .yes ∧ e.actionRecord check_c01ec17fe3ce_41.action = .yes) ∧
    (review check_c01ec17fe3ce_41 e = .unused ↔
      e.scope check_c01ec17fe3ce_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c01ec17fe3ce_41 e, unused_iff check_c01ec17fe3ce_41 e⟩
example : tests check_c01ec17fe3ce_41 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第十三条（节选）　利用财政性资金设立的科学技术计划项目所形成的科技成果，在不损害国家安全、国家利益和重大社会公共利益的前提下，授权项目承担者依法取得相关知识产权，项目承担者可以依法自行投资实施转化、向他人转让、联合他人共同实施转化、许可他人使用或者作价投资等。
可选行为记录
-/
def check_b7e696fad17c_13 : Rule :=
  ⟨"利用财政性资金设立的科学技术计划项目所形成的科技成果，在不损害国家安全、国家利益和重大社会公共利益的前提下，授权项目承担者依法取得相关知识产权，项目承担者", "依法自行投资实施转化、向他人转让、联合他人共同实施转化、许可他人使用或者作价投资等", .ordinary⟩
theorem rule_b7e696fad17c_13 (e : Evidence) :
    (review check_b7e696fad17c_13 e = success check_b7e696fad17c_13.mode ↔
      e.scope check_b7e696fad17c_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b7e696fad17c_13 e = .yes ∧ e.actionRecord check_b7e696fad17c_13.action = .yes) ∧
    (review check_b7e696fad17c_13 e = .unused ↔
      e.scope check_b7e696fad17c_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b7e696fad17c_13 e, unused_iff check_b7e696fad17c_13 e⟩
example : tests check_b7e696fad17c_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十九条（节选）　老年人可以与集体经济组织、基层群众性自治组织、养老机构等组织或者法定继承人以外的个人签订遗赠扶养协议或者其他扶助协议。
可选行为记录
-/
def check_e3e16226b9ab_19 : Rule :=
  ⟨"老年人", "与集体经济组织、基层群众性自治组织、养老机构等组织或者法定继承人以外的个人签订遗赠扶养协议或者其他扶助协议", .ordinary⟩
theorem rule_e3e16226b9ab_19 (e : Evidence) :
    (review check_e3e16226b9ab_19 e = success check_e3e16226b9ab_19.mode ↔
      e.scope check_e3e16226b9ab_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e3e16226b9ab_19 e = .yes ∧ e.actionRecord check_e3e16226b9ab_19.action = .yes) ∧
    (review check_e3e16226b9ab_19 e = .unused ↔
      e.scope check_e3e16226b9ab_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e3e16226b9ab_19 e, unused_iff check_e3e16226b9ab_19 e⟩
example : tests check_e3e16226b9ab_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第十四条（节选）　著作权人可以全部或者部分转让著作权中的财产权。
可选行为记录
-/
def check_db26ec271489_14 : Rule :=
  ⟨"著作权人", "全部或者部分转让著作权中的财产权", .ordinary⟩
theorem rule_db26ec271489_14 (e : Evidence) :
    (review check_db26ec271489_14 e = success check_db26ec271489_14.mode ↔
      e.scope check_db26ec271489_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_db26ec271489_14 e = .yes ∧ e.actionRecord check_db26ec271489_14.action = .yes) ∧
    (review check_db26ec271489_14 e = .unused ↔
      e.scope check_db26ec271489_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_db26ec271489_14 e, unused_iff check_db26ec271489_14 e⟩
example : tests check_db26ec271489_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第十三条（节选）　捐献人可以在生前委托捐献执行人。
可选行为记录
-/
def check_f5adfa62d31a_13 : Rule :=
  ⟨"捐献人", "在生前委托捐献执行人", .ordinary⟩
theorem rule_f5adfa62d31a_13 (e : Evidence) :
    (review check_f5adfa62d31a_13 e = success check_f5adfa62d31a_13.mode ↔
      e.scope check_f5adfa62d31a_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f5adfa62d31a_13 e = .yes ∧ e.actionRecord check_f5adfa62d31a_13.action = .yes) ∧
    (review check_f5adfa62d31a_13 e = .unused ↔
      e.scope check_f5adfa62d31a_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f5adfa62d31a_13 e, unused_iff check_f5adfa62d31a_13 e⟩
example : tests check_f5adfa62d31a_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第三十九条（节选）　非物质文化遗产资源丰富、文化生态保存完整的村、镇，省人民政府文化主管部门可以命名为文化生态名村、名镇。
可选行为记录
-/
def check_362e5db5185c_39 : Rule :=
  ⟨"非物质文化遗产资源丰富、文化生态保存完整的村、镇，省人民政府文化主管部门", "命名为文化生态名村、名镇", .ordinary⟩
theorem rule_362e5db5185c_39 (e : Evidence) :
    (review check_362e5db5185c_39 e = success check_362e5db5185c_39.mode ↔
      e.scope check_362e5db5185c_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_362e5db5185c_39 e = .yes ∧ e.actionRecord check_362e5db5185c_39.action = .yes) ∧
    (review check_362e5db5185c_39 e = .unused ↔
      e.scope check_362e5db5185c_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_362e5db5185c_39 e, unused_iff check_362e5db5185c_39 e⟩
example : tests check_362e5db5185c_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第五十四条（节选）　设区的市可以依据本条例，结合本地实际，对食品小作坊、小餐饮和食品摊点等的监督管理作出具体规定。
可选行为记录
-/
def check_9ca261700e48_54 : Rule :=
  ⟨"设区的市", "依据本条例，结合本地实际，对食品小作坊、小餐饮和食品摊点等的监督管理作出具体规定", .ordinary⟩
theorem rule_9ca261700e48_54 (e : Evidence) :
    (review check_9ca261700e48_54 e = success check_9ca261700e48_54.mode ↔
      e.scope check_9ca261700e48_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9ca261700e48_54 e = .yes ∧ e.actionRecord check_9ca261700e48_54.action = .yes) ∧
    (review check_9ca261700e48_54 e = .unused ↔
      e.scope check_9ca261700e48_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9ca261700e48_54 e, unused_iff check_9ca261700e48_54 e⟩
example : tests check_9ca261700e48_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
