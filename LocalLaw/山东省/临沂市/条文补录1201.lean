import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十一条（节选）　市、县（区）人民政府市场监督管理部门应当会同有关部门加强临沂商城相关领域的标准化建设工作，
会同办理
-/
def check_83876447cc30_11 : Rule := ⟨.joint, "市、县（区）人民政府市场监督管理部门", "会同有关部门", "加强临沂商城相关领域的标准化建设工作"⟩
theorem rule_83876447cc30_11 (e : Evidence) :
    review check_83876447cc30_11 e = .complete ↔ fulfilled check_83876447cc30_11 e :=
  complete_iff check_83876447cc30_11 e
example : tests check_83876447cc30_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第四十一条（节选）　市、县（区）人民政府商务部门应当会同有关部门制定贸易摩擦应对措施，
会同办理
-/
def check_83876447cc30_41 : Rule := ⟨.joint, "市、县（区）人民政府商务部门", "会同有关部门", "制定贸易摩擦应对措施"⟩
theorem rule_83876447cc30_41 (e : Evidence) :
    review check_83876447cc30_41 e = .complete ↔ fulfilled check_83876447cc30_41 e :=
  complete_iff check_83876447cc30_41 e
example : tests check_83876447cc30_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第十二条（节选）　诉求人应当如实表达诉求，
如实提供
-/
def check_40881c0ebe39_12 : Rule := ⟨.truthful, "诉求人", "如实", "表达诉求"⟩
theorem rule_40881c0ebe39_12 (e : Evidence) :
    review check_40881c0ebe39_12 e = .complete ↔ fulfilled check_40881c0ebe39_12 e :=
  complete_iff check_40881c0ebe39_12 e
example : tests check_40881c0ebe39_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第十五条（节选）　有关部门应当按照国家和省有关规定实施市场主体强制退出制度，
依指定依据办理
-/
def check_4042fff46363_15 : Rule := ⟨.basis, "有关部门", "按照国家和省有关规定", "实施市场主体强制退出制度"⟩
theorem rule_4042fff46363_15 (e : Evidence) :
    review check_4042fff46363_15 e = .complete ↔ fulfilled check_4042fff46363_15 e :=
  complete_iff check_4042fff46363_15 e
example : tests check_4042fff46363_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第二十九条（节选）　供水、供电、供气、供热、排水与污水处理等公用企业，应当向社会公开服务标准、服务流程、办理时限、资费标准等信息，
社会公开
-/
def check_4042fff46363_29 : Rule := ⟨.publicNotice, "供水、供电、供气、供热、排水与污水处理等公用企业，", "向社会", "公开服务标准、服务流程、办理时限、资费标准等信息"⟩
theorem rule_4042fff46363_29 (e : Evidence) :
    review check_4042fff46363_29 e = .complete ↔ fulfilled check_4042fff46363_29 e :=
  complete_iff check_4042fff46363_29 e
example : tests check_4042fff46363_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第三十条（节选）　因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，市、县（区）人民政府应当及时制定推动经济循环畅通和稳定持续发展的扶持政策，
及时办理
-/
def check_4042fff46363_30 : Rule := ⟨.time, "因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，市、县（区）人民政府", "及时", "制定推动经济循环畅通和稳定持续发展的扶持政策"⟩
theorem rule_4042fff46363_30 (e : Evidence) :
    review check_4042fff46363_30 e = .complete ↔ fulfilled check_4042fff46363_30 e :=
  complete_iff check_4042fff46363_30 e
example : tests check_4042fff46363_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第十八条（节选）　价格主管部门应当会同有关部门对供热企业生产经营成本进行监审，
会同办理
-/
def check_48a761f06ac4_18 : Rule := ⟨.joint, "价格主管部门", "会同有关部门", "对供热企业生产经营成本进行监审"⟩
theorem rule_48a761f06ac4_18 (e : Evidence) :
    review check_48a761f06ac4_18 e = .complete ↔ fulfilled check_48a761f06ac4_18 e :=
  complete_iff check_48a761f06ac4_18 e
example : tests check_48a761f06ac4_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第二十四条（节选）　因供热设施发生故障导致不能正常供热的，供热企业应当立即组织抢修，
立即办理
-/
def check_48a761f06ac4_24 : Rule := ⟨.time, "因供热设施发生故障导致不能正常供热的，供热企业", "立即", "组织抢修"⟩
theorem rule_48a761f06ac4_24 (e : Evidence) :
    review check_48a761f06ac4_24 e = .complete ↔ fulfilled check_48a761f06ac4_24 e :=
  complete_iff check_48a761f06ac4_24 e
