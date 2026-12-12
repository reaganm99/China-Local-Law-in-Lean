import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第九条（节选）　在本行政区域内的上级人民代表大会代表可以列席会议。
可选议事与提交程序
-/
def check_c2c6ff74b783_9 : Rule := ⟨"在本行政区域内的上级人民代表大会代表", none, none, .convene, "列席", "会议"⟩
theorem rule_c2c6ff74b783_9 (e : Evidence) (c : Claim) :
    review check_c2c6ff74b783_9 e c = .supported ↔ supported check_c2c6ff74b783_9 e c :=
  supported_iff check_c2c6ff74b783_9 e c
example : tests check_c2c6ff74b783_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第十二条（节选）　乡镇人民代表大会举行会议时，主席团、乡镇人民政府可以提出属于人民代表大会职权范围内的议案，
可选申请及提议
-/
def check_c2c6ff74b783_12 : Rule := ⟨"乡镇人民代表大会举行会议时，主席团、乡镇人民政府", none, none, .request, "提出", "属于人民代表大会职权范围内的议案"⟩
theorem rule_c2c6ff74b783_12 (e : Evidence) (c : Claim) :
    review check_c2c6ff74b783_12 e c = .supported ↔ supported check_c2c6ff74b783_12 e c :=
  supported_iff check_c2c6ff74b783_12 e c
example : tests check_c2c6ff74b783_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第十三条（节选）　列入省人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f6f074ff7291_13 : Rule := ⟨"列入省人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f6f074ff7291_13 (e : Evidence) (c : Claim) :
    review check_f6f074ff7291_13 e c = .supported ↔ supported check_f6f074ff7291_13 e c :=
  supported_iff check_f6f074ff7291_13 e c
example : tests check_f6f074ff7291_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f6f074ff7291_15 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_f6f074ff7291_15 (e : Evidence) (c : Claim) :
    review check_f6f074ff7291_15 e c = .supported ↔ supported check_f6f074ff7291_15 e c :=
  supported_iff check_f6f074ff7291_15 e c
example : tests check_f6f074ff7291_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第四十七条（节选）　在法规案提请常务委员会全体会议表决前，对个别意见分歧较大的重要条款，经主任会议决定，可以提请常务委员会会议先对该条款单独表决，
可选议事与提交程序
-/
def check_f6f074ff7291_47 : Rule := ⟨"在法规案提请常务委员会全体会议表决前，对个别意见分歧较大的重要条款，经主任会议决定，", some "经主任会议决定", none, .convene, "提请", "常务委员会会议先对该条款单独表决"⟩
theorem rule_f6f074ff7291_47 (e : Evidence) (c : Claim) :
    review check_f6f074ff7291_47 e c = .supported ↔ supported check_f6f074ff7291_47 e c :=
  supported_iff check_f6f074ff7291_47 e c
example : tests check_f6f074ff7291_47 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第四十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f6f074ff7291_49 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f6f074ff7291_49 (e : Evidence) (c : Claim) :
    review check_f6f074ff7291_49 e c = .supported ↔ supported check_f6f074ff7291_49 e c :=
  supported_iff check_f6f074ff7291_49 e c
example : tests check_f6f074ff7291_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第十条（节选）　必要时可以召开联组会议。
可选议事与提交程序
-/
def check_2ae63ddb6c9a_10 : Rule := ⟨"必要时", some "必要时", none, .convene, "召开", "联组会议"⟩
theorem rule_2ae63ddb6c9a_10 (e : Evidence) (c : Claim) :
    review check_2ae63ddb6c9a_10 e c = .supported ↔ supported check_2ae63ddb6c9a_10 e c :=
  supported_iff check_2ae63ddb6c9a_10 e c
example : tests check_2ae63ddb6c9a_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二十八条（节选）　要求延长发言时间的，经会议主持人同意，可以延长五分钟。
可选决策程序
-/
def check_2ae63ddb6c9a_28 : Rule := ⟨"要求延长发言时间的，经会议主持人同意，", some "经会议主持人同意", none, .decision, "延长", "五分钟"⟩
theorem rule_2ae63ddb6c9a_28 (e : Evidence) (c : Claim) :
    review check_2ae63ddb6c9a_28 e c = .supported ↔ supported check_2ae63ddb6c9a_28 e c :=
  supported_iff check_2ae63ddb6c9a_28 e c
