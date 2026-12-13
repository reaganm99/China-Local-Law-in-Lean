import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第五条（节选）　县级以上人民政府绿化委员会也可以根据当地气候条件、义务植树的任务量，决定在适宜植树的其他月份开展义务植树活动。
可选行为记录
-/
def check_cc9f9c34a959_5 : Rule :=
  ⟨"县级以上人民政府绿化委员会也", "根据当地气候条件、义务植树的任务量，决定在适宜植树的其他月份开展义务植树活动", .ordinary⟩
theorem rule_cc9f9c34a959_5 (e : Evidence) :
    (review check_cc9f9c34a959_5 e = success check_cc9f9c34a959_5.mode ↔
      e.scope check_cc9f9c34a959_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cc9f9c34a959_5 e = .yes ∧ e.actionRecord check_cc9f9c34a959_5.action = .yes) ∧
    (review check_cc9f9c34a959_5 e = .unused ↔
      e.scope check_cc9f9c34a959_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cc9f9c34a959_5 e, unused_iff check_cc9f9c34a959_5 e⟩
example : tests check_cc9f9c34a959_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第九条（节选）　代表建议、批评和意见，可以由一名代表或者数名代表联名提出。
可选行为记录
-/
def check_399f28a2a29b_9 : Rule :=
  ⟨"代表建议、批评和意见，", "由一名代表或者数名代表联名提出", .ordinary⟩
theorem rule_399f28a2a29b_9 (e : Evidence) :
    (review check_399f28a2a29b_9 e = success check_399f28a2a29b_9.mode ↔
      e.scope check_399f28a2a29b_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_399f28a2a29b_9 e = .yes ∧ e.actionRecord check_399f28a2a29b_9.action = .yes) ∧
    (review check_399f28a2a29b_9 e = .unused ↔
      e.scope check_399f28a2a29b_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_399f28a2a29b_9 e, unused_iff check_399f28a2a29b_9 e⟩
example : tests check_399f28a2a29b_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第二十九条（节选）　代表建议、批评和意见的内容、办理情况和代表反馈意见等相关信息可以向社会公开。
可选行为记录
-/
def check_399f28a2a29b_29 : Rule :=
  ⟨"代表建议、批评和意见的内容、办理情况和代表反馈意见等相关信息", "向社会公开", .ordinary⟩
theorem rule_399f28a2a29b_29 (e : Evidence) :
    (review check_399f28a2a29b_29 e = success check_399f28a2a29b_29.mode ↔
      e.scope check_399f28a2a29b_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_399f28a2a29b_29 e = .yes ∧ e.actionRecord check_399f28a2a29b_29.action = .yes) ∧
    (review check_399f28a2a29b_29 e = .unused ↔
      e.scope check_399f28a2a29b_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_399f28a2a29b_29 e, unused_iff check_399f28a2a29b_29 e⟩
example : tests check_399f28a2a29b_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第三条（节选）　代表提出建议、批评和意见，可以由一名代表或数名代表联名提出。
可选行为记录
-/
def check_a88871655d06_3 : Rule :=
  ⟨"代表提出建议、批评和意见，", "由一名代表或数名代表联名提出", .ordinary⟩
theorem rule_a88871655d06_3 (e : Evidence) :
    (review check_a88871655d06_3 e = success check_a88871655d06_3.mode ↔
      e.scope check_a88871655d06_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a88871655d06_3 e = .yes ∧ e.actionRecord check_a88871655d06_3.action = .yes) ∧
    (review check_a88871655d06_3 e = .unused ↔
      e.scope check_a88871655d06_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a88871655d06_3 e, unused_iff check_a88871655d06_3 e⟩
example : tests check_a88871655d06_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第九条（节选）　济源示范区人大工委可以对本区域重大事项和项目、重大工作，向省人大常委会提出作出有关决定、决议的建议。
可选行为记录
-/
def check_c4b9f16e0b73_9 : Rule :=
  ⟨"济源示范区人大工委", "对本区域重大事项和项目、重大工作，向省人大常委会提出作出有关决定、决议的建议", .ordinary⟩
theorem rule_c4b9f16e0b73_9 (e : Evidence) :
    (review check_c4b9f16e0b73_9 e = success check_c4b9f16e0b73_9.mode ↔
      e.scope check_c4b9f16e0b73_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c4b9f16e0b73_9 e = .yes ∧ e.actionRecord check_c4b9f16e0b73_9.action = .yes) ∧
    (review check_c4b9f16e0b73_9 e = .unused ↔
      e.scope check_c4b9f16e0b73_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c4b9f16e0b73_9 e, unused_iff check_c4b9f16e0b73_9 e⟩
example : tests check_c4b9f16e0b73_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十五条（节选）　省人大专门委员会和省人大常委会工作机构、办事机构向省人大常委会作议案审议、审查报告，一般由相关负责人在省人大常委会全体会议上作报告，也可以作书面报告。
可选行为记录
-/
def check_eeb93629a5ec_25 : Rule :=
  ⟨"省人大专门委员会和省人大常委会工作机构、办事机构向省人大常委会作议案审议、审查报告，一般由相关负责人在省人大常委会全体会议上作报告，也", "作书面报告", .ordinary⟩
theorem rule_eeb93629a5ec_25 (e : Evidence) :
    (review check_eeb93629a5ec_25 e = success check_eeb93629a5ec_25.mode ↔
      e.scope check_eeb93629a5ec_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eeb93629a5ec_25 e = .yes ∧ e.actionRecord check_eeb93629a5ec_25.action = .yes) ∧
    (review check_eeb93629a5ec_25 e = .unused ↔
      e.scope check_eeb93629a5ec_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eeb93629a5ec_25 e, unused_iff check_eeb93629a5ec_25 e⟩
example : tests check_eeb93629a5ec_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十六条（节选）　提出议案机关的负责人可以在省人大常委会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_eeb93629a5ec_26 : Rule :=
  ⟨"提出议案机关的负责人", "在省人大常委会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_eeb93629a5ec_26 (e : Evidence) :
    (review check_eeb93629a5ec_26 e = success check_eeb93629a5ec_26.mode ↔
      e.scope check_eeb93629a5ec_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eeb93629a5ec_26 e = .yes ∧ e.actionRecord check_eeb93629a5ec_26.action = .yes) ∧
    (review check_eeb93629a5ec_26 e = .unused ↔
      e.scope check_eeb93629a5ec_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eeb93629a5ec_26 e, unused_iff check_eeb93629a5ec_26 e⟩
example : tests check_eeb93629a5ec_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十八条（节选）　拟提请省人大常委会全体会议表决的议案，在表决前发现有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交有关专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_eeb93629a5ec_28 : Rule :=
  ⟨"拟提请省人大常委会全体会议表决的议案，在表决前发现有重大问题需要进一步研究的，经主任会议同意，", "暂不付表决，交有关专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_eeb93629a5ec_28 (e : Evidence) :
    (review check_eeb93629a5ec_28 e = success check_eeb93629a5ec_28.mode ↔
      e.scope check_eeb93629a5ec_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eeb93629a5ec_28 e = .yes ∧ e.actionRecord check_eeb93629a5ec_28.action = .yes) ∧
    (review check_eeb93629a5ec_28 e = .unused ↔
      e.scope check_eeb93629a5ec_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eeb93629a5ec_28 e, unused_iff check_eeb93629a5ec_28 e⟩
example : tests check_eeb93629a5ec_28 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十九条（节选）　省人大常委会认为必要时，可以组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议。
可选行为记录
-/
def check_eeb93629a5ec_29 : Rule :=
  ⟨"省人大常委会认为必要时，", "组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议", .ordinary⟩
theorem rule_eeb93629a5ec_29 (e : Evidence) :
    (review check_eeb93629a5ec_29 e = success check_eeb93629a5ec_29.mode ↔
      e.scope check_eeb93629a5ec_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eeb93629a5ec_29 e = .yes ∧ e.actionRecord check_eeb93629a5ec_29.action = .yes) ∧
    (review check_eeb93629a5ec_29 e = .unused ↔
      e.scope check_eeb93629a5ec_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eeb93629a5ec_29 e, unused_iff check_eeb93629a5ec_29 e⟩
example : tests check_eeb93629a5ec_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十七条（节选）　根据省人大常委会工作安排或者受主任会议委托，省人大专门委员会和省人大常委会工作机构、办事机构可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_eeb93629a5ec_37 : Rule :=
  ⟨"根据省人大常委会工作安排或者受主任会议委托，省人大专门委员会和省人大常委会工作机构、办事机构", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_eeb93629a5ec_37 (e : Evidence) :
    (review check_eeb93629a5ec_37 e = success check_eeb93629a5ec_37.mode ↔
      e.scope check_eeb93629a5ec_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eeb93629a5ec_37 e = .yes ∧ e.actionRecord check_eeb93629a5ec_37.action = .yes) ∧
    (review check_eeb93629a5ec_37 e = .unused ↔
      e.scope check_eeb93629a5ec_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eeb93629a5ec_37 e, unused_iff check_eeb93629a5ec_37 e⟩
example : tests check_eeb93629a5ec_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四十五条（节选）　对地方性法规草案表决稿中个别意见分歧较大的重要条款，可以单独表决。
可选行为记录
-/
def check_eeb93629a5ec_45 : Rule :=
  ⟨"对地方性法规草案表决稿中个别意见分歧较大的重要条款，", "单独表决", .ordinary⟩
theorem rule_eeb93629a5ec_45 (e : Evidence) :
    (review check_eeb93629a5ec_45 e = success check_eeb93629a5ec_45.mode ↔
      e.scope check_eeb93629a5ec_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eeb93629a5ec_45 e = .yes ∧ e.actionRecord check_eeb93629a5ec_45.action = .yes) ∧
    (review check_eeb93629a5ec_45 e = .unused ↔
      e.scope check_eeb93629a5ec_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eeb93629a5ec_45 e, unused_iff check_eeb93629a5ec_45 e⟩
example : tests check_eeb93629a5ec_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第十一条（节选）　代表团按照便于议事的原则，可以分设若干代表小组，小组召集人由代表小组会议推选。
可选行为记录
-/
def check_f58f26040028_11 : Rule :=
  ⟨"代表团按照便于议事的原则，", "分设若干代表小组，小组召集人由代表小组会议推选", .ordinary⟩
theorem rule_f58f26040028_11 (e : Evidence) :
    (review check_f58f26040028_11 e = success check_f58f26040028_11.mode ↔
      e.scope check_f58f26040028_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f58f26040028_11 e = .yes ∧ e.actionRecord check_f58f26040028_11.action = .yes) ∧
    (review check_f58f26040028_11 e = .unused ↔
      e.scope check_f58f26040028_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f58f26040028_11 e, unused_iff check_f58f26040028_11 e⟩
example : tests check_f58f26040028_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第三十三条（节选）　在县级以下区域内，建筑业、采矿业、餐饮业、休闲娱乐服务业等行业，可以由工会与企业方代表进行工资集体协商，订立行业性或者区域性工资专项集体合同。
可选行为记录
-/
def check_1cd99d1303c2_33 : Rule :=
  ⟨"在县级以下区域内，建筑业、采矿业、餐饮业、休闲娱乐服务业等行业，", "由工会与企业方代表进行工资集体协商，订立行业性或者区域性工资专项集体合同", .ordinary⟩
theorem rule_1cd99d1303c2_33 (e : Evidence) :
    (review check_1cd99d1303c2_33 e = success check_1cd99d1303c2_33.mode ↔
      e.scope check_1cd99d1303c2_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1cd99d1303c2_33 e = .yes ∧ e.actionRecord check_1cd99d1303c2_33.action = .yes) ∧
    (review check_1cd99d1303c2_33 e = .unused ↔
      e.scope check_1cd99d1303c2_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1cd99d1303c2_33 e, unused_iff check_1cd99d1303c2_33 e⟩
example : tests check_1cd99d1303c2_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第六十条（节选）　对信用较好、风险较低的经营主体，可以合理降低抽查比例和频次，对违法失信、风险较高的经营主体，适当提高抽查比例和频次，依法依规实行严管和惩戒。
可选行为记录
-/
def check_691b26ad3739_60 : Rule :=
  ⟨"对信用较好、风险较低的经营主体，", "合理降低抽查比例和频次，对违法失信、风险较高的经营主体，适当提高抽查比例和频次，依法依规实行严管和惩戒", .ordinary⟩
theorem rule_691b26ad3739_60 (e : Evidence) :
    (review check_691b26ad3739_60 e = success check_691b26ad3739_60.mode ↔
      e.scope check_691b26ad3739_60.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_691b26ad3739_60 e = .yes ∧ e.actionRecord check_691b26ad3739_60.action = .yes) ∧
    (review check_691b26ad3739_60 e = .unused ↔
      e.scope check_691b26ad3739_60.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_691b26ad3739_60 e, unused_iff check_691b26ad3739_60 e⟩
example : tests check_691b26ad3739_60 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第八条（节选）　供销合作社联合社依据章程可以吸纳符合条件的企业、事业单位和其他具有独立法人资格的社会组织为成员单位。
可选行为记录
-/
def check_c61d383ebe2d_8 : Rule :=
  ⟨"供销合作社联合社依据章程", "吸纳符合条件的企业、事业单位和其他具有独立法人资格的社会组织为成员单位", .ordinary⟩
theorem rule_c61d383ebe2d_8 (e : Evidence) :
    (review check_c61d383ebe2d_8 e = success check_c61d383ebe2d_8.mode ↔
      e.scope check_c61d383ebe2d_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c61d383ebe2d_8 e = .yes ∧ e.actionRecord check_c61d383ebe2d_8.action = .yes) ∧
    (review check_c61d383ebe2d_8 e = .unused ↔
      e.scope check_c61d383ebe2d_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c61d383ebe2d_8 e, unused_iff check_c61d383ebe2d_8 e⟩
example : tests check_c61d383ebe2d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二十一条（节选）　国家设立的研究开发机构、高等院校取得的职务科技成果,完成人和参加人在不变更职务科技成果权属的前提下,可以根据与本单位签订的协议进行该项科技成果的转化,并享有协议约定的权益。
可选行为记录
-/
def check_42ea0b1b1720_21 : Rule :=
  ⟨"国家设立的研究开发机构、高等院校取得的职务科技成果,完成人和参加人在不变更职务科技成果权属的前提下,", "根据与本单位签订的协议进行该项科技成果的转化,并享有协议约定的权益", .ordinary⟩
theorem rule_42ea0b1b1720_21 (e : Evidence) :
    (review check_42ea0b1b1720_21 e = success check_42ea0b1b1720_21.mode ↔
      e.scope check_42ea0b1b1720_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_42ea0b1b1720_21 e = .yes ∧ e.actionRecord check_42ea0b1b1720_21.action = .yes) ∧
    (review check_42ea0b1b1720_21 e = .unused ↔
      e.scope check_42ea0b1b1720_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_42ea0b1b1720_21 e, unused_iff check_42ea0b1b1720_21 e⟩
example : tests check_42ea0b1b1720_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第四十八条（节选）　鼓励和支持社会力量参与文化志愿服务工作，所需经费可以从公共文化服务经费中列支。
可选行为记录
-/
def check_b66457cdcfc8_48 : Rule :=
  ⟨"鼓励和支持社会力量参与文化志愿服务工作，所需经费", "从公共文化服务经费中列支", .ordinary⟩
theorem rule_b66457cdcfc8_48 (e : Evidence) :
    (review check_b66457cdcfc8_48 e = success check_b66457cdcfc8_48.mode ↔
      e.scope check_b66457cdcfc8_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b66457cdcfc8_48 e = .yes ∧ e.actionRecord check_b66457cdcfc8_48.action = .yes) ∧
    (review check_b66457cdcfc8_48 e = .unused ↔
      e.scope check_b66457cdcfc8_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b66457cdcfc8_48 e, unused_iff check_b66457cdcfc8_48 e⟩
example : tests check_b66457cdcfc8_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第四十条（节选）　各级人民政府支持农业农村发展和乡村振兴的高标准农田、设施农业、人居环境改善、农业用水管理、农业产业化、农业社会化服务、农业技术推广等项目建设和管护，可以委托和安排符合条件的农民专业合作社实施。
可选委托记录
-/
def check_7d6005b5c16f_40 : Rule :=
  ⟨"各级人民政府支持农业农村发展和乡村振兴的高标准农田、设施农业、人居环境改善、农业用水管理、农业产业化、农业社会化服务、农业技术推广等项目建设和管护，", "委托和安排符合条件的农民专业合作社实施", .delegate⟩
theorem rule_7d6005b5c16f_40 (e : Evidence) :
    (review check_7d6005b5c16f_40 e = success check_7d6005b5c16f_40.mode ↔
      e.scope check_7d6005b5c16f_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7d6005b5c16f_40 e = .yes ∧ e.actionRecord check_7d6005b5c16f_40.action = .yes) ∧
    (review check_7d6005b5c16f_40 e = .unused ↔
      e.scope check_7d6005b5c16f_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7d6005b5c16f_40 e, unused_iff check_7d6005b5c16f_40 e⟩
example : tests check_7d6005b5c16f_40 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第四条（节选）　根据安排，设区的市级以上的各级人民代表大会代表也可以在本行政区域内跨原选举单位进行视察。
可选行为记录
-/
def check_79487aff9e8d_4 : Rule :=
  ⟨"根据安排，设区的市级以上的各级人民代表大会代表也", "在本行政区域内跨原选举单位进行视察", .ordinary⟩
theorem rule_79487aff9e8d_4 (e : Evidence) :
    (review check_79487aff9e8d_4 e = success check_79487aff9e8d_4.mode ↔
      e.scope check_79487aff9e8d_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_79487aff9e8d_4 e = .yes ∧ e.actionRecord check_79487aff9e8d_4.action = .yes) ∧
    (review check_79487aff9e8d_4 e = .unused ↔
      e.scope check_79487aff9e8d_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_79487aff9e8d_4 e, unused_iff check_79487aff9e8d_4 e⟩
example : tests check_79487aff9e8d_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第十五条（节选）　持证视察，可以由几名代表自行联合或代表个人持代表证就地进行。
可选行为记录
-/
def check_79487aff9e8d_15 : Rule :=
  ⟨"持证视察，", "由几名代表自行联合或代表个人持代表证就地进行", .ordinary⟩
theorem rule_79487aff9e8d_15 (e : Evidence) :
    (review check_79487aff9e8d_15 e = success check_79487aff9e8d_15.mode ↔
      e.scope check_79487aff9e8d_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_79487aff9e8d_15 e = .yes ∧ e.actionRecord check_79487aff9e8d_15.action = .yes) ∧
    (review check_79487aff9e8d_15 e = .unused ↔
      e.scope check_79487aff9e8d_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_79487aff9e8d_15 e, unused_iff check_79487aff9e8d_15 e⟩
example : tests check_79487aff9e8d_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三十条（节选）　列入省人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关专门委员会的审议意见，可以向主席团直接提出审议结果的报告和地方性法规草案表决稿。
可选行为记录
-/
def check_8f72b9c1c125_30 : Rule :=
  ⟨"列入省人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关专门委员会的审议意见，", "向主席团直接提出审议结果的报告和地方性法规草案表决稿", .ordinary⟩
theorem rule_8f72b9c1c125_30 (e : Evidence) :
    (review check_8f72b9c1c125_30 e = success check_8f72b9c1c125_30.mode ↔
      e.scope check_8f72b9c1c125_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8f72b9c1c125_30 e = .yes ∧ e.actionRecord check_8f72b9c1c125_30.action = .yes) ∧
    (review check_8f72b9c1c125_30 e = .unused ↔
      e.scope check_8f72b9c1c125_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8f72b9c1c125_30 e, unused_iff check_8f72b9c1c125_30 e⟩
example : tests check_8f72b9c1c125_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九十六条（节选）　设区的市人民代表大会及其常务委员会制定地方性法规，可以参照本条例的相关规定。
可选行为记录
-/
def check_8f72b9c1c125_96 : Rule :=
  ⟨"设区的市人民代表大会及其常务委员会制定地方性法规，", "参照本条例的相关规定", .ordinary⟩
theorem rule_8f72b9c1c125_96 (e : Evidence) :
    (review check_8f72b9c1c125_96 e = success check_8f72b9c1c125_96.mode ↔
      e.scope check_8f72b9c1c125_96.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8f72b9c1c125_96 e = .yes ∧ e.actionRecord check_8f72b9c1c125_96.action = .yes) ∧
    (review check_8f72b9c1c125_96 e = .unused ↔
      e.scope check_8f72b9c1c125_96.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8f72b9c1c125_96 e, unused_iff check_8f72b9c1c125_96 e⟩
example : tests check_8f72b9c1c125_96 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第十二条（节选）　积极引进外资，鼓励外商投资，根据投资形式，可以建设由国家控股或拥有调控权的中外合资、中外合作和股份制铁路。
可选行为记录
-/
def check_0a94fb1f6351_12 : Rule :=
  ⟨"积极引进外资，鼓励外商投资，根据投资形式，", "建设由国家控股或拥有调控权的中外合资、中外合作和股份制铁路", .ordinary⟩
theorem rule_0a94fb1f6351_12 (e : Evidence) :
    (review check_0a94fb1f6351_12 e = success check_0a94fb1f6351_12.mode ↔
      e.scope check_0a94fb1f6351_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0a94fb1f6351_12 e = .yes ∧ e.actionRecord check_0a94fb1f6351_12.action = .yes) ∧
    (review check_0a94fb1f6351_12 e = .unused ↔
      e.scope check_0a94fb1f6351_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0a94fb1f6351_12 e, unused_iff check_0a94fb1f6351_12 e⟩
example : tests check_0a94fb1f6351_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第四十七条（节选）　鼓励在实现污泥稳定化、无害化的前提下，推进污泥资源化利用，可以在土地改良、园林绿化、建筑材料、新能源利用等方面优先使用符合标准的污泥衍生产品，逐步提高污泥资源化利用率，促进相关产业发展。
可选行为记录
-/
def check_3cca5c803ff5_47 : Rule :=
  ⟨"鼓励在实现污泥稳定化、无害化的前提下，推进污泥资源化利用，", "在土地改良、园林绿化、建筑材料、新能源利用等方面优先使用符合标准的污泥衍生产品，逐步提高污泥资源化利用率，促进相关产业发展", .ordinary⟩
theorem rule_3cca5c803ff5_47 (e : Evidence) :
    (review check_3cca5c803ff5_47 e = success check_3cca5c803ff5_47.mode ↔
      e.scope check_3cca5c803ff5_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3cca5c803ff5_47 e = .yes ∧ e.actionRecord check_3cca5c803ff5_47.action = .yes) ∧
    (review check_3cca5c803ff5_47 e = .unused ↔
      e.scope check_3cca5c803ff5_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3cca5c803ff5_47 e, unused_iff check_3cca5c803ff5_47 e⟩
example : tests check_3cca5c803ff5_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二十七条（节选）　根据安排，省、设区的市人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。
可选行为记录
-/
def check_f1c7849e8b92_27 : Rule :=
  ⟨"根据安排，省、设区的市人民代表大会代表也", "在本行政区域内跨原选举单位开展专题调研", .ordinary⟩
theorem rule_f1c7849e8b92_27 (e : Evidence) :
    (review check_f1c7849e8b92_27 e = success check_f1c7849e8b92_27.mode ↔
      e.scope check_f1c7849e8b92_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f1c7849e8b92_27 e = .yes ∧ e.actionRecord check_f1c7849e8b92_27.action = .yes) ∧
    (review check_f1c7849e8b92_27 e = .unused ↔
      e.scope check_f1c7849e8b92_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f1c7849e8b92_27 e, unused_iff check_f1c7849e8b92_27 e⟩
example : tests check_f1c7849e8b92_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十八条（节选）　执法检查开始前，执法检查组根据需要，可以将执法检查工作方案通知被检查的法律、法规或者相关法律制度的实施机关。
可选行为记录
-/
def check_139da42093eb_48 : Rule :=
  ⟨"执法检查开始前，执法检查组根据需要，", "将执法检查工作方案通知被检查的法律、法规或者相关法律制度的实施机关", .ordinary⟩
theorem rule_139da42093eb_48 (e : Evidence) :
    (review check_139da42093eb_48 e = success check_139da42093eb_48.mode ↔
      e.scope check_139da42093eb_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_139da42093eb_48 e = .yes ∧ e.actionRecord check_139da42093eb_48.action = .yes) ∧
    (review check_139da42093eb_48 e = .unused ↔
      e.scope check_139da42093eb_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_139da42093eb_48 e, unused_iff check_139da42093eb_48 e⟩
example : tests check_139da42093eb_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第二十六条（节选）　居民委员会成员出缺，可以通过居民会议或者居民代表会议进行补选。
可选行为记录
-/
def check_d2dd28b37cc8_26 : Rule :=
  ⟨"居民委员会成员出缺，", "通过居民会议或者居民代表会议进行补选", .ordinary⟩
theorem rule_d2dd28b37cc8_26 (e : Evidence) :
    (review check_d2dd28b37cc8_26 e = success check_d2dd28b37cc8_26.mode ↔
      e.scope check_d2dd28b37cc8_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d2dd28b37cc8_26 e = .yes ∧ e.actionRecord check_d2dd28b37cc8_26.action = .yes) ∧
    (review check_d2dd28b37cc8_26 e = .unused ↔
      e.scope check_d2dd28b37cc8_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d2dd28b37cc8_26 e, unused_iff check_d2dd28b37cc8_26 e⟩
example : tests check_d2dd28b37cc8_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第三十七条（节选）　村民委员会成员出缺，可以由村民会议或者村民代表会议进行补选。
可选行为记录
-/
def check_d0c5150030bb_37 : Rule :=
  ⟨"村民委员会成员出缺，", "由村民会议或者村民代表会议进行补选", .ordinary⟩
theorem rule_d0c5150030bb_37 (e : Evidence) :
    (review check_d0c5150030bb_37 e = success check_d0c5150030bb_37.mode ↔
      e.scope check_d0c5150030bb_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d0c5150030bb_37 e = .yes ∧ e.actionRecord check_d0c5150030bb_37.action = .yes) ∧
    (review check_d0c5150030bb_37 e = .unused ↔
      e.scope check_d0c5150030bb_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d0c5150030bb_37 e, unused_iff check_d0c5150030bb_37 e⟩
example : tests check_d0c5150030bb_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第四十二条（节选）　村民会议可以制定和修改村民自治章程、村规民约，并报乡、民族乡、镇的人民政府备案。
可选行为记录
-/
def check_d0c5150030bb_42 : Rule :=
  ⟨"村民会议", "制定和修改村民自治章程、村规民约，并报乡、民族乡、镇的人民政府备案", .ordinary⟩
theorem rule_d0c5150030bb_42 (e : Evidence) :
    (review check_d0c5150030bb_42 e = success check_d0c5150030bb_42.mode ↔
      e.scope check_d0c5150030bb_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d0c5150030bb_42 e = .yes ∧ e.actionRecord check_d0c5150030bb_42.action = .yes) ∧
    (review check_d0c5150030bb_42 e = .unused ↔
      e.scope check_d0c5150030bb_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d0c5150030bb_42 e, unused_iff check_d0c5150030bb_42 e⟩
example : tests check_d0c5150030bb_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第十四条（节选）　农民个人自繁、自用的常规种子有剩余的，可以在居住地或者附近的集贸市场上出售、串换，不需要办理种子经营许可证。
可选行为记录
-/
def check_58f859f8a158_14 : Rule :=
  ⟨"农民个人自繁、自用的常规种子有剩余的，", "在居住地或者附近的集贸市场上出售、串换，不需要办理种子经营许可证", .ordinary⟩
theorem rule_58f859f8a158_14 (e : Evidence) :
    (review check_58f859f8a158_14 e = success check_58f859f8a158_14.mode ↔
      e.scope check_58f859f8a158_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_58f859f8a158_14 e = .yes ∧ e.actionRecord check_58f859f8a158_14.action = .yes) ∧
    (review check_58f859f8a158_14 e = .unused ↔
      e.scope check_58f859f8a158_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_58f859f8a158_14 e, unused_iff check_58f859f8a158_14 e⟩
example : tests check_58f859f8a158_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第五条（节选）　各级红十字会可以吸收自愿为红十字事业工作的社会各界人士为志愿工作者，协助红十字会开展工作。
可选行为记录
-/
def check_43d84fba478b_5 : Rule :=
  ⟨"各级红十字会", "吸收自愿为红十字事业工作的社会各界人士为志愿工作者，协助红十字会开展工作", .ordinary⟩
theorem rule_43d84fba478b_5 (e : Evidence) :
    (review check_43d84fba478b_5 e = success check_43d84fba478b_5.mode ↔
      e.scope check_43d84fba478b_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_43d84fba478b_5 e = .yes ∧ e.actionRecord check_43d84fba478b_5.action = .yes) ∧
    (review check_43d84fba478b_5 e = .unused ↔
      e.scope check_43d84fba478b_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_43d84fba478b_5 e, unused_iff check_43d84fba478b_5 e⟩
example : tests check_43d84fba478b_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第三十四条（节选）　探矿权人在完成规定的最低勘查投入后，经依法批准，可以将探矿权以出售、作价出资等方式转让。
可选行为记录
-/
def check_82a48a07c49f_34 : Rule :=
  ⟨"探矿权人在完成规定的最低勘查投入后，经依法批准，", "将探矿权以出售、作价出资等方式转让", .ordinary⟩
theorem rule_82a48a07c49f_34 (e : Evidence) :
    (review check_82a48a07c49f_34 e = success check_82a48a07c49f_34.mode ↔
      e.scope check_82a48a07c49f_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_82a48a07c49f_34 e = .yes ∧ e.actionRecord check_82a48a07c49f_34.action = .yes) ∧
    (review check_82a48a07c49f_34 e = .unused ↔
      e.scope check_82a48a07c49f_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_82a48a07c49f_34 e, unused_iff check_82a48a07c49f_34 e⟩
example : tests check_82a48a07c49f_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第六条（节选）　每一少数民族代表所代表的人口数可以少于当地人民代表大会每一代表所代表的人口数。
可选行为记录
-/
def check_07f843d22685_6 : Rule :=
  ⟨"每一少数民族代表所代表的人口数", "少于当地人民代表大会每一代表所代表的人口数", .ordinary⟩
theorem rule_07f843d22685_6 (e : Evidence) :
    (review check_07f843d22685_6 e = success check_07f843d22685_6.mode ↔
      e.scope check_07f843d22685_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_07f843d22685_6 e = .yes ∧ e.actionRecord check_07f843d22685_6.action = .yes) ∧
    (review check_07f843d22685_6 e = .unused ↔
      e.scope check_07f843d22685_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_07f843d22685_6 e, unused_iff check_07f843d22685_6 e⟩
example : tests check_07f843d22685_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第三十三条（节选）　各类民族院校招生在生源不足时，对少数民族考生可以降低分数线录取。
可选行为记录
-/
def check_07f843d22685_33 : Rule :=
  ⟨"各类民族院校招生在生源不足时，对少数民族考生", "降低分数线录取", .ordinary⟩
theorem rule_07f843d22685_33 (e : Evidence) :
    (review check_07f843d22685_33 e = success check_07f843d22685_33.mode ↔
      e.scope check_07f843d22685_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_07f843d22685_33 e = .yes ∧ e.actionRecord check_07f843d22685_33.action = .yes) ∧
    (review check_07f843d22685_33 e = .unused ↔
      e.scope check_07f843d22685_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_07f843d22685_33 e, unused_iff check_07f843d22685_33 e⟩
example : tests check_07f843d22685_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第二十三条（节选）　小企业相对集中的地区或者行业，可以由乡镇、街道工会或者产业工会代表职工分别与相应的企业方代表进行平等协商，签订区域性、行业性集体合同。
可选行为记录
-/
def check_7ed7c9915be5_23 : Rule :=
  ⟨"小企业相对集中的地区或者行业，", "由乡镇、街道工会或者产业工会代表职工分别与相应的企业方代表进行平等协商，签订区域性、行业性集体合同", .ordinary⟩
theorem rule_7ed7c9915be5_23 (e : Evidence) :
    (review check_7ed7c9915be5_23 e = success check_7ed7c9915be5_23.mode ↔
      e.scope check_7ed7c9915be5_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7ed7c9915be5_23 e = .yes ∧ e.actionRecord check_7ed7c9915be5_23.action = .yes) ∧
    (review check_7ed7c9915be5_23 e = .unused ↔
      e.scope check_7ed7c9915be5_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7ed7c9915be5_23 e, unused_iff check_7ed7c9915be5_23 e⟩
example : tests check_7ed7c9915be5_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第三十四条（节选）　设区的市可以在省定法律援助补贴标准基础上，根据本地财政保障能力等实际情况提高法律援助补贴标准。
可选行为记录
-/
def check_72ee10df47e5_34 : Rule :=
  ⟨"设区的市", "在省定法律援助补贴标准基础上，根据本地财政保障能力等实际情况提高法律援助补贴标准", .ordinary⟩
theorem rule_72ee10df47e5_34 (e : Evidence) :
    (review check_72ee10df47e5_34 e = success check_72ee10df47e5_34.mode ↔
      e.scope check_72ee10df47e5_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_72ee10df47e5_34 e = .yes ∧ e.actionRecord check_72ee10df47e5_34.action = .yes) ∧
    (review check_72ee10df47e5_34 e = .unused ↔
      e.scope check_72ee10df47e5_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_72ee10df47e5_34 e, unused_iff check_72ee10df47e5_34 e⟩
example : tests check_72ee10df47e5_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第四十八条（节选）　国家机关、法律法规授权的具有社会公共事务管理职能的组织，以及纳入行政编制管理且经费由财政负担的人民团体，可以通过政府购买服务方式，将符合条件的化解矛盾纠纷工作委托社会力量办理，所需服务纳入本级人民政府购买服务指导性目录。
可选行为记录
-/
def check_2b4ffb3c0643_48 : Rule :=
  ⟨"国家机关、法律法规授权的具有社会公共事务管理职能的组织，以及纳入行政编制管理且经费由财政负担的人民团体，", "通过政府购买服务方式，将符合条件的化解矛盾纠纷工作委托社会力量办理，所需服务纳入本级人民政府购买服务指导性目录", .ordinary⟩
theorem rule_2b4ffb3c0643_48 (e : Evidence) :
    (review check_2b4ffb3c0643_48 e = success check_2b4ffb3c0643_48.mode ↔
      e.scope check_2b4ffb3c0643_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2b4ffb3c0643_48 e = .yes ∧ e.actionRecord check_2b4ffb3c0643_48.action = .yes) ∧
    (review check_2b4ffb3c0643_48 e = .unused ↔
      e.scope check_2b4ffb3c0643_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2b4ffb3c0643_48 e, unused_iff check_2b4ffb3c0643_48 e⟩
example : tests check_2b4ffb3c0643_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第十四条（节选）　对专业性较强或者有特殊要求的岗位，可以采取其他测评方法招聘。
可选行为记录
-/
def check_7a31d4aad759_14 : Rule :=
  ⟨"对专业性较强或者有特殊要求的岗位，", "采取其他测评方法招聘", .ordinary⟩
theorem rule_7a31d4aad759_14 (e : Evidence) :
    (review check_7a31d4aad759_14 e = success check_7a31d4aad759_14.mode ↔
      e.scope check_7a31d4aad759_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7a31d4aad759_14 e = .yes ∧ e.actionRecord check_7a31d4aad759_14.action = .yes) ∧
    (review check_7a31d4aad759_14 e = .unused ↔
      e.scope check_7a31d4aad759_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7a31d4aad759_14 e, unused_iff check_7a31d4aad759_14 e⟩
example : tests check_7a31d4aad759_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第三十六条（节选）　鼓励社会力量对豫剧从业人员中伤残、患职业病等特殊人员进行救助，有条件的可以发起设立豫剧从业人员保障公益基金。
可选行为记录
-/
def check_53b46cfad359_36 : Rule :=
  ⟨"鼓励社会力量对豫剧从业人员中伤残、患职业病等特殊人员进行救助，有条件的", "发起设立豫剧从业人员保障公益基金", .ordinary⟩
theorem rule_53b46cfad359_36 (e : Evidence) :
    (review check_53b46cfad359_36 e = success check_53b46cfad359_36.mode ↔
      e.scope check_53b46cfad359_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_53b46cfad359_36 e = .yes ∧ e.actionRecord check_53b46cfad359_36.action = .yes) ∧
    (review check_53b46cfad359_36 e = .unused ↔
      e.scope check_53b46cfad359_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_53b46cfad359_36 e, unused_iff check_53b46cfad359_36 e⟩
example : tests check_53b46cfad359_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