example : tests check_48a761f06ac4_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第三十三条（节选）　法定检测机构受理用户测温申请后应当书面告知供热企业。
书面方式
-/
def check_48a761f06ac4_33 : Rule := ⟨.written, "法定检测机构受理用户测温申请后", "书面", "告知供热企业"⟩
theorem rule_48a761f06ac4_33 (e : Evidence) :
    review check_48a761f06ac4_33 e = .complete ↔ fulfilled check_48a761f06ac4_33 e :=
  complete_iff check_48a761f06ac4_33 e
example : tests check_48a761f06ac4_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第九条（节选）　市、县（区）人民政府应当按照有关规定对在健康乡村工作中做出突出贡献的单位和个人给予表彰、奖励。
依指定依据办理
-/
def check_a2182ab675fe_9 : Rule := ⟨.basis, "市、县（区）人民政府", "按照有关规定", "对在健康乡村工作中做出突出贡献的单位和个人给予表彰、奖励"⟩
theorem rule_a2182ab675fe_9 (e : Evidence) :
    review check_a2182ab675fe_9 e = .complete ↔ fulfilled check_a2182ab675fe_9 e :=
  complete_iff check_a2182ab675fe_9 e
example : tests check_a2182ab675fe_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第五十一条（节选）　市、县、乡（镇）人民政府应当定期向本级人民代表大会常务委员会或者乡（镇）人民代表大会报告城乡规划的实施情况，
周期办理
-/
def check_d85671a16a8c_51 : Rule := ⟨.period, "市、县、乡（镇）人民政府", "定期", "向本级人民代表大会常务委员会或者乡（镇）人民代表大会报告城乡规划的实施情况"⟩
theorem rule_d85671a16a8c_51 (e : Evidence) :
    review check_d85671a16a8c_51 e = .complete ↔ fulfilled check_d85671a16a8c_51 e :=
  complete_iff check_d85671a16a8c_51 e
example : tests check_d85671a16a8c_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第五十五条（节选）　市、县城乡规划主管部门应当会同住房城乡建设、国土资源等部门建立规划编制、测绘、勘察设计、施工图审查、开发建设等单位的信用档案，
会同办理
-/
def check_d85671a16a8c_55 : Rule := ⟨.joint, "市、县城乡规划主管部门", "会同住房城乡建设、国土资源等部门", "建立规划编制、测绘、勘察设计、施工图审查、开发建设等单位的信用档案"⟩
theorem rule_d85671a16a8c_55 (e : Evidence) :
    review check_d85671a16a8c_55 e = .complete ↔ fulfilled check_d85671a16a8c_55 e :=
  complete_iff check_d85671a16a8c_55 e
example : tests check_d85671a16a8c_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第十条（节选）　对在防治大气污染、保护和改善大气环境方面做出显著成绩的单位和个人，市、县（区）人民政府应当按照有关规定给予表彰和奖励。
依指定依据办理
-/
def check_e9af02c37e22_10 : Rule := ⟨.basis, "对在防治大气污染、保护和改善大气环境方面做出显著成绩的单位和个人，市、县（区）人民政府", "按照有关规定", "给予表彰和奖励"⟩
theorem rule_e9af02c37e22_10 (e : Evidence) :
    review check_e9af02c37e22_10 e = .complete ↔ fulfilled check_e9af02c37e22_10 e :=
  complete_iff check_e9af02c37e22_10 e
example : tests check_e9af02c37e22_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第二十条（节选）　对紧急救助中做出突出贡献的公民，市、县（区）人民政府及有关部门应当按照有关规定给予褒扬激励。
依指定依据办理
-/
def check_73eaa93fea6d_20 : Rule := ⟨.basis, "对紧急救助中做出突出贡献的公民，市、县（区）人民政府及有关部门", "按照有关规定", "给予褒扬激励"⟩
theorem rule_73eaa93fea6d_20 (e : Evidence) :
    review check_73eaa93fea6d_20 e = .complete ↔ fulfilled check_73eaa93fea6d_20 e :=
  complete_iff check_73eaa93fea6d_20 e
example : tests check_73eaa93fea6d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第二十一条（节选）　对做出显著成绩和贡献的无偿献血者，市、县（区）人民政府和红十字会应当按照有关规定给予表彰、奖励。
依指定依据办理
-/
def check_73eaa93fea6d_21 : Rule := ⟨.basis, "对做出显著成绩和贡献的无偿献血者，市、县（区）人民政府和红十字会", "按照有关规定", "给予表彰、奖励"⟩
theorem rule_73eaa93fea6d_21 (e : Evidence) :
    review check_73eaa93fea6d_21 e = .complete ↔ fulfilled check_73eaa93fea6d_21 e :=
  complete_iff check_73eaa93fea6d_21 e