example : tests check_2ae63ddb6c9a_28 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第二十五条（节选）　秘书处可以组织代表和有关部门、单位负责人接受新闻媒体采访。
可选组织及规划
-/
def check_718df954bca4_25 : Rule := ⟨"秘书处", none, none, .organization, "组织", "代表和有关部门、单位负责人接受新闻媒体采访"⟩
theorem rule_718df954bca4_25 (e : Evidence) (c : Claim) :
    review check_718df954bca4_25 e c = .supported ↔ supported check_718df954bca4_25 e c :=
  supported_iff check_718df954bca4_25 e c
example : tests check_718df954bca4_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第十四条（节选）　人民调解委员会根据需要可以聘请社会志愿人员担任调解员。
可选委托、授权及邀请
-/
def check_d4b4f63cb8ab_14 : Rule := ⟨"人民调解委员会根据需要", none, none, .entrust, "聘请", "社会志愿人员担任调解员"⟩
theorem rule_d4b4f63cb8ab_14 (e : Evidence) (c : Claim) :
    review check_d4b4f63cb8ab_14 e c = .supported ↔ supported check_d4b4f63cb8ab_14 e c :=
  supported_iff check_d4b4f63cb8ab_14 e c
example : tests check_d4b4f63cb8ab_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第二十一条（节选）　纠纷当事人可以选择人民调解员，
可选办理方式
-/
def check_d4b4f63cb8ab_21 : Rule := ⟨"纠纷当事人", none, none, .method, "选择", "人民调解员"⟩
theorem rule_d4b4f63cb8ab_21 (e : Evidence) (c : Claim) :
    review check_d4b4f63cb8ab_21 e c = .supported ↔ supported check_d4b4f63cb8ab_21 e c :=
  supported_iff check_d4b4f63cb8ab_21 e c
example : tests check_d4b4f63cb8ab_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第二十九条（节选）　县级以上人民政府在粮食等重要农产品的市场收购价持续降低且降幅较大时，可以采取吸储供过于求的重要农产品或者临时性价格补贴等调控措施，
可选办理方式
-/
def check_a3d6ad48f021_29 : Rule := ⟨"县级以上人民政府在粮食等重要农产品的市场收购价持续降低且降幅较大时，", none, none, .method, "采取", "吸储供过于求的重要农产品或者临时性价格补贴等调控措施"⟩
theorem rule_a3d6ad48f021_29 (e : Evidence) (c : Claim) :
    review check_a3d6ad48f021_29 e c = .supported ↔ supported check_a3d6ad48f021_29 e c :=
  supported_iff check_a3d6ad48f021_29 e c
example : tests check_a3d6ad48f021_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十二条（节选）　职工代表大会根据需要,可以设立若干专门委员会（小组），
可选组织及规划
-/
def check_a57eea822575_12 : Rule := ⟨"职工代表大会根据需要,", none, none, .organization, "设立", "若干专门委员会（小组）"⟩
theorem rule_a57eea822575_12 (e : Evidence) (c : Claim) :
    review check_a57eea822575_12 e c = .supported ↔ supported check_a57eea822575_12 e c :=
  supported_iff check_a57eea822575_12 e c
example : tests check_a57eea822575_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第四十条（节选）　企业或者个人以科技成果投资入股到境内居民企业，且被投资企业支付的对价全部为股票（权）的，可以按照规定选择适用递延纳税优惠政策，
可选办理方式
-/
def check_b856d81d772a_40 : Rule := ⟨"企业或者个人以科技成果投资入股到境内居民企业，且被投资企业支付的对价全部为股票（权）的，", none, some "按照规定", .method, "选择", "适用递延纳税优惠政策"⟩
theorem rule_b856d81d772a_40 (e : Evidence) (c : Claim) :
    review check_b856d81d772a_40 e c = .supported ↔ supported check_b856d81d772a_40 e c :=
  supported_iff check_b856d81d772a_40 e c
example : tests check_b856d81d772a_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第六条（节选）　台湾同胞投资集中的设区的市、县（市、区）可以依法成立台湾同胞投资企业协会。
可选组织及规划
-/
def check_e4eaec802e44_6 : Rule := ⟨"台湾同胞投资集中的设区的市、县（市、区）", none, some "依法", .organization, "成立", "台湾同胞投资企业协会"⟩
theorem rule_e4eaec802e44_6 (e : Evidence) (c : Claim) :
    review check_e4eaec802e44_6 e c = .supported ↔ supported check_e4eaec802e44_6 e c :=
  supported_iff check_e4eaec802e44_6 e c
