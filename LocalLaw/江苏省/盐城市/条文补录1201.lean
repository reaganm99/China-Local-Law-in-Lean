import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第五十五条（节选）　对完成修复的信用主体，应当及时停止公示其失信信息、将其移出相关失信名单，
及时办理
-/
def check_6933ba02e798_55 : Rule := ⟨.time, "对完成修复的信用主体，", "及时", "停止公示其失信信息、将其移出相关失信名单"⟩
theorem rule_6933ba02e798_55 (e : Evidence) :
    review check_6933ba02e798_55 e = .complete ↔ fulfilled check_6933ba02e798_55 e :=
  complete_iff check_6933ba02e798_55 e
example : tests check_6933ba02e798_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第二十七条（节选）　停车场停止使用后，经营管理者应当及时拆除停车场标志牌。
及时办理
-/
def check_03b784ddc9c4_27 : Rule := ⟨.time, "停车场停止使用后，经营管理者", "及时", "拆除停车场标志牌"⟩
theorem rule_03b784ddc9c4_27 (e : Evidence) :
    review check_03b784ddc9c4_27 e = .complete ↔ fulfilled check_03b784ddc9c4_27 e :=
  complete_iff check_03b784ddc9c4_27 e
example : tests check_03b784ddc9c4_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第二十七条（节选）　犬只造成他人人身损害的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_4fa7f10b09c5_27 : Rule := ⟨.time, "犬只造成他人人身损害的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_4fa7f10b09c5_27 (e : Evidence) :
    review check_4fa7f10b09c5_27 e = .complete ↔ fulfilled check_4fa7f10b09c5_27 e :=
  complete_iff check_4fa7f10b09c5_27 e
example : tests check_4fa7f10b09c5_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第十三条（节选）　市、县（市、区）人民政府对在养老服务工作中成绩显著的单位、组织、家庭、个人，应当按照国家和省有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_b2f8fe3a0bd9_13 : Rule := ⟨.basis, "市、县（市、区）人民政府对在养老服务工作中成绩显著的单位、组织、家庭、个人，", "按照国家和省有关规定", "给予表彰或者奖励"⟩
theorem rule_b2f8fe3a0bd9_13 (e : Evidence) :
    review check_b2f8fe3a0bd9_13 e = .complete ↔ fulfilled check_b2f8fe3a0bd9_13 e :=
  complete_iff check_b2f8fe3a0bd9_13 e
example : tests check_b2f8fe3a0bd9_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第十条（节选）　从事种植业的承包农户、专业大户、家庭农场、农民专业合作社、农业企业等农业经营主体应当及时收集、处置秸秆。
及时办理
-/
def check_d2944538e56a_10 : Rule := ⟨.time, "从事种植业的承包农户、专业大户、家庭农场、农民专业合作社、农业企业等农业经营主体", "及时", "收集、处置秸秆"⟩
theorem rule_d2944538e56a_10 (e : Evidence) :
    review check_d2944538e56a_10 e = .complete ↔ fulfilled check_d2944538e56a_10 e :=
  complete_iff check_d2944538e56a_10 e
example : tests check_d2944538e56a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六十九条（节选）　地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的主管部门应当及时对地方性法规进行清理，
及时办理
-/
def check_3cc0e546483a_69 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的主管部门", "及时", "对地方性法规进行清理"⟩
theorem rule_3cc0e546483a_69 (e : Evidence) :
    review check_3cc0e546483a_69 e = .complete ↔ fulfilled check_3cc0e546483a_69 e :=
  complete_iff check_3cc0e546483a_69 e
example : tests check_3cc0e546483a_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第十八条（节选）　接到举报的部门应当及时依法处理，
及时办理
-/
def check_fed31ad9f2e7_18 : Rule := ⟨.time, "接到举报的部门", "及时", "依法处理"⟩
theorem rule_fed31ad9f2e7_18 (e : Evidence) :
    review check_fed31ad9f2e7_18 e = .complete ↔ fulfilled check_fed31ad9f2e7_18 e :=
  complete_iff check_fed31ad9f2e7_18 e