example : tests check_73eaa93fea6d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第二十二条（节选）　对慈善公益活动中表现突出的单位和个人，市、县（区）人民政府及有关部门应当按照有关规定给予表彰。
依指定依据办理
-/
def check_73eaa93fea6d_22 : Rule := ⟨.basis, "对慈善公益活动中表现突出的单位和个人，市、县（区）人民政府及有关部门", "按照有关规定", "给予表彰"⟩
theorem rule_73eaa93fea6d_22 (e : Evidence) :
    review check_73eaa93fea6d_22 e = .complete ↔ fulfilled check_73eaa93fea6d_22 e :=
  complete_iff check_73eaa93fea6d_22 e
example : tests check_73eaa93fea6d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第二十四条（节选）　符合相关标准条件的机场、车站、医院、商场等公共场所和女职工集中的国家机关、企事业单位，应当按照有关规定配备独立的母婴室。
依指定依据办理
-/
def check_73eaa93fea6d_24 : Rule := ⟨.basis, "符合相关标准条件的机场、车站、医院、商场等公共场所和女职工集中的国家机关、企事业单位，", "按照有关规定", "配备独立的母婴室"⟩
theorem rule_73eaa93fea6d_24 (e : Evidence) :
    review check_73eaa93fea6d_24 e = .complete ↔ fulfilled check_73eaa93fea6d_24 e :=
  complete_iff check_73eaa93fea6d_24 e
example : tests check_73eaa93fea6d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十九条（节选）　市、县（区）地方金融主管部门应当会同有关部门加强对涉农企业的上市培育，
会同办理
-/
def check_3fefb085defd_19 : Rule := ⟨.joint, "市、县（区）地方金融主管部门", "会同有关部门", "加强对涉农企业的上市培育"⟩
theorem rule_3fefb085defd_19 (e : Evidence) :
    review check_3fefb085defd_19 e = .complete ↔ fulfilled check_3fefb085defd_19 e :=
  complete_iff check_3fefb085defd_19 e
example : tests check_3fefb085defd_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第八条（节选）　对在法治乡村建设中做出突出贡献的组织和个人，应当按照有关规定给予表彰和奖励。
依指定依据办理
-/
def check_a625f311ba97_8 : Rule := ⟨.basis, "对在法治乡村建设中做出突出贡献的组织和个人，", "按照有关规定", "给予表彰和奖励"⟩
theorem rule_a625f311ba97_8 (e : Evidence) :
    review check_a625f311ba97_8 e = .complete ↔ fulfilled check_a625f311ba97_8 e :=
  complete_iff check_a625f311ba97_8 e
example : tests check_a625f311ba97_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第四十六条（节选）　县（区）、乡镇人民政府应当每年向上一级人民政府报告法治乡村建设工作情况。
逐年办理
-/
def check_a625f311ba97_46 : Rule := ⟨.period, "县（区）、乡镇人民政府", "每年", "向上一级人民政府报告法治乡村建设工作情况"⟩
theorem rule_a625f311ba97_46 (e : Evidence) :
    review check_a625f311ba97_46 e = .complete ↔ fulfilled check_a625f311ba97_46 e :=
  complete_iff check_a625f311ba97_46 e
example : tests check_a625f311ba97_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第十二条（节选）　市、县人民政府住房城乡建设部门应当会同有关部门组织编制海绵城市专项规划，
会同办理
-/
def check_8e079a8d6a6a_12 : Rule := ⟨.joint, "市、县人民政府住房城乡建设部门", "会同有关部门", "组织编制海绵城市专项规划"⟩
theorem rule_8e079a8d6a6a_12 (e : Evidence) :
    review check_8e079a8d6a6a_12 e = .complete ↔ fulfilled check_8e079a8d6a6a_12 e :=
  complete_iff check_8e079a8d6a6a_12 e
example : tests check_8e079a8d6a6a_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第二十六条（节选）　市、县（区）人民政府住房城乡建设部门应当定期对海绵城市建设情况开展评估，
周期办理
-/
def check_8e079a8d6a6a_26 : Rule := ⟨.period, "市、县（区）人民政府住房城乡建设部门", "定期", "对海绵城市建设情况开展评估"⟩
theorem rule_8e079a8d6a6a_26 (e : Evidence) :
    review check_8e079a8d6a6a_26 e = .complete ↔ fulfilled check_8e079a8d6a6a_26 e :=
  complete_iff check_8e079a8d6a6a_26 e
example : tests check_8e079a8d6a6a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第二十五条（节选）　卫生主管部门应当会同公安、城市管理等主管部门确定流动献血车停靠点，
会同办理
-/
def check_ac1a5c626e46_25 : Rule := ⟨.joint, "卫生主管部门", "会同公安、城市管理等主管部门", "确定流动献血车停靠点"⟩
theorem rule_ac1a5c626e46_25 (e : Evidence) :
    review check_ac1a5c626e46_25 e = .complete ↔ fulfilled check_ac1a5c626e46_25 e :=
  complete_iff check_ac1a5c626e46_25 e