example : tests check_e4eaec802e44_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第十六条（节选）　台湾同胞投资企业可以依法申请认定高新技术企业，
可选申请及提议
-/
def check_e4eaec802e44_16 : Rule := ⟨"台湾同胞投资企业", none, some "依法", .request, "申请", "认定高新技术企业"⟩
theorem rule_e4eaec802e44_16 (e : Evidence) (c : Claim) :
    review check_e4eaec802e44_16 e c = .supported ↔ supported check_e4eaec802e44_16 e c :=
  supported_iff check_e4eaec802e44_16 e c
example : tests check_e4eaec802e44_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第二十五条（节选）　台湾同胞投资者个人和台湾同胞投资企业中的台湾同胞职工，可以依照国家和本省的有关规定，参加相关专业技术、职业技能资格评审或者考试，
可选议事与提交程序
-/
def check_e4eaec802e44_25 : Rule := ⟨"台湾同胞投资者个人和台湾同胞投资企业中的台湾同胞职工，", none, some "依照国家和本省的有关规定", .convene, "参加", "相关专业技术、职业技能资格评审或者考试"⟩
theorem rule_e4eaec802e44_25 (e : Evidence) (c : Claim) :
    review check_e4eaec802e44_25 e c = .supported ↔ supported check_e4eaec802e44_25 e c :=
  supported_iff check_e4eaec802e44_25 e c
example : tests check_e4eaec802e44_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第二十条（节选）　内部审计机构在必要时可以开展后续审计，
可选组织及规划
-/
def check_403083af73ea_20 : Rule := ⟨"内部审计机构在必要时", none, none, .organization, "开展", "后续审计"⟩
theorem rule_403083af73ea_20 (e : Evidence) (c : Claim) :
    review check_403083af73ea_20 e c = .supported ↔ supported check_403083af73ea_20 e c :=
  supported_iff check_403083af73ea_20 e c
example : tests check_403083af73ea_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第二条（节选）　县级以上地方各级人民代表大会代表中的人民政府领导人员、监察委员会主任、人民法院院长和人民检察院检察长可以参加新一届本级人民代表大会第一次会议主席团，
可选议事与提交程序
-/
def check_9f16616b1ed6_2 : Rule := ⟨"县级以上地方各级人民代表大会代表中的人民政府领导人员、监察委员会主任、人民法院院长和人民检察院检察长", none, none, .convene, "参加", "新一届本级人民代表大会第一次会议主席团"⟩
theorem rule_9f16616b1ed6_2 (e : Evidence) (c : Claim) :
    review check_9f16616b1ed6_2 e c = .supported ↔ supported check_9f16616b1ed6_2 e c :=
  supported_iff check_9f16616b1ed6_2 e c
example : tests check_9f16616b1ed6_2 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第六条（节选）　预选可以召开全体代表会议或者以代表团为单位采取无记名投票方式进行，
可选议事与提交程序
-/
def check_9f16616b1ed6_6 : Rule := ⟨"预选", none, none, .convene, "召开", "全体代表会议或者以代表团为单位采取无记名投票方式进行"⟩
theorem rule_9f16616b1ed6_6 (e : Evidence) (c : Claim) :
    review check_9f16616b1ed6_6 e c = .supported ↔ supported check_9f16616b1ed6_6 e c :=
  supported_iff check_9f16616b1ed6_6 e c
example : tests check_9f16616b1ed6_6 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第六条（节选）　根据需要，执法检查可以邀请有关专家、专业人员参加工作，
可选委托、授权及邀请
-/
def check_f14b4dd1680f_6 : Rule := ⟨"根据需要，执法检查", some "根据需要", none, .entrust, "邀请", "有关专家、专业人员参加工作"⟩
theorem rule_f14b4dd1680f_6 (e : Evidence) (c : Claim) :
    review check_f14b4dd1680f_6 e c = .supported ↔ supported check_f14b4dd1680f_6 e c :=
  supported_iff check_f14b4dd1680f_6 e c