example : tests check_fed31ad9f2e7_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第四十四条（节选）　市、县（市）人民政府应当定期向本级人民代表大会常务委员会，
周期办理
-/
def check_28c886dec12c_44 : Rule := ⟨.period, "市、县（市）人民政府", "定期", "向本级人民代表大会常务委员会"⟩
theorem rule_28c886dec12c_44 (e : Evidence) :
    review check_28c886dec12c_44 e = .complete ↔ fulfilled check_28c886dec12c_44 e :=
  complete_iff check_28c886dec12c_44 e
example : tests check_28c886dec12c_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第四十七条（节选）　镇人民政府、街道办事处对本辖区内的违法建设行为，应当及时予以制止，
及时办理
-/
def check_28c886dec12c_47 : Rule := ⟨.time, "镇人民政府、街道办事处对本辖区内的违法建设行为，", "及时", "予以制止"⟩
theorem rule_28c886dec12c_47 (e : Evidence) :
    review check_28c886dec12c_47 e = .complete ↔ fulfilled check_28c886dec12c_47 e :=
  complete_iff check_28c886dec12c_47 e
example : tests check_28c886dec12c_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四十六条（节选）　市、县（市、区）人民政府负有安全生产监督管理职责的部门应当定期对生产经营单位开展安全生产标准化建设情况进行检查，
周期办理
-/
def check_0919c8706069_46 : Rule := ⟨.period, "市、县（市、区）人民政府负有安全生产监督管理职责的部门", "定期", "对生产经营单位开展安全生产标准化建设情况进行检查"⟩
theorem rule_0919c8706069_46 (e : Evidence) :
    review check_0919c8706069_46 e = .complete ↔ fulfilled check_0919c8706069_46 e :=
  complete_iff check_0919c8706069_46 e
example : tests check_0919c8706069_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第五十二条（节选）　市、县（市、区）人民政府应当每年向同级人大常委会报告安全生产工作情况。
逐年办理
-/
def check_0919c8706069_52 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "向同级人大常委会报告安全生产工作情况"⟩
theorem rule_0919c8706069_52 (e : Evidence) :
    review check_0919c8706069_52 e = .complete ↔ fulfilled check_0919c8706069_52 e :=
  complete_iff check_0919c8706069_52 e
example : tests check_0919c8706069_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第二十五条（节选）　应急响应解除后，应当及时恢复正常施工秩序，
及时办理
-/
def check_7cea6337b33b_25 : Rule := ⟨.time, "应急响应解除后，", "及时", "恢复正常施工秩序"⟩
theorem rule_7cea6337b33b_25 (e : Evidence) :
    review check_7cea6337b33b_25 e = .complete ↔ fulfilled check_7cea6337b33b_25 e :=
  complete_iff check_7cea6337b33b_25 e
example : tests check_7cea6337b33b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第二十三条（节选）　因发生事故灾难或者其他突发事件，导致排放污水可能危及公共排水设施安全运行的，排水户应当立即采取暂停排放和消除危害的措施，
立即办理
-/
def check_3f62efd9da1e_23 : Rule := ⟨.time, "因发生事故灾难或者其他突发事件，导致排放污水可能危及公共排水设施安全运行的，排水户", "立即", "采取暂停排放和消除危害的措施"⟩
theorem rule_3f62efd9da1e_23 (e : Evidence) :
    review check_3f62efd9da1e_23 e = .complete ↔ fulfilled check_3f62efd9da1e_23 e :=
  complete_iff check_3f62efd9da1e_23 e
example : tests check_3f62efd9da1e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第二十四条（节选）　排放工业废水的排水户应当按照生态环境部门的规定建设规范化污染物排放口，
依指定依据办理
-/
def check_3f62efd9da1e_24 : Rule := ⟨.basis, "排放工业废水的排水户", "按照生态环境部门的规定", "建设规范化污染物排放口"⟩
theorem rule_3f62efd9da1e_24 (e : Evidence) :
    review check_3f62efd9da1e_24 e = .complete ↔ fulfilled check_3f62efd9da1e_24 e :=
  complete_iff check_3f62efd9da1e_24 e
example : tests check_3f62efd9da1e_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第二十五条（节选）　申请领取排水许可证，应当按照国家有关规定提交相关材料。
依指定依据办理
-/
def check_3f62efd9da1e_25 : Rule := ⟨.basis, "申请领取排水许可证，", "按照国家有关规定", "提交相关材料"⟩
theorem rule_3f62efd9da1e_25 (e : Evidence) :
    review check_3f62efd9da1e_25 e = .complete ↔ fulfilled check_3f62efd9da1e_25 e :=
  complete_iff check_3f62efd9da1e_25 e
