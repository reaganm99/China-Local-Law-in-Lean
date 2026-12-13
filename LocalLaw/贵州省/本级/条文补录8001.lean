import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第四十条（节选）　除法律法规另有规定外，中小企业有关行业组织应当坚持入会自愿、退会自由的原则，不得强制或者变相强制中小企业入会、阻碍退会，不得以政府名义或者以政府委托事项等为由擅自设立收费项目、提高收费标准。
另有规定例外核对
-/
def check_65b7053ef4fc_40 : Rule :=
  ⟨"除", "法律法规另有规定", "外，中小企业有关行业组织应当坚持入会自愿、退会自由的原则，不得强制或者变相强制中小企业入会、阻碍退会，不得以政府名义或者以政府委托事项等为由擅自设立收费项目、提高收费标准", .law, [.regulation], false⟩
theorem rule_65b7053ef4fc_40 (e : Evidence) :
    review check_65b7053ef4fc_40 e = branch check_65b7053ef4fc_40 ↔ matched check_65b7053ef4fc_40 e :=
  branch_iff check_65b7053ef4fc_40 e
example : tests check_65b7053ef4fc_40 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十条（节选）　议案文本和说明等有关资料应当在会议举行20日前送交常务委员会，法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_8e9648ee3ad4_20 : Rule :=
  ⟨"议案文本和说明等有关资料应当在会议举行20日前送交常务委员会，", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_8e9648ee3ad4_20 (e : Evidence) :
    review check_8e9648ee3ad4_20 e = branch check_8e9648ee3ad4_20 ↔ matched check_8e9648ee3ad4_20 e :=
  branch_iff check_8e9648ee3ad4_20 e
example : tests check_8e9648ee3ad4_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第四十八条（节选）　行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_dfdc5c01499e_48 : Rule :=
  ⟨"行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_dfdc5c01499e_48 (e : Evidence) :
    review check_dfdc5c01499e_48 e = branch check_dfdc5c01499e_48 ↔ matched check_dfdc5c01499e_48 e :=
  branch_iff check_dfdc5c01499e_48 e
example : tests check_dfdc5c01499e_48 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第六十五条（节选）　采取普遍停产、停业等措施的，应当提前书面通知市场主体或者向社会公告，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_dfdc5c01499e_65 : Rule :=
  ⟨"采取普遍停产、停业等措施的，应当提前书面通知市场主体或者向社会公告，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_dfdc5c01499e_65 (e : Evidence) :
    review check_dfdc5c01499e_65 e = branch check_dfdc5c01499e_65 ↔ matched check_dfdc5c01499e_65 e :=
  branch_iff check_dfdc5c01499e_65 e
example : tests check_dfdc5c01499e_65 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第十五条（节选）　财政资金设立的研究开发机构、高等院校可以自主转化其职务科技成果，不再审批或者备案，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_cbe903034ad2_15 : Rule :=
  ⟨"财政资金设立的研究开发机构、高等院校可以自主转化其职务科技成果，不再审批或者备案，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_cbe903034ad2_15 (e : Evidence) :
    review check_cbe903034ad2_15 e = branch check_cbe903034ad2_15 ↔ matched check_cbe903034ad2_15 e :=
  branch_iff check_cbe903034ad2_15 e
example : tests check_cbe903034ad2_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第十九条（节选）　公共机构以及公共服务场所应当按照国家和省有关规定，开放所属建筑物以及附属设施用于支持信息基础设施建设，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ab2b47c563df_19 : Rule :=
  ⟨"公共机构以及公共服务场所应当按照国家和省有关规定，开放所属建筑物以及附属设施用于支持信息基础设施建设，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ab2b47c563df_19 (e : Evidence) :
    review check_ab2b47c563df_19 e = branch check_ab2b47c563df_19 ↔ matched check_ab2b47c563df_19 e :=
  branch_iff check_ab2b47c563df_19 e