example : tests check_f14b4dd1680f_6 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十一条（节选）　执法检查组可以公布举报电话和电子信箱，
可选办理方式
-/
def check_f14b4dd1680f_11 : Rule := ⟨"执法检查组", none, none, .method, "公布", "举报电话和电子信箱"⟩
theorem rule_f14b4dd1680f_11 (e : Evidence) (c : Claim) :
    review check_f14b4dd1680f_11 e c = .supported ↔ supported check_f14b4dd1680f_11 e c :=
  supported_iff check_f14b4dd1680f_11 e c
example : tests check_f14b4dd1680f_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十四条（节选）　主任会议可以决定将人民政府、监察委员会、人民法院、人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_f14b4dd1680f_14 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将人民政府、监察委员会、人民法院、人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_f14b4dd1680f_14 (e : Evidence) (c : Claim) :
    review check_f14b4dd1680f_14 e c = .supported ↔ supported check_f14b4dd1680f_14 e c :=
  supported_iff check_f14b4dd1680f_14 e c
example : tests check_f14b4dd1680f_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十五条（节选）　对执法检查中发现的问题，常务委员会组成人员可以依法提出质询；
可选申请及提议
-/
def check_f14b4dd1680f_15 : Rule := ⟨"对执法检查中发现的问题，常务委员会组成人员", none, some "依法", .request, "提出", "质询"⟩
theorem rule_f14b4dd1680f_15 (e : Evidence) (c : Claim) :
    review check_f14b4dd1680f_15 e c = .supported ↔ supported check_f14b4dd1680f_15 e c :=
  supported_iff check_f14b4dd1680f_15 e c
example : tests check_f14b4dd1680f_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第二十四条（节选）　常务委员会听取和审议专项工作报告，可以组织常务委员会组成人员和本级人民代表大会代表进行工作评议。
可选组织及规划
-/
def check_4c700194e7f5_24 : Rule := ⟨"常务委员会听取和审议专项工作报告，", none, none, .organization, "组织", "常务委员会组成人员和本级人民代表大会代表进行工作评议"⟩
theorem rule_4c700194e7f5_24 (e : Evidence) (c : Claim) :
    review check_4c700194e7f5_24 e c = .supported ↔ supported check_4c700194e7f5_24 e c :=
  supported_iff check_4c700194e7f5_24 e c
example : tests check_4c700194e7f5_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十五条（节选）　省人民代表大会常务委员会根据需要，可以委托设区的市人民代表大会常务委员会对有关法律、法规或者相关法律制度在本行政区域内的实施情况进行检查。
可选委托、授权及邀请
-/
def check_4c700194e7f5_35 : Rule := ⟨"省人民代表大会常务委员会根据需要，", none, none, .entrust, "委托", "设区的市人民代表大会常务委员会对有关法律、法规或者相关法律制度在本行政区域内的实施情况进行检查"⟩
theorem rule_4c700194e7f5_35 (e : Evidence) (c : Claim) :
    review check_4c700194e7f5_35 e c = .supported ↔ supported check_4c700194e7f5_35 e c :=
  supported_iff check_4c700194e7f5_35 e c
example : tests check_4c700194e7f5_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第五十九条（节选）　常务委员会根据需要，依法可以开展多方协同监督、多级联动监督。
可选组织及规划
-/
def check_4c700194e7f5_59 : Rule := ⟨"常务委员会根据需要，依法", none, none, .organization, "开展", "多方协同监督、多级联动监督"⟩
theorem rule_4c700194e7f5_59 (e : Evidence) (c : Claim) :
    review check_4c700194e7f5_59 e c = .supported ↔ supported check_4c700194e7f5_59 e c :=
  supported_iff check_4c700194e7f5_59 e c
example : tests check_4c700194e7f5_59 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第三十四条（节选）　经审查并沟通，不能取得一致意见的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，
可选申请及提议
-/
def check_b59bc37483d7_34 : Rule := ⟨"经审查并沟通，不能取得一致意见的，备案审查工作机构", none, none, .request, "提出", "建议修改或者废止规范性文件的书面审查意见"⟩
theorem rule_b59bc37483d7_34 (e : Evidence) (c : Claim) :
    review check_b59bc37483d7_34 e c = .supported ↔ supported check_b59bc37483d7_34 e c :=
  supported_iff check_b59bc37483d7_34 e c