example : tests check_3f62efd9da1e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十四条（节选）　对表现突出的献血者和捐献者，市、县（市、区）人民政府及其卫生健康行政主管部门和红十字会应当按照国家和省有关规定给予表彰奖励。
依指定依据办理
-/
def check_cee220edd7db_24 : Rule := ⟨.basis, "对表现突出的献血者和捐献者，市、县（市、区）人民政府及其卫生健康行政主管部门和红十字会", "按照国家和省有关规定", "给予表彰奖励"⟩
theorem rule_cee220edd7db_24 (e : Evidence) :
    review check_cee220edd7db_24 e = .complete ↔ fulfilled check_cee220edd7db_24 e :=
  complete_iff check_cee220edd7db_24 e
example : tests check_cee220edd7db_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第三十六条（节选）　城市管理行政主管部门应当会同城乡规划行政主管部门加强生活垃圾分类投放、收集、处置设施以及公共厕所的规划、建设。
会同办理
-/
def check_cee220edd7db_36 : Rule := ⟨.joint, "城市管理行政主管部门", "会同城乡规划行政主管部门", "加强生活垃圾分类投放、收集、处置设施以及公共厕所的规划、建设"⟩
theorem rule_cee220edd7db_36 (e : Evidence) :
    review check_cee220edd7db_36 e = .complete ↔ fulfilled check_cee220edd7db_36 e :=
  complete_iff check_cee220edd7db_36 e
example : tests check_cee220edd7db_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第四十三条（节选）　市、县（市、区）人民政府旅游主管部门应当会同有关部门建立旅游志愿服务体系，
会同办理
-/
def check_823df23ae0bf_43 : Rule := ⟨.joint, "市、县（市、区）人民政府旅游主管部门", "会同有关部门", "建立旅游志愿服务体系"⟩
theorem rule_823df23ae0bf_43 (e : Evidence) :
    review check_823df23ae0bf_43 e = .complete ↔ fulfilled check_823df23ae0bf_43 e :=
  complete_iff check_823df23ae0bf_43 e
example : tests check_823df23ae0bf_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第四十八条（节选）　市、县（市、区）人民政府旅游主管部门应当会同有关部门建立信息共享和联合执法机制，
会同办理
-/
def check_823df23ae0bf_48 : Rule := ⟨.joint, "市、县（市、区）人民政府旅游主管部门", "会同有关部门", "建立信息共享和联合执法机制"⟩
theorem rule_823df23ae0bf_48 (e : Evidence) :
    review check_823df23ae0bf_48 e = .complete ↔ fulfilled check_823df23ae0bf_48 e :=
  complete_iff check_823df23ae0bf_48 e
example : tests check_823df23ae0bf_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第三十条（节选）　残疾人联合会应当会同财政、审计等部门加强资金监管，
会同办理
-/
def check_2b8fd40a3316_30 : Rule := ⟨.joint, "残疾人联合会", "会同财政、审计等部门", "加强资金监管"⟩
theorem rule_2b8fd40a3316_30 (e : Evidence) :
    review check_2b8fd40a3316_30 e = .complete ↔ fulfilled check_2b8fd40a3316_30 e :=
  complete_iff check_2b8fd40a3316_30 e
example : tests check_2b8fd40a3316_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三十三条（节选）　市、沿海县（市、区）人民政府应当按照国家和省有关规定落实海洋生态保护补偿资金，
依指定依据办理
-/
def check_a50627bafb6b_33 : Rule := ⟨.basis, "市、沿海县（市、区）人民政府", "按照国家和省有关规定", "落实海洋生态保护补偿资金"⟩
theorem rule_a50627bafb6b_33 (e : Evidence) :
    review check_a50627bafb6b_33 e = .complete ↔ fulfilled check_a50627bafb6b_33 e :=
  complete_iff check_a50627bafb6b_33 e