example : tests check_ab2b47c563df_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第六十四条（节选）　高速公路的养护、经营、使用和管理，法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_fe13ece2359a_64 : Rule :=
  ⟨"高速公路的养护、经营、使用和管理，", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_fe13ece2359a_64 (e : Evidence) :
    review check_fe13ece2359a_64 e = branch check_fe13ece2359a_64 ↔ matched check_fe13ece2359a_64 e :=
  branch_iff check_fe13ece2359a_64 e
example : tests check_fe13ece2359a_64 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第十一条（节选）　除法律、法规另有规定外，确需使用繁体字、异体字、少数民族文字或者外国文字的，应当同时使用规范汉字注释或者标注。
另有规定例外核对
-/
def check_16e2b46b2076_11 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，确需使用繁体字、异体字、少数民族文字或者外国文字的，应当同时使用规范汉字注释或者标注", .law, [.regulation], false⟩
theorem rule_16e2b46b2076_11 (e : Evidence) :
    review check_16e2b46b2076_11 e = branch check_16e2b46b2076_11 ↔ matched check_16e2b46b2076_11 e :=
  branch_iff check_16e2b46b2076_11 e
example : tests check_16e2b46b2076_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第十八条（节选）　有关法律、法规对安全生产教育和培训另有规定的，适用其规定。
另有规定援引核对
-/
def check_440172a91365_18 : Rule :=
  ⟨"", "有关法律、法规对安全生产教育和培训另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_440172a91365_18 (e : Evidence) :
    review check_440172a91365_18 e = branch check_440172a91365_18 ↔ matched check_440172a91365_18 e :=
  branch_iff check_440172a91365_18 e
example : tests check_440172a91365_18 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第十七条（节选）　政府投资项目应当进行公开招标的，实行资格后审，国家另有规定的除外。
另有规定例外核对
-/
def check_f3c80488bb5b_17 : Rule :=
  ⟨"政府投资项目应当进行公开招标的，实行资格后审，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_f3c80488bb5b_17 (e : Evidence) :
    review check_f3c80488bb5b_17 e = branch check_f3c80488bb5b_17 ↔ matched check_f3c80488bb5b_17 e :=
  branch_iff check_f3c80488bb5b_17 e
example : tests check_f3c80488bb5b_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第十五条（节选）　处理个人信息数据应当征得该自然人或者其监护人同意，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_10153274ecca_15 : Rule :=
  ⟨"处理个人信息数据应当征得该自然人或者其监护人同意，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_10153274ecca_15 (e : Evidence) :
    review check_10153274ecca_15 e = branch check_10153274ecca_15 ↔ matched check_10153274ecca_15 e :=
  branch_iff check_10153274ecca_15 e
example : tests check_10153274ecca_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第九条（节选）　省人民政府无线电主管部门及其派出机构在国家无线电管理机构确定范围内实施无线电频率使用许可，国家另有规定的除外。
另有规定例外核对
-/
def check_930d5c4b7697_9 : Rule :=
  ⟨"省人民政府无线电主管部门及其派出机构在国家无线电管理机构确定范围内实施无线电频率使用许可，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_930d5c4b7697_9 (e : Evidence) :
    review check_930d5c4b7697_9 e = branch check_930d5c4b7697_9 ↔ matched check_930d5c4b7697_9 e :=
  branch_iff check_930d5c4b7697_9 e
example : tests check_930d5c4b7697_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第四十二条（节选）　未经未成年人及其父母或者其他监护人的同意，任何单位和个人不得收集、使用、披露未成年人的隐私，法律另有规定的除外。
另有规定例外核对
-/
def check_89d8fa268aac_42 : Rule :=
  ⟨"未经未成年人及其父母或者其他监护人的同意，任何单位和个人不得收集、使用、披露未成年人的隐私，", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_89d8fa268aac_42 (e : Evidence) :
    review check_89d8fa268aac_42 e = branch check_89d8fa268aac_42 ↔ matched check_89d8fa268aac_42 e :=
  branch_iff check_89d8fa268aac_42 e
example : tests check_89d8fa268aac_42 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第二十二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_b2061f3dfb25_22 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_b2061f3dfb25_22 (e : Evidence) :
    review check_b2061f3dfb25_22 e = branch check_b2061f3dfb25_22 ↔ matched check_b2061f3dfb25_22 e :=
  branch_iff check_b2061f3dfb25_22 e