example : tests check_b59bc37483d7_34 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十条（节选）　商会、行业协会、民办非企业单位、商事仲裁机构等在投资、贸易、金融、房地产、工程承包、运输、知识产权、技术转让等领域可以设立相关商事调解组织，
可选组织及规划
-/
def check_45e59abc919f_20 : Rule := ⟨"商会、行业协会、民办非企业单位、商事仲裁机构等在投资、贸易、金融、房地产、工程承包、运输、知识产权、技术转让等领域", none, none, .organization, "设立", "相关商事调解组织"⟩
theorem rule_45e59abc919f_20 (e : Evidence) (c : Claim) :
    review check_45e59abc919f_20 e c = .supported ↔ supported check_45e59abc919f_20 e c :=
  supported_iff check_45e59abc919f_20 e c
example : tests check_45e59abc919f_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第十二条（节选）　宗教团体可以进行宗教文化学术研究和交流，
可选办理方式
-/
def check_761811f510b9_12 : Rule := ⟨"宗教团体", none, none, .method, "进行", "宗教文化学术研究和交流"⟩
theorem rule_761811f510b9_12 (e : Evidence) (c : Claim) :
    review check_761811f510b9_12 e c = .supported ↔ supported check_761811f510b9_12 e c :=
  supported_iff check_761811f510b9_12 e c
example : tests check_761811f510b9_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十七条（节选）　为了公共利益需要依法征收宗教团体、宗教院校或者宗教活动场所房屋的，宗教团体、宗教院校或者宗教活动场所可以选择货币补偿，
可选办理方式
-/
def check_761811f510b9_47 : Rule := ⟨"为了公共利益需要依法征收宗教团体、宗教院校或者宗教活动场所房屋的，宗教团体、宗教院校或者宗教活动场所", none, none, .method, "选择", "货币补偿"⟩
theorem rule_761811f510b9_47 (e : Evidence) (c : Claim) :
    review check_761811f510b9_47 e c = .supported ↔ supported check_761811f510b9_47 e c :=
  supported_iff check_761811f510b9_47 e c
example : tests check_761811f510b9_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第三十条（节选）　从事农业技术推广服务的单位和个人，可以享受信贷、保险和国家规定的税收等方面的优惠。
可选办理方式
-/
def check_071f394fdd6b_30 : Rule := ⟨"从事农业技术推广服务的单位和个人，", none, none, .method, "享受", "信贷、保险和国家规定的税收等方面的优惠"⟩
theorem rule_071f394fdd6b_30 (e : Evidence) (c : Claim) :
    review check_071f394fdd6b_30 e c = .supported ↔ supported check_071f394fdd6b_30 e c :=
  supported_iff check_071f394fdd6b_30 e c
example : tests check_071f394fdd6b_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第二十五条（节选）　市场监管部门对设立后未开展生产经营活动、申请注销登记前未发生债权债务或者已将债权债务清算完结的农民专业合作社，可以按照简易程序办理注销。
可选组织及规划
-/
def check_df2309c455d7_25 : Rule := ⟨"市场监管部门对设立后未开展生产经营活动、申请注销登记前未发生债权债务或者已将债权债务清算完结的农民专业合作社，", none, some "按照简易程序", .organization, "办理", "注销"⟩
theorem rule_df2309c455d7_25 (e : Evidence) (c : Claim) :
    review check_df2309c455d7_25 e c = .supported ↔ supported check_df2309c455d7_25 e c :=
  supported_iff check_df2309c455d7_25 e c
example : tests check_df2309c455d7_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第四十条（节选）　污染地块仅涉及土壤污染的，污染土壤清运后可以开展效果评估工作。
可选组织及规划
-/
def check_f81f171ae96c_40 : Rule := ⟨"污染地块仅涉及土壤污染的，污染土壤清运后", none, none, .organization, "开展", "效果评估工作"⟩
theorem rule_f81f171ae96c_40 (e : Evidence) (c : Claim) :
    review check_f81f171ae96c_40 e c = .supported ↔ supported check_f81f171ae96c_40 e c :=
  supported_iff check_f81f171ae96c_40 e c
example : tests check_f81f171ae96c_40 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十四条（节选）　企业以及实行企业化管理的事业单位可以设立劳动争议调解委员会，
可选组织及规划
-/
def check_62a0a78be093_24 : Rule := ⟨"企业以及实行企业化管理的事业单位", none, none, .organization, "设立", "劳动争议调解委员会"⟩
theorem rule_62a0a78be093_24 (e : Evidence) (c : Claim) :
    review check_62a0a78be093_24 e c = .supported ↔ supported check_62a0a78be093_24 e c :=
  supported_iff check_62a0a78be093_24 e c