example : tests check_ac1a5c626e46_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第二十八条（节选）　对献血后经检测血液不合格的，血站应当及时向献血者告知检测情况并提示就医。
及时办理
-/
def check_ac1a5c626e46_28 : Rule := ⟨.time, "对献血后经检测血液不合格的，血站", "及时", "向献血者告知检测情况并提示就医"⟩
theorem rule_ac1a5c626e46_28 (e : Evidence) :
    review check_ac1a5c626e46_28 e = .complete ↔ fulfilled check_ac1a5c626e46_28 e :=
  complete_iff check_ac1a5c626e46_28 e
example : tests check_ac1a5c626e46_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第九条（节选）　市、县人民政府发展改革部门应当会同自然资源和规划部门组织编制国土空间电网专项规划，
会同办理
-/
def check_a47a0798b4f2_9 : Rule := ⟨.joint, "市、县人民政府发展改革部门", "会同自然资源和规划部门", "组织编制国土空间电网专项规划"⟩
theorem rule_a47a0798b4f2_9 (e : Evidence) :
    review check_a47a0798b4f2_9 e = .complete ↔ fulfilled check_a47a0798b4f2_9 e :=
  complete_iff check_a47a0798b4f2_9 e
example : tests check_a47a0798b4f2_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二十七条（节选）　具备条件的国有红色文化物质资源保护单位应当免费向社会公众开放。
免费办理
-/
def check_8f262eb76525_27 : Rule := ⟨.free, "具备条件的国有红色文化物质资源保护单位", "免费", "向社会公众开放"⟩
theorem rule_8f262eb76525_27 (e : Evidence) :
    review check_8f262eb76525_27 e = .complete ↔ fulfilled check_8f262eb76525_27 e :=
  complete_iff check_8f262eb76525_27 e
example : tests check_8f262eb76525_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三十四条（节选）　市、县（区）有关部门、单位应当及时搜集老党员、老干部、老支前、老战士、老模范等革命前辈和模范人物的口述历史、回忆录，
及时办理
-/
def check_8f262eb76525_34 : Rule := ⟨.time, "市、县（区）有关部门、单位", "及时", "搜集老党员、老干部、老支前、老战士、老模范等革命前辈和模范人物的口述历史、回忆录"⟩
theorem rule_8f262eb76525_34 (e : Evidence) :
    review check_8f262eb76525_34 e = .complete ↔ fulfilled check_8f262eb76525_34 e :=
  complete_iff check_8f262eb76525_34 e
example : tests check_8f262eb76525_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第四十九条（节选）　市、县（区）人民政府应当依照法律、法规和有关规定制定措施，
依指定依据办理
-/
def check_43f16a4da418_49 : Rule := ⟨.basis, "市、县（区）人民政府", "依照法律、法规和有关规定", "制定措施"⟩
theorem rule_43f16a4da418_49 (e : Evidence) :
    review check_43f16a4da418_49 e = .complete ↔ fulfilled check_43f16a4da418_49 e :=
  complete_iff check_43f16a4da418_49 e
example : tests check_43f16a4da418_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第五十三条（节选）　市、县（区）人民政府应当定期向本级人民代表大会常务委员会报告美丽乡村建设工作情况，
周期办理
-/
def check_43f16a4da418_53 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向本级人民代表大会常务委员会报告美丽乡村建设工作情况"⟩
theorem rule_43f16a4da418_53 (e : Evidence) :
    review check_43f16a4da418_53 e = .complete ↔ fulfilled check_43f16a4da418_53 e :=
  complete_iff check_43f16a4da418_53 e
example : tests check_43f16a4da418_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第十八条（节选）　建设项目竣工后，应当及时清理场地，
及时办理
-/
def check_211ac0401dbe_18 : Rule := ⟨.time, "建设项目竣工后，", "及时", "清理场地"⟩
theorem rule_211ac0401dbe_18 (e : Evidence) :
    review check_211ac0401dbe_18 e = .complete ↔ fulfilled check_211ac0401dbe_18 e :=
  complete_iff check_211ac0401dbe_18 e
example : tests check_211ac0401dbe_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第二十四条（节选）　对已遭到破损或者存在破损隐患的山体，应当及时修复治理，
及时办理
-/
def check_211ac0401dbe_24 : Rule := ⟨.time, "对已遭到破损或者存在破损隐患的山体，", "及时", "修复治理"⟩
theorem rule_211ac0401dbe_24 (e : Evidence) :
    review check_211ac0401dbe_24 e = .complete ↔ fulfilled check_211ac0401dbe_24 e :=
  complete_iff check_211ac0401dbe_24 e
example : tests check_211ac0401dbe_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