example : tests check_b2061f3dfb25_22 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第二条（节选）　革命烈士，香港、澳门特别行政区居民，台湾同胞，华侨和外国人的丧事活动，国家另有规定的，从其规定。
另有规定援引核对
-/
def check_d2ece5196b79_2 : Rule :=
  ⟨"革命烈士，香港、澳门特别行政区居民，台湾同胞，华侨和外国人的丧事活动，", "国家另有规定", "的，从其规定", .state, [], true⟩
theorem rule_d2ece5196b79_2 (e : Evidence) :
    review check_d2ece5196b79_2 e = branch check_d2ece5196b79_2 ↔ matched check_d2ece5196b79_2 e :=
  branch_iff check_d2ece5196b79_2 e
example : tests check_d2ece5196b79_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第五十九条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_8717252db81a_59 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_8717252db81a_59 (e : Evidence) :
    review check_8717252db81a_59 e = branch check_8717252db81a_59 ↔ matched check_8717252db81a_59 e :=
  branch_iff check_8717252db81a_59 e
example : tests check_8717252db81a_59 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第三十条（节选）　违反本条例规定，应当给予行政处罚的其他行为，法律、法规有规定的，从其规定。
另有规定援引核对
-/
def check_b1f26de35566_30 : Rule :=
  ⟨"违反本条例规定，应当给予行政处罚的其他行为，", "法律、法规有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_b1f26de35566_30 (e : Evidence) :
    review check_b1f26de35566_30 e = branch check_b1f26de35566_30 ↔ matched check_b1f26de35566_30 e :=
  branch_iff check_b1f26de35566_30 e
example : tests check_b1f26de35566_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第二十一条（节选）　除国家另有规定外，管道建成后建设单位应当组织竣工验收，经验收合格方可正式交付使用。
另有规定例外核对
-/
def check_6e85c9b5517a_21 : Rule :=
  ⟨"除", "国家另有规定", "外，管道建成后建设单位应当组织竣工验收，经验收合格方可正式交付使用", .state, [], false⟩
theorem rule_6e85c9b5517a_21 (e : Evidence) :
    review check_6e85c9b5517a_21 e = branch check_6e85c9b5517a_21 ↔ matched check_6e85c9b5517a_21 e :=
  branch_iff check_6e85c9b5517a_21 e
example : tests check_6e85c9b5517a_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第二十二条（节选）　除法律另有规定外，不得违背本人意志进行确定其是否患有精神障碍的医学检查。
另有规定例外核对
-/
def check_5022c4c628c6_22 : Rule :=
  ⟨"除", "法律另有规定", "外，不得违背本人意志进行确定其是否患有精神障碍的医学检查", .law, [], false⟩
theorem rule_5022c4c628c6_22 (e : Evidence) :
    review check_5022c4c628c6_22 e = branch check_5022c4c628c6_22 ↔ matched check_5022c4c628c6_22 e :=
  branch_iff check_5022c4c628c6_22 e
example : tests check_5022c4c628c6_22 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第四十三条（节选）　违反本条例的其他行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_fd11b7e61055_43 : Rule :=
  ⟨"违反本条例的其他行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_fd11b7e61055_43 (e : Evidence) :
    review check_fd11b7e61055_43 e = branch check_fd11b7e61055_43 ↔ matched check_fd11b7e61055_43 e :=
  branch_iff check_fd11b7e61055_43 e
example : tests check_fd11b7e61055_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第八条（节选）　国家另有规定的从其规定。
另有规定援引核对
-/
def check_ecb8dece76b6_8 : Rule :=
  ⟨"", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_ecb8dece76b6_8 (e : Evidence) :
    review check_ecb8dece76b6_8 e = branch check_ecb8dece76b6_8 ↔ matched check_ecb8dece76b6_8 e :=
  branch_iff check_ecb8dece76b6_8 e
example : tests check_ecb8dece76b6_8 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

end LocalLaw.Supplement