example : tests check_62a0a78be093_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第七条（节选）　公民具备《教师法》规定的相应学历和其他条件，经认定合格的，可以取得教师资格；
可选办理方式
-/
def check_1c27c6e89571_7 : Rule := ⟨"公民具备《教师法》规定的相应学历和其他条件，经认定合格的，", none, none, .method, "取得", "教师资格"⟩
theorem rule_1c27c6e89571_7 (e : Evidence) (c : Claim) :
    review check_1c27c6e89571_7 e c = .supported ↔ supported check_1c27c6e89571_7 e c :=
  supported_iff check_1c27c6e89571_7 e c
example : tests check_1c27c6e89571_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第九条（节选）　集体所有的或者国有由集体经济组织使用的水域、滩涂，可以依法实行承包经营，
可选办理方式
-/
def check_8d566647e2ed_9 : Rule := ⟨"集体所有的或者国有由集体经济组织使用的水域、滩涂，", none, some "依法", .method, "实行", "承包经营"⟩
theorem rule_8d566647e2ed_9 (e : Evidence) (c : Claim) :
    review check_8d566647e2ed_9 e c = .supported ↔ supported check_8d566647e2ed_9 e c :=
  supported_iff check_8d566647e2ed_9 e c
example : tests check_8d566647e2ed_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第三十五条（节选）　渔业生产者可以依法成立渔业协会，
可选组织及规划
-/
def check_8d566647e2ed_35 : Rule := ⟨"渔业生产者", none, some "依法", .organization, "成立", "渔业协会"⟩
theorem rule_8d566647e2ed_35 (e : Evidence) (c : Claim) :
    review check_8d566647e2ed_35 e c = .supported ↔ supported check_8d566647e2ed_35 e c :=
  supported_iff check_8d566647e2ed_35 e c
example : tests check_8d566647e2ed_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第二十二条（节选）　对有不良行为或者严重不良行为的未成年人、社区矫正对象等特定群体开展服务的社区社会组织，可以依法开展社区预防未成年人犯罪工作。
可选组织及规划
-/
def check_fc1e13203ac4_22 : Rule := ⟨"对有不良行为或者严重不良行为的未成年人、社区矫正对象等特定群体开展服务的社区社会组织，", none, some "依法", .organization, "开展", "社区预防未成年人犯罪工作"⟩
theorem rule_fc1e13203ac4_22 (e : Evidence) (c : Claim) :
    review check_fc1e13203ac4_22 e c = .supported ↔ supported check_fc1e13203ac4_22 e c :=
  supported_iff check_fc1e13203ac4_22 e c
example : tests check_fc1e13203ac4_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第八条（节选）　企业可以设立科学技术研究开发机构，
可选组织及规划
-/
def check_0eb8de38e23c_8 : Rule := ⟨"企业", none, none, .organization, "设立", "科学技术研究开发机构"⟩
theorem rule_0eb8de38e23c_8 (e : Evidence) (c : Claim) :
    review check_0eb8de38e23c_8 e c = .supported ↔ supported check_0eb8de38e23c_8 e c :=
  supported_iff check_0eb8de38e23c_8 e c
example : tests check_0eb8de38e23c_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第十一条（节选）　县级以上地方总工会、产业工会、开发区（工业园区）工会组织、乡镇（街道）工会组织可以聘请人大代表、政协委员、专家学者、律师等作为本级工会劳动法律监督委员会特邀监督员，
可选委托、授权及邀请
-/
def check_eb2a0b9854ef_11 : Rule := ⟨"县级以上地方总工会、产业工会、开发区（工业园区）工会组织、乡镇（街道）工会组织", none, none, .entrust, "聘请", "人大代表、政协委员、专家学者、律师等作为本级工会劳动法律监督委员会特邀监督员"⟩
theorem rule_eb2a0b9854ef_11 (e : Evidence) (c : Claim) :
    review check_eb2a0b9854ef_11 e c = .supported ↔ supported check_eb2a0b9854ef_11 e c :=
  supported_iff check_eb2a0b9854ef_11 e c
