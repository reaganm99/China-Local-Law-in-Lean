import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第十四条（节选）　省人大常委会组成人员联系代表过程中，代表提出的建议、批评和意见以及代表参加省人大常委会组织的活动、列席省人大常委会会议期间参加代表座谈会时，提出的建议、批评和意见，省人大有关专门委员会、常委会办事机构和工作机构在征求代表意见后，可以协助代表形成符合规范要求的代表建议、批评和意见。
可选行为记录
-/
def check_94d34cf9a1e6_14 : Rule :=
  ⟨"省人大常委会组成人员联系代表过程中，代表提出的建议、批评和意见以及代表参加省人大常委会组织的活动、列席省人大常委会会议期间参加代表座谈会时，提出的建议、批评和意见，省人大有关专门委员会、常委会办事机构和工作机构在征求代表意见后，", "协助代表形成符合规范要求的代表建议、批评和意见", .ordinary⟩
theorem rule_94d34cf9a1e6_14 (e : Evidence) :
    (review check_94d34cf9a1e6_14 e = success check_94d34cf9a1e6_14.mode ↔
      e.scope check_94d34cf9a1e6_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_94d34cf9a1e6_14 e = .yes ∧ e.actionRecord check_94d34cf9a1e6_14.action = .yes) ∧
    (review check_94d34cf9a1e6_14 e = .unused ↔
      e.scope check_94d34cf9a1e6_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_94d34cf9a1e6_14 e, unused_iff check_94d34cf9a1e6_14 e⟩
example : tests check_94d34cf9a1e6_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第十一条（节选）　经主任或者主持会议的副主任确定，可以增加有关人员列席会议。
可选行为记录
-/
def check_896b435b3e96_11 : Rule :=
  ⟨"经主任或者主持会议的副主任确定，", "增加有关人员列席会议", .ordinary⟩
theorem rule_896b435b3e96_11 (e : Evidence) :
    (review check_896b435b3e96_11 e = success check_896b435b3e96_11.mode ↔
      e.scope check_896b435b3e96_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_896b435b3e96_11 e = .yes ∧ e.actionRecord check_896b435b3e96_11.action = .yes) ∧
    (review check_896b435b3e96_11 e = .unused ↔
      e.scope check_896b435b3e96_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_896b435b3e96_11 e, unused_iff check_896b435b3e96_11 e⟩
example : tests check_896b435b3e96_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十四条（节选）　提议案的机关的负责人，可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_f38deb8c9401_24 : Rule :=
  ⟨"提议案的机关的负责人，", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_f38deb8c9401_24 (e : Evidence) :
    (review check_f38deb8c9401_24 e = success check_f38deb8c9401_24.mode ↔
      e.scope check_f38deb8c9401_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f38deb8c9401_24 e = .yes ∧ e.actionRecord check_f38deb8c9401_24.action = .yes) ∧
    (review check_f38deb8c9401_24 e = .unused ↔
      e.scope check_f38deb8c9401_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f38deb8c9401_24 e, unused_iff check_f38deb8c9401_24 e⟩
example : tests check_f38deb8c9401_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十六条（节选）　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议决定，可以暂不付表决，交有关的专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_f38deb8c9401_26 : Rule :=
  ⟨"拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议决定，", "暂不付表决，交有关的专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_f38deb8c9401_26 (e : Evidence) :
    (review check_f38deb8c9401_26 e = success check_f38deb8c9401_26.mode ↔
      e.scope check_f38deb8c9401_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f38deb8c9401_26 e = .yes ∧ e.actionRecord check_f38deb8c9401_26.action = .yes) ∧
    (review check_f38deb8c9401_26 e = .unused ↔
      e.scope check_f38deb8c9401_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f38deb8c9401_26 e, unused_iff check_f38deb8c9401_26 e⟩
example : tests check_f38deb8c9401_26 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十九条（节选）　专项工作报告由省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人向常务委员会报告，省人民政府也可以委托有关部门主要负责人向常务委员会报告。
可选委托记录
-/
def check_f38deb8c9401_29 : Rule :=
  ⟨"专项工作报告由省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人向常务委员会报告，省人民政府也", "委托有关部门主要负责人向常务委员会报告", .delegate⟩
theorem rule_f38deb8c9401_29 (e : Evidence) :
    (review check_f38deb8c9401_29 e = success check_f38deb8c9401_29.mode ↔
      e.scope check_f38deb8c9401_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f38deb8c9401_29 e = .yes ∧ e.actionRecord check_f38deb8c9401_29.action = .yes) ∧
    (review check_f38deb8c9401_29 e = .unused ↔
      e.scope check_f38deb8c9401_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f38deb8c9401_29 e, unused_iff check_f38deb8c9401_29 e⟩
example : tests check_f38deb8c9401_29 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三十四条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_f38deb8c9401_34 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_f38deb8c9401_34 (e : Evidence) :
    (review check_f38deb8c9401_34 e = success check_f38deb8c9401_34.mode ↔
      e.scope check_f38deb8c9401_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f38deb8c9401_34 e = .yes ∧ e.actionRecord check_f38deb8c9401_34.action = .yes) ∧
    (review check_f38deb8c9401_34 e = .unused ↔
      e.scope check_f38deb8c9401_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f38deb8c9401_34 e, unused_iff check_f38deb8c9401_34 e⟩
example : tests check_f38deb8c9401_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四十三条（节选）　全国人民代表大会的代表人选，由各政党、各人民团体联合或者单独推荐，也可以由代表十人以上联名推荐。
可选行为记录
-/
def check_d63fdf5fb53d_43 : Rule :=
  ⟨"全国人民代表大会的代表人选，由各政党、各人民团体联合或者单独推荐，也", "由代表十人以上联名推荐", .ordinary⟩
theorem rule_d63fdf5fb53d_43 (e : Evidence) :
    (review check_d63fdf5fb53d_43 e = success check_d63fdf5fb53d_43.mode ↔
      e.scope check_d63fdf5fb53d_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d63fdf5fb53d_43 e = .yes ∧ e.actionRecord check_d63fdf5fb53d_43.action = .yes) ∧
    (review check_d63fdf5fb53d_43 e = .unused ↔
      e.scope check_d63fdf5fb53d_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d63fdf5fb53d_43 e, unused_iff check_d63fdf5fb53d_43 e⟩
example : tests check_d63fdf5fb53d_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第四十五条（节选）　科技成果完成单位可以采取收益分成、股权、股票期权等方式，按照约定或者规定对职务科技成果完成人以及对实施转化做出重要贡献的人员或者团队给予奖励和报酬。
可选行为记录
-/
def check_4624ad00a18e_45 : Rule :=
  ⟨"科技成果完成单位", "采取收益分成、股权、股票期权等方式，按照约定或者规定对职务科技成果完成人以及对实施转化做出重要贡献的人员或者团队给予奖励和报酬", .ordinary⟩
theorem rule_4624ad00a18e_45 (e : Evidence) :
    (review check_4624ad00a18e_45 e = success check_4624ad00a18e_45.mode ↔
      e.scope check_4624ad00a18e_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4624ad00a18e_45 e = .yes ∧ e.actionRecord check_4624ad00a18e_45.action = .yes) ∧
    (review check_4624ad00a18e_45 e = .unused ↔
      e.scope check_4624ad00a18e_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4624ad00a18e_45 e, unused_iff check_4624ad00a18e_45 e⟩
example : tests check_4624ad00a18e_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第二十二条（节选）　当事人申请办理公证，可以向住所地、经常居住地、行为地或者事实发生地的公证机构提出。
可选行为记录
-/
def check_250f28f7f8c9_22 : Rule :=
  ⟨"当事人申请办理公证，", "向住所地、经常居住地、行为地或者事实发生地的公证机构提出", .ordinary⟩
theorem rule_250f28f7f8c9_22 (e : Evidence) :
    (review check_250f28f7f8c9_22 e = success check_250f28f7f8c9_22.mode ↔
      e.scope check_250f28f7f8c9_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_250f28f7f8c9_22 e = .yes ∧ e.actionRecord check_250f28f7f8c9_22.action = .yes) ∧
    (review check_250f28f7f8c9_22 e = .unused ↔
      e.scope check_250f28f7f8c9_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_250f28f7f8c9_22 e, unused_iff check_250f28f7f8c9_22 e⟩
example : tests check_250f28f7f8c9_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第二十三条（节选）　转包和转让，可以有偿进行。
可选行为记录
-/
def check_4d9ebb1a4ac5_23 : Rule :=
  ⟨"转包和转让，", "有偿进行", .ordinary⟩
theorem rule_4d9ebb1a4ac5_23 (e : Evidence) :
    (review check_4d9ebb1a4ac5_23 e = success check_4d9ebb1a4ac5_23.mode ↔
      e.scope check_4d9ebb1a4ac5_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4d9ebb1a4ac5_23 e = .yes ∧ e.actionRecord check_4d9ebb1a4ac5_23.action = .yes) ∧
    (review check_4d9ebb1a4ac5_23 e = .unused ↔
      e.scope check_4d9ebb1a4ac5_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4d9ebb1a4ac5_23 e, unused_iff check_4d9ebb1a4ac5_23 e⟩
example : tests check_4d9ebb1a4ac5_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第三十二条（节选）　农民专业合作社可以独立申报、承担有关的农业和农村经济建设项目。
可选行为记录
-/
def check_9b3e29d2d188_32 : Rule :=
  ⟨"农民专业合作社", "独立申报、承担有关的农业和农村经济建设项目", .ordinary⟩
theorem rule_9b3e29d2d188_32 (e : Evidence) :
    (review check_9b3e29d2d188_32 e = success check_9b3e29d2d188_32.mode ↔
      e.scope check_9b3e29d2d188_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9b3e29d2d188_32 e = .yes ∧ e.actionRecord check_9b3e29d2d188_32.action = .yes) ∧
    (review check_9b3e29d2d188_32 e = .unused ↔
      e.scope check_9b3e29d2d188_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9b3e29d2d188_32 e, unused_iff check_9b3e29d2d188_32 e⟩
example : tests check_9b3e29d2d188_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第三十五条（节选）　在集体合同规定的期限内，经双方协商一致，可以对集体合同进行修订。
可选行为记录
-/
def check_3d8c3a79e706_35 : Rule :=
  ⟨"在集体合同规定的期限内，经双方协商一致，", "对集体合同进行修订", .ordinary⟩
theorem rule_3d8c3a79e706_35 (e : Evidence) :
    (review check_3d8c3a79e706_35 e = success check_3d8c3a79e706_35.mode ↔
      e.scope check_3d8c3a79e706_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3d8c3a79e706_35 e = .yes ∧ e.actionRecord check_3d8c3a79e706_35.action = .yes) ∧
    (review check_3d8c3a79e706_35 e = .unused ↔
      e.scope check_3d8c3a79e706_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3d8c3a79e706_35 e, unused_iff check_3d8c3a79e706_35 e⟩
example : tests check_3d8c3a79e706_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第十三条（节选）　自治州、自治县可以出版国家通用语言文字和当地通用的少数民族语言文字两种版本的地方志书。
可选行为记录
-/
def check_c89f8631037f_13 : Rule :=
  ⟨"自治州、自治县", "出版国家通用语言文字和当地通用的少数民族语言文字两种版本的地方志书", .ordinary⟩
theorem rule_c89f8631037f_13 (e : Evidence) :
    (review check_c89f8631037f_13 e = success check_c89f8631037f_13.mode ↔
      e.scope check_c89f8631037f_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c89f8631037f_13 e = .yes ∧ e.actionRecord check_c89f8631037f_13.action = .yes) ∧
    (review check_c89f8631037f_13 e = .unused ↔
      e.scope check_c89f8631037f_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c89f8631037f_13 e, unused_iff check_c89f8631037f_13 e⟩
example : tests check_c89f8631037f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第五十条（节选）　省人民政府地方金融监督管理部门可以依据法律、行政法规、中央金融管理部门监督管理规则以及本条例规定，就各类地方金融组织的监督管理、重大金融风险判定标准等制定实施细则。
可选行为记录
-/
def check_3654ed5b08b4_50 : Rule :=
  ⟨"省人民政府地方金融监督管理部门", "依据法律、行政法规、中央金融管理部门监督管理规则以及本条例规定，就各类地方金融组织的监督管理、重大金融风险判定标准等制定实施细则", .ordinary⟩
theorem rule_3654ed5b08b4_50 (e : Evidence) :
    (review check_3654ed5b08b4_50 e = success check_3654ed5b08b4_50.mode ↔
      e.scope check_3654ed5b08b4_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3654ed5b08b4_50 e = .yes ∧ e.actionRecord check_3654ed5b08b4_50.action = .yes) ∧
    (review check_3654ed5b08b4_50 e = .unused ↔
      e.scope check_3654ed5b08b4_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3654ed5b08b4_50 e, unused_iff check_3654ed5b08b4_50 e⟩
example : tests check_3654ed5b08b4_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二十五条（节选）　承租人在租赁期限内，征得出租人同意，可以将承租房屋的全部或部分转租给他人。
可选行为记录
-/
def check_3c433f1e91c9_25 : Rule :=
  ⟨"承租人在租赁期限内，征得出租人同意，", "将承租房屋的全部或部分转租给他人", .ordinary⟩
theorem rule_3c433f1e91c9_25 (e : Evidence) :
    (review check_3c433f1e91c9_25 e = success check_3c433f1e91c9_25.mode ↔
      e.scope check_3c433f1e91c9_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3c433f1e91c9_25 e = .yes ∧ e.actionRecord check_3c433f1e91c9_25.action = .yes) ∧
    (review check_3c433f1e91c9_25 e = .unused ↔
      e.scope check_3c433f1e91c9_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3c433f1e91c9_25 e, unused_iff check_3c433f1e91c9_25 e⟩
example : tests check_3c433f1e91c9_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第十八条（节选）　行业协会、商会和消费者协会等，可以在相关领域依法建立具备本行业、本专业特点的调解组织，对本行业、本专业内的民商事纠纷进行调解。
可选行为记录
-/
def check_7e9aa5386f95_18 : Rule :=
  ⟨"行业协会、商会和消费者协会等，", "在相关领域依法建立具备本行业、本专业特点的调解组织，对本行业、本专业内的民商事纠纷进行调解", .ordinary⟩
theorem rule_7e9aa5386f95_18 (e : Evidence) :
    (review check_7e9aa5386f95_18 e = success check_7e9aa5386f95_18.mode ↔
      e.scope check_7e9aa5386f95_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7e9aa5386f95_18 e = .yes ∧ e.actionRecord check_7e9aa5386f95_18.action = .yes) ∧
    (review check_7e9aa5386f95_18 e = .unused ↔
      e.scope check_7e9aa5386f95_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7e9aa5386f95_18 e, unused_iff check_7e9aa5386f95_18 e⟩
example : tests check_7e9aa5386f95_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十七条（节选）　具备政府购买服务条件的纠纷化解主体，可以将适合的纠纷化解工作委托社会力量办理并纳入本级人民政府购买服务指导性目录。
可选行为记录
-/
def check_7e9aa5386f95_47 : Rule :=
  ⟨"具备政府购买服务条件的纠纷化解主体，", "将适合的纠纷化解工作委托社会力量办理并纳入本级人民政府购买服务指导性目录", .ordinary⟩
theorem rule_7e9aa5386f95_47 (e : Evidence) :
    (review check_7e9aa5386f95_47 e = success check_7e9aa5386f95_47.mode ↔
      e.scope check_7e9aa5386f95_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7e9aa5386f95_47 e = .yes ∧ e.actionRecord check_7e9aa5386f95_47.action = .yes) ∧
    (review check_7e9aa5386f95_47 e = .unused ↔
      e.scope check_7e9aa5386f95_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7e9aa5386f95_47 e, unused_iff check_7e9aa5386f95_47 e⟩
example : tests check_7e9aa5386f95_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第三十六条（节选）　在保障国家秘密、国家安全、社会公共利益、个人隐私、商业秘密和数据安全的前提下，省人民政府可以探索建立公共数据授权运营机制，明确授权条件、授权范围、运营模式、运营期限、收益分配办法和安全管理责任，授权符合规定条件的法人或者其他组织运营公共数据。
可选行为记录
-/
def check_d64efb7df639_36 : Rule :=
  ⟨"在保障国家秘密、国家安全、社会公共利益、个人隐私、商业秘密和数据安全的前提下，省人民政府", "探索建立公共数据授权运营机制，明确授权条件、授权范围、运营模式、运营期限、收益分配办法和安全管理责任，授权符合规定条件的法人或者其他组织运营公共数据", .ordinary⟩
theorem rule_d64efb7df639_36 (e : Evidence) :
    (review check_d64efb7df639_36 e = success check_d64efb7df639_36.mode ↔
      e.scope check_d64efb7df639_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d64efb7df639_36 e = .yes ∧ e.actionRecord check_d64efb7df639_36.action = .yes) ∧
    (review check_d64efb7df639_36 e = .unused ↔
      e.scope check_d64efb7df639_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d64efb7df639_36 e, unused_iff check_d64efb7df639_36 e⟩
example : tests check_d64efb7df639_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第十三条（节选）　专项工作报告由人民政府、人民法院或者人民检察院的负责人向本级人民代表大会常务委员会报告，人民政府也可以委托有关部门负责人向本级人民代表大会常务委员会报告。
可选委托记录
-/
def check_8c311be551e7_13 : Rule :=
  ⟨"专项工作报告由人民政府、人民法院或者人民检察院的负责人向本级人民代表大会常务委员会报告，人民政府也", "委托有关部门负责人向本级人民代表大会常务委员会报告", .delegate⟩
theorem rule_8c311be551e7_13 (e : Evidence) :
    (review check_8c311be551e7_13 e = success check_8c311be551e7_13.mode ↔
      e.scope check_8c311be551e7_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c311be551e7_13 e = .yes ∧ e.actionRecord check_8c311be551e7_13.action = .yes) ∧
    (review check_8c311be551e7_13 e = .unused ↔
      e.scope check_8c311be551e7_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c311be551e7_13 e, unused_iff check_8c311be551e7_13 e⟩
example : tests check_8c311be551e7_13 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第十条（节选）　居民委员会成员候选人的提名，由有选举权的居民十人以上联名提出，或者由户代表五人以上联名提出，也可以由居民小组选举的代表二人以上联名提出。
可选行为记录
-/
def check_7c539404dc9a_10 : Rule :=
  ⟨"居民委员会成员候选人的提名，由有选举权的居民十人以上联名提出，或者由户代表五人以上联名提出，也", "由居民小组选举的代表二人以上联名提出", .ordinary⟩
theorem rule_7c539404dc9a_10 (e : Evidence) :
    (review check_7c539404dc9a_10 e = success check_7c539404dc9a_10.mode ↔
      e.scope check_7c539404dc9a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7c539404dc9a_10 e = .yes ∧ e.actionRecord check_7c539404dc9a_10.action = .yes) ∧
    (review check_7c539404dc9a_10 e = .unused ↔
      e.scope check_7c539404dc9a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7c539404dc9a_10 e, unused_iff check_7c539404dc9a_10 e⟩
example : tests check_7c539404dc9a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第十一条（节选）　居民委员会主任、副主任的候选人均应比应选人数多一人，委员候选人一般比应选人数多一至二人，候选人数与应选人数相等时，也可以实行等额选举。
可选行为记录
-/
def check_7c539404dc9a_11 : Rule :=
  ⟨"居民委员会主任、副主任的候选人均应比应选人数多一人，委员候选人一般比应选人数多一至二人，候选人数与应选人数相等时，也", "实行等额选举", .ordinary⟩
theorem rule_7c539404dc9a_11 (e : Evidence) :
    (review check_7c539404dc9a_11 e = success check_7c539404dc9a_11.mode ↔
      e.scope check_7c539404dc9a_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7c539404dc9a_11 e = .yes ∧ e.actionRecord check_7c539404dc9a_11.action = .yes) ∧
    (review check_7c539404dc9a_11 e = .unused ↔
      e.scope check_7c539404dc9a_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7c539404dc9a_11 e, unused_iff check_7c539404dc9a_11 e⟩
example : tests check_7c539404dc9a_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第六十四条（节选）　人行道被占用或者有障碍无法通行时，行人可以在受阻路段借用相邻的车行道通行，并在通过被占用或者障碍路段后迅速返回人行道。
可选行为记录
-/
def check_cf489207f45e_64 : Rule :=
  ⟨"人行道被占用或者有障碍无法通行时，行人", "在受阻路段借用相邻的车行道通行，并在通过被占用或者障碍路段后迅速返回人行道", .ordinary⟩
theorem rule_cf489207f45e_64 (e : Evidence) :
    (review check_cf489207f45e_64 e = success check_cf489207f45e_64.mode ↔
      e.scope check_cf489207f45e_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cf489207f45e_64 e = .yes ∧ e.actionRecord check_cf489207f45e_64.action = .yes) ∧
    (review check_cf489207f45e_64 e = .unused ↔
      e.scope check_cf489207f45e_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cf489207f45e_64 e, unused_iff check_cf489207f45e_64 e⟩
example : tests check_cf489207f45e_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第四十一条（节选）　在法定劳动年龄内，有劳动能力，有就业要求，处于无业状态的城镇常住人员，可以到常住地的公共就业服务机构进行失业登记。
可选行为记录
-/
def check_e90f7417c287_41 : Rule :=
  ⟨"在法定劳动年龄内，有劳动能力，有就业要求，处于无业状态的城镇常住人员，", "到常住地的公共就业服务机构进行失业登记", .ordinary⟩
theorem rule_e90f7417c287_41 (e : Evidence) :
    (review check_e90f7417c287_41 e = success check_e90f7417c287_41.mode ↔
      e.scope check_e90f7417c287_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e90f7417c287_41 e = .yes ∧ e.actionRecord check_e90f7417c287_41.action = .yes) ∧
    (review check_e90f7417c287_41 e = .unused ↔
      e.scope check_e90f7417c287_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e90f7417c287_41 e, unused_iff check_e90f7417c287_41 e⟩
example : tests check_e90f7417c287_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第九条（节选）　散居的少数民族应选当地人民代表大会的代表，每一代表所代表的散居少数民族人口数可以少于当地人民代表大会每一代表所代表的人口数。
可选行为记录
-/
def check_510bd08061f5_9 : Rule :=
  ⟨"散居的少数民族应选当地人民代表大会的代表，每一代表所代表的散居少数民族人口数", "少于当地人民代表大会每一代表所代表的人口数", .ordinary⟩
theorem rule_510bd08061f5_9 (e : Evidence) :
    (review check_510bd08061f5_9 e = success check_510bd08061f5_9.mode ↔
      e.scope check_510bd08061f5_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_510bd08061f5_9 e = .yes ∧ e.actionRecord check_510bd08061f5_9.action = .yes) ∧
    (review check_510bd08061f5_9 e = .unused ↔
      e.scope check_510bd08061f5_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_510bd08061f5_9 e, unused_iff check_510bd08061f5_9 e⟩
example : tests check_510bd08061f5_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第十三条（节选）　村屯建设规划的主要内容，可以根据本地区经济发展水平，参照集镇建设规划的编制内容，主要对住宅和供水、供电、道路、绿化、环境卫生以及生产配套设施作出具体安排。
可选行为记录
-/
def check_19385eb33238_13 : Rule :=
  ⟨"村屯建设规划的主要内容，", "根据本地区经济发展水平，参照集镇建设规划的编制内容，主要对住宅和供水、供电、道路、绿化、环境卫生以及生产配套设施作出具体安排", .ordinary⟩
theorem rule_19385eb33238_13 (e : Evidence) :
    (review check_19385eb33238_13 e = success check_19385eb33238_13.mode ↔
      e.scope check_19385eb33238_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_19385eb33238_13 e = .yes ∧ e.actionRecord check_19385eb33238_13.action = .yes) ∧
    (review check_19385eb33238_13 e = .unused ↔
      e.scope check_19385eb33238_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_19385eb33238_13 e, unused_iff check_19385eb33238_13 e⟩
example : tests check_19385eb33238_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第四条（节选）　保护局可以在与保护区相关的县、市或重点区域设立保护站。
可选行为记录
-/
def check_bed2be018281_4 : Rule :=
  ⟨"保护局", "在与保护区相关的县、市或重点区域设立保护站", .ordinary⟩
theorem rule_bed2be018281_4 (e : Evidence) :
    (review check_bed2be018281_4 e = success check_bed2be018281_4.mode ↔
      e.scope check_bed2be018281_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bed2be018281_4 e = .yes ∧ e.actionRecord check_bed2be018281_4.action = .yes) ∧
    (review check_bed2be018281_4 e = .unused ↔
      e.scope check_bed2be018281_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bed2be018281_4 e, unused_iff check_bed2be018281_4 e⟩
example : tests check_bed2be018281_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第七条（节选）　工商业联合会可以通过组织行业协会商会、民营经济组织对政府部门服务民营经济发展情况进行评议等方式，对促进民营经济发展工作进行社会监督。
可选行为记录
-/
def check_18a634f3a76b_7 : Rule :=
  ⟨"工商业联合会", "通过组织行业协会商会、民营经济组织对政府部门服务民营经济发展情况进行评议等方式，对促进民营经济发展工作进行社会监督", .ordinary⟩
theorem rule_18a634f3a76b_7 (e : Evidence) :
    (review check_18a634f3a76b_7 e = success check_18a634f3a76b_7.mode ↔
      e.scope check_18a634f3a76b_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_18a634f3a76b_7 e = .yes ∧ e.actionRecord check_18a634f3a76b_7.action = .yes) ∧
    (review check_18a634f3a76b_7 e = .unused ↔
      e.scope check_18a634f3a76b_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_18a634f3a76b_7 e, unused_iff check_18a634f3a76b_7 e⟩
example : tests check_18a634f3a76b_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第五十条（节选）　业主大会和业主委员会的工作经费、业主委员会成员的工作津贴，经业主大会决定，由全体业主分摊，也可以从业主共有部分经营所得收益中列支。
可选行为记录
-/
def check_98bb4f2a7df6_50 : Rule :=
  ⟨"业主大会和业主委员会的工作经费、业主委员会成员的工作津贴，经业主大会决定，由全体业主分摊，也", "从业主共有部分经营所得收益中列支", .ordinary⟩
theorem rule_98bb4f2a7df6_50 (e : Evidence) :
    (review check_98bb4f2a7df6_50 e = success check_98bb4f2a7df6_50.mode ↔
      e.scope check_98bb4f2a7df6_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98bb4f2a7df6_50 e = .yes ∧ e.actionRecord check_98bb4f2a7df6_50.action = .yes) ∧
    (review check_98bb4f2a7df6_50 e = .unused ↔
      e.scope check_98bb4f2a7df6_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98bb4f2a7df6_50 e, unused_iff check_98bb4f2a7df6_50 e⟩
example : tests check_98bb4f2a7df6_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第二十一条（节选）　学校以及教师、学生拥有知识产权的技术开发、产品设计等成果，可以依法依规在企业作价入股。
可选行为记录
-/
def check_0cf2fb8e93ea_21 : Rule :=
  ⟨"学校以及教师、学生拥有知识产权的技术开发、产品设计等成果，", "依法依规在企业作价入股", .ordinary⟩
theorem rule_0cf2fb8e93ea_21 (e : Evidence) :
    (review check_0cf2fb8e93ea_21 e = success check_0cf2fb8e93ea_21.mode ↔
      e.scope check_0cf2fb8e93ea_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0cf2fb8e93ea_21 e = .yes ∧ e.actionRecord check_0cf2fb8e93ea_21.action = .yes) ∧
    (review check_0cf2fb8e93ea_21 e = .unused ↔
      e.scope check_0cf2fb8e93ea_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0cf2fb8e93ea_21 e, unused_iff check_0cf2fb8e93ea_21 e⟩
example : tests check_0cf2fb8e93ea_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第十八条（节选）　取得食品登记证或者备案卡的食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营者，可以通过第三方平台或者自建网站经营食品，并遵守网络食品经营的相关规定。
可选行为记录
-/
def check_3ca79ad0afe8_18 : Rule :=
  ⟨"取得食品登记证或者备案卡的食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营者，", "通过第三方平台或者自建网站经营食品，并遵守网络食品经营的相关规定", .ordinary⟩
theorem rule_3ca79ad0afe8_18 (e : Evidence) :
    (review check_3ca79ad0afe8_18 e = success check_3ca79ad0afe8_18.mode ↔
      e.scope check_3ca79ad0afe8_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3ca79ad0afe8_18 e = .yes ∧ e.actionRecord check_3ca79ad0afe8_18.action = .yes) ∧
    (review check_3ca79ad0afe8_18 e = .unused ↔
      e.scope check_3ca79ad0afe8_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3ca79ad0afe8_18 e, unused_iff check_3ca79ad0afe8_18 e⟩
example : tests check_3ca79ad0afe8_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第十八条（节选）　根据文物保护工作的需要，保护范围内农民集体所有的土地可以依法征收为国有土地。
可选行为记录
-/
def check_37f9f0266aea_18 : Rule :=
  ⟨"根据文物保护工作的需要，保护范围内农民集体所有的土地", "依法征收为国有土地", .ordinary⟩
theorem rule_37f9f0266aea_18 (e : Evidence) :
    (review check_37f9f0266aea_18 e = success check_37f9f0266aea_18.mode ↔
      e.scope check_37f9f0266aea_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_37f9f0266aea_18 e = .yes ∧ e.actionRecord check_37f9f0266aea_18.action = .yes) ∧
    (review check_37f9f0266aea_18 e = .unused ↔
      e.scope check_37f9f0266aea_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_37f9f0266aea_18 e, unused_iff check_37f9f0266aea_18 e⟩
example : tests check_37f9f0266aea_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十八条（节选）　合作区可以根据国家和省政府的规定，结合合作区的情况，制定适用于合作区的优惠政策。
可选行为记录
-/
def check_5f28983519d0_18 : Rule :=
  ⟨"合作区", "根据国家和省政府的规定，结合合作区的情况，制定适用于合作区的优惠政策", .ordinary⟩
theorem rule_5f28983519d0_18 (e : Evidence) :
    (review check_5f28983519d0_18 e = success check_5f28983519d0_18.mode ↔
      e.scope check_5f28983519d0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5f28983519d0_18 e = .yes ∧ e.actionRecord check_5f28983519d0_18.action = .yes) ∧
    (review check_5f28983519d0_18 e = .unused ↔
      e.scope check_5f28983519d0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5f28983519d0_18 e, unused_iff check_5f28983519d0_18 e⟩
example : tests check_5f28983519d0_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