example : tests check_a50627bafb6b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照国家和省有关规定建立政府专职消防救援队，
依指定依据办理
-/
def check_95551916b0be_10 : Rule := ⟨.basis, "市、县（市、区）人民政府", "按照国家和省有关规定", "建立政府专职消防救援队"⟩
theorem rule_95551916b0be_10 (e : Evidence) :
    review check_95551916b0be_10 e = .complete ↔ fulfilled check_95551916b0be_10 e :=
  complete_iff check_95551916b0be_10 e
example : tests check_95551916b0be_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第十一条（节选）　大型发电厂、主要港口、生产储存易燃易爆危险品的大型企业、储备可燃重要物资的大型仓库基地等单位，应当按照国家和省有关规定建立单位专职消防队；
依指定依据办理
-/
def check_95551916b0be_11 : Rule := ⟨.basis, "大型发电厂、主要港口、生产储存易燃易爆危险品的大型企业、储备可燃重要物资的大型仓库基地等单位，", "按照国家和省有关规定", "建立单位专职消防队"⟩
theorem rule_95551916b0be_11 (e : Evidence) :
    review check_95551916b0be_11 e = .complete ↔ fulfilled check_95551916b0be_11 e :=
  complete_iff check_95551916b0be_11 e
example : tests check_95551916b0be_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三十九条（节选）　消防救援部门应当向社会公布消防安全重点单位界定标准和申报流程，
社会公开
-/
def check_95551916b0be_39 : Rule := ⟨.publicNotice, "消防救援部门", "向社会", "公布消防安全重点单位界定标准和申报流程"⟩
theorem rule_95551916b0be_39 (e : Evidence) :
    review check_95551916b0be_39 e = .complete ↔ fulfilled check_95551916b0be_39 e :=
  complete_iff check_95551916b0be_39 e
example : tests check_95551916b0be_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第九条（节选）　市、县（市、区）人民政府对在淮剧保护工作中作出显著贡献的单位和个人，应当按照国家和省有关规定给予表彰、奖励。
依指定依据办理
-/
def check_d3e36e1a80fc_9 : Rule := ⟨.basis, "市、县（市、区）人民政府对在淮剧保护工作中作出显著贡献的单位和个人，", "按照国家和省有关规定", "给予表彰、奖励"⟩
theorem rule_d3e36e1a80fc_9 (e : Evidence) :
    review check_d3e36e1a80fc_9 e = .complete ↔ fulfilled check_d3e36e1a80fc_9 e :=
  complete_iff check_d3e36e1a80fc_9 e
example : tests check_d3e36e1a80fc_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第二十八条（节选）　对存在重大安全隐患的革命遗址和纪念设施，市、县（市、区）人民政府应当及时安排专项资金，
及时办理
-/
def check_5af94f86c7f5_28 : Rule := ⟨.time, "对存在重大安全隐患的革命遗址和纪念设施，市、县（市、区）人民政府", "及时", "安排专项资金"⟩
theorem rule_5af94f86c7f5_28 (e : Evidence) :
    review check_5af94f86c7f5_28 e = .complete ↔ fulfilled check_5af94f86c7f5_28 e :=
  complete_iff check_5af94f86c7f5_28 e
example : tests check_5af94f86c7f5_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第十九条（节选）　市、县（市、区）人民政府林业主管部门应当会同有关部门建立健全黄海湿地重点保护野生动物救护联动机制，
会同办理
-/
def check_621d53efe274_19 : Rule := ⟨.joint, "市、县（市、区）人民政府林业主管部门", "会同有关部门", "建立健全黄海湿地重点保护野生动物救护联动机制"⟩
theorem rule_621d53efe274_19 (e : Evidence) :
    review check_621d53efe274_19 e = .complete ↔ fulfilled check_621d53efe274_19 e :=
  complete_iff check_621d53efe274_19 e
example : tests check_621d53efe274_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第三十五条（节选）　市、县（市、区）人民政府林业主管部门应当会同有关部门建立黄海湿地资源数据库，
会同办理
-/
def check_621d53efe274_35 : Rule := ⟨.joint, "市、县（市、区）人民政府林业主管部门", "会同有关部门", "建立黄海湿地资源数据库"⟩
theorem rule_621d53efe274_35 (e : Evidence) :
    review check_621d53efe274_35 e = .complete ↔ fulfilled check_621d53efe274_35 e :=
  complete_iff check_621d53efe274_35 e
example : tests check_621d53efe274_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