example : tests check_eb2a0b9854ef_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第二十五条（节选）　开发区原有核定规划用地已基本开发完毕，根据产业发展需要，符合条件的，可以申请扩大开发范围。
可选申请及提议
-/
def check_f9a55d8ca21e_25 : Rule := ⟨"开发区原有核定规划用地已基本开发完毕，根据产业发展需要，符合条件的，", none, none, .request, "申请", "扩大开发范围"⟩
theorem rule_f9a55d8ca21e_25 (e : Evidence) (c : Claim) :
    review check_f9a55d8ca21e_25 e c = .supported ↔ supported check_f9a55d8ca21e_25 e c :=
  supported_iff check_f9a55d8ca21e_25 e c
example : tests check_f9a55d8ca21e_25 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第十八条（节选）　志愿者可以参与志愿服务组织开展的志愿服务活动，
可选组织及规划
-/
def check_66b8747fe55b_18 : Rule := ⟨"志愿者", none, none, .organization, "参与", "志愿服务组织开展的志愿服务活动"⟩
theorem rule_66b8747fe55b_18 (e : Evidence) (c : Claim) :
    review check_66b8747fe55b_18 e c = .supported ↔ supported check_66b8747fe55b_18 e c :=
  supported_iff check_66b8747fe55b_18 e c
example : tests check_66b8747fe55b_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第八条（节选）　林权登记可以委托代理人申请。
可选委托、授权及邀请
-/
def check_bad1e7055965_8 : Rule := ⟨"林权登记", none, none, .entrust, "委托", "代理人申请"⟩
theorem rule_bad1e7055965_8 (e : Evidence) (c : Claim) :
    review check_bad1e7055965_8 e c = .supported ↔ supported check_bad1e7055965_8 e c :=
  supported_iff check_bad1e7055965_8 e c
example : tests check_bad1e7055965_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第十条（节选）　森林、林木、林地的所有者或者使用者，可以申请设立森林公园。
可选申请及提议
-/
def check_e7ee7db05ead_10 : Rule := ⟨"森林、林木、林地的所有者或者使用者，", none, none, .request, "申请", "设立森林公园"⟩
theorem rule_e7ee7db05ead_10 (e : Evidence) (c : Claim) :
    review check_e7ee7db05ead_10 e c = .supported ↔ supported check_e7ee7db05ead_10 e c :=
  supported_iff check_e7ee7db05ead_10 e c
example : tests check_e7ee7db05ead_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第二十条（节选）　业主大会可以设立业主监事会或者独立监事，
可选组织及规划
-/
def check_4e5abe519af4_20 : Rule := ⟨"业主大会", none, none, .organization, "设立", "业主监事会或者独立监事"⟩
theorem rule_4e5abe519af4_20 (e : Evidence) (c : Claim) :
    review check_4e5abe519af4_20 e c = .supported ↔ supported check_4e5abe519af4_20 e c :=
  supported_iff check_4e5abe519af4_20 e c
example : tests check_4e5abe519af4_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第四十条（节选）　实行生活垃圾分类社会监督员制度，县级以上人民政府生活垃圾分类监督管理部门和乡镇人民政府、街道办事处可以聘请社会监督员，
可选委托、授权及邀请
-/
def check_10eb88f5813f_40 : Rule := ⟨"实行生活垃圾分类社会监督员制度，县级以上人民政府生活垃圾分类监督管理部门和乡镇人民政府、街道办事处", none, none, .entrust, "聘请", "社会监督员"⟩
theorem rule_10eb88f5813f_40 (e : Evidence) (c : Claim) :
    review check_10eb88f5813f_40 e c = .supported ↔ supported check_10eb88f5813f_40 e c :=
  supported_iff check_10eb88f5813f_40 e c
example : tests check_10eb88f5813f_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第二十条（节选）　遇自然灾害或者重大突发性紧急情况严重危及电力设施安全时，电力企业或者其他电力设施所有人、管理人可以先行采取必要的应急措施，
可选办理方式
-/
def check_d623e5a040e0_20 : Rule := ⟨"遇自然灾害或者重大突发性紧急情况严重危及电力设施安全时，电力企业或者其他电力设施所有人、管理人", none, some "先行", .method, "采取", "必要的应急措施"⟩
theorem rule_d623e5a040e0_20 (e : Evidence) (c : Claim) :
    review check_d623e5a040e0_20 e c = .supported ↔ supported check_d623e5a040e0_20 e c :=
  supported_iff check_d623e5a040e0_20 e c
example : tests check_d623e5a040e0_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第三十条（节选）　依法办理工伤保险，可以通过购买第三者责任险、驾驶人员人身意外伤害险等方式提高偿付能力。
可选办理方式
-/
def check_8b0b2a698710_30 : Rule := ⟨"依法办理工伤保险，", none, none, .method, "通过", "购买第三者责任险、驾驶人员人身意外伤害险等方式提高偿付能力"⟩
theorem rule_8b0b2a698710_30 (e : Evidence) (c : Claim) :
    review check_8b0b2a698710_30 e c = .supported ↔ supported check_8b0b2a698710_30 e c :=
  supported_iff check_8b0b2a698710_30 e c
example : tests check_8b0b2a698710_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第二十六条（节选）　采矿权人在采矿许可证有效期限内，按照国家规定，可以申请办理延续、注销手续，
可选申请及提议
-/
def check_a5e857bb1b65_26 : Rule := ⟨"采矿权人在采矿许可证有效期限内，按照国家规定，", none, none, .request, "申请", "办理延续、注销手续"⟩
theorem rule_a5e857bb1b65_26 (e : Evidence) (c : Claim) :
    review check_a5e857bb1b65_26 e c = .supported ↔ supported check_a5e857bb1b65_26 e c :=
  supported_iff check_a5e857bb1b65_26 e c
example : tests check_a5e857bb1b65_26 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第十四条（节选）　科协及其所属科学技术团体可以组织科学技术工作者，
可选组织及规划
-/
def check_ac090430a75e_14 : Rule := ⟨"科协及其所属科学技术团体", none, none, .organization, "组织", "科学技术工作者"⟩
theorem rule_ac090430a75e_14 (e : Evidence) (c : Claim) :
    review check_ac090430a75e_14 e c = .supported ↔ supported check_ac090430a75e_14 e c :=
  supported_iff check_ac090430a75e_14 e c
example : tests check_ac090430a75e_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第十九条（节选）　省人民政府市场监督管理部门会同住房城乡建设、经济和信息化部门，可以制定绿色建筑和绿色建材的地方标准，
可选组织及规划
-/
def check_f0a440e9a47d_19 : Rule := ⟨"省人民政府市场监督管理部门会同住房城乡建设、经济和信息化部门，", none, none, .organization, "制定", "绿色建筑和绿色建材的地方标准"⟩
theorem rule_f0a440e9a47d_19 (e : Evidence) (c : Claim) :
    review check_f0a440e9a47d_19 e c = .supported ↔ supported check_f0a440e9a47d_19 e c :=
  supported_iff check_f0a440e9a47d_19 e c
example : tests check_f0a440e9a47d_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第三十一条（节选）　村民委员会可以通过召开村民会议或者村民代表会议决定筹资筹劳，
可选办理方式
-/
def check_8719fa7cbd7e_31 : Rule := ⟨"村民委员会", none, none, .method, "通过", "召开村民会议或者村民代表会议决定筹资筹劳"⟩
theorem rule_8719fa7cbd7e_31 (e : Evidence) (c : Claim) :
    review check_8719fa7cbd7e_31 e c = .supported ↔ supported check_8719fa7cbd7e_31 e c :=
  supported_iff check_8719fa7cbd7e_31 e c
example : tests check_8719fa7cbd7e_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十三条（节选）　见义勇为人员因保护他人民事权益使自己受到损害的，由侵权人依法承担民事责任，受益人可以给予适当补偿。
可选办理方式
-/
def check_24a5bc6495e9_23 : Rule := ⟨"见义勇为人员因保护他人民事权益使自己受到损害的，由侵权人依法承担民事责任，受益人", none, none, .method, "给予", "适当补偿"⟩
theorem rule_24a5bc6495e9_23 (e : Evidence) (c : Claim) :
    review check_24a5bc6495e9_23 e c = .supported ↔ supported check_24a5bc6495e9_23 e c :=
  supported_iff check_24a5bc6495e9_23 e c
example : tests check_24a5bc6495e9_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第三十一条（节选）　在预算执行中，常务委员会可以要求本级人民政府责成审计部门进行专项审计和绩效审计，
可选申请及提议
-/
def check_b59635758246_31 : Rule := ⟨"在预算执行中，常务委员会", none, none, .request, "要求", "本级人民政府责成审计部门进行专项审计和绩效审计"⟩
theorem rule_b59635758246_31 (e : Evidence) (c : Claim) :
    review check_b59635758246_31 e c = .supported ↔ supported check_b59635758246_31 e c :=
  supported_iff check_b59635758246_31 e c
example : tests check_b59635758246_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
