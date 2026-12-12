import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第三十条（节选）　市、区县人民政府应当组织资源规划、文物等有关部门加强对保护规划、保护方案实施情况的监督检查，
组织活动
-/
def check_d27836e9ba4b_30 : Rule := ⟨"市、区县人民政府", .organize, "资源规划、文物等有关部门加强对保护规划、保护方案实施情况的监督检查"⟩
theorem rule_d27836e9ba4b_30 (e : Evidence) :
    review check_d27836e9ba4b_30 e = .missing ↔ gap check_d27836e9ba4b_30 e :=
  gap_iff check_d27836e9ba4b_30 e
example : tests check_d27836e9ba4b_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第五十八条（节选）　市、区县人民政府应当加强西安历史文化名城地名保护管理，
加强工作
-/
def check_d27836e9ba4b_58 : Rule := ⟨"市、区县人民政府", .strengthen, "西安历史文化名城地名保护管理"⟩
theorem rule_d27836e9ba4b_58 (e : Evidence) :
    review check_d27836e9ba4b_58 e = .missing ↔ gap check_d27836e9ba4b_58 e :=
  gap_iff check_d27836e9ba4b_58 e
example : tests check_d27836e9ba4b_58 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第六十四条（节选）　市、区县人民政府应当加强对各类历史文化遗产的研究阐释，
加强工作
-/
def check_d27836e9ba4b_64 : Rule := ⟨"市、区县人民政府", .strengthen, "对各类历史文化遗产的研究阐释"⟩
theorem rule_d27836e9ba4b_64 (e : Evidence) :
    review check_d27836e9ba4b_64 e = .missing ↔ gap check_d27836e9ba4b_64 e :=
  gap_iff check_d27836e9ba4b_64 e
example : tests check_d27836e9ba4b_64 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第十四条（节选）　市、区、县体育行政主管部门应当加强对体育经营活动的监督检查，
加强工作
-/
def check_70f79fc066e5_14 : Rule := ⟨"市、区、县体育行政主管部门", .strengthen, "对体育经营活动的监督检查"⟩
theorem rule_70f79fc066e5_14 (e : Evidence) :
    review check_70f79fc066e5_14 e = .missing ↔ gap check_70f79fc066e5_14 e :=
  gap_iff check_70f79fc066e5_14 e
example : tests check_70f79fc066e5_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十三条（节选）　市、区县人民政府应当加强居家社区养老服务设施建设，
加强工作
-/
def check_9d9c457ca49c_23 : Rule := ⟨"市、区县人民政府", .strengthen, "居家社区养老服务设施建设"⟩
theorem rule_9d9c457ca49c_23 (e : Evidence) :
    review check_9d9c457ca49c_23 e = .missing ↔ gap check_9d9c457ca49c_23 e :=
  gap_iff check_9d9c457ca49c_23 e
example : tests check_9d9c457ca49c_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第九条（节选）　市、区、县出租汽车行业管理机构应当加强对出租汽车经营者、驾驶员的管理，
加强工作
-/
def check_64a2967834fa_9 : Rule := ⟨"市、区、县出租汽车行业管理机构", .strengthen, "对出租汽车经营者、驾驶员的管理"⟩
theorem rule_64a2967834fa_9 (e : Evidence) :
    review check_64a2967834fa_9 e = .missing ↔ gap check_64a2967834fa_9 e :=
  gap_iff check_64a2967834fa_9 e
example : tests check_64a2967834fa_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第七条（节选）　市、区县人民政府及其有关部门应当组织开展地下水节约和保护的宣传教育，
组织开展活动
-/
def check_c565a1d273ee_7 : Rule := ⟨"市、区县人民政府及其有关部门", .organizeConduct, "地下水节约和保护的宣传教育"⟩
theorem rule_c565a1d273ee_7 (e : Evidence) :
    review check_c565a1d273ee_7 e = .missing ↔ gap check_c565a1d273ee_7 e :=
  gap_iff check_c565a1d273ee_7 e
example : tests check_c565a1d273ee_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第二十三条（节选）　市、区县人民政府应当加强地下水水源补给保护，
加强工作
-/
def check_c565a1d273ee_23 : Rule := ⟨"市、区县人民政府", .strengthen, "地下水水源补给保护"⟩
theorem rule_c565a1d273ee_23 (e : Evidence) :
    review check_c565a1d273ee_23 e = .missing ↔ gap check_c565a1d273ee_23 e :=
  gap_iff check_c565a1d273ee_23 e
example : tests check_c565a1d273ee_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第七条（节选）　市、区县人民政府应当加强综合管廊建设资金的统筹，
加强工作
-/
def check_917b78c19c03_7 : Rule := ⟨"市、区县人民政府", .strengthen, "综合管廊建设资金的统筹"⟩
theorem rule_917b78c19c03_7 (e : Evidence) :
    review check_917b78c19c03_7 e = .missing ↔ gap check_917b78c19c03_7 e :=
  gap_iff check_917b78c19c03_7 e
example : tests check_917b78c19c03_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第三十四条（节选）　市、区县人民政府应当加强对城市污水处理和再生水利用设施的维护。
加强工作
-/
def check_c71cad8116bb_34 : Rule := ⟨"市、区县人民政府", .strengthen, "对城市污水处理和再生水利用设施的维护"⟩
theorem rule_c71cad8116bb_34 (e : Evidence) :
    review check_c71cad8116bb_34 e = .missing ↔ gap check_c71cad8116bb_34 e :=
  gap_iff check_c71cad8116bb_34 e
example : tests check_c71cad8116bb_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第六条（节选）　市、区县人民政府应当加强对城管执法工作的领导和监督，
加强工作
-/
def check_48651fa8bb4e_6 : Rule := ⟨"市、区县人民政府", .strengthen, "对城管执法工作的领导和监督"⟩
theorem rule_48651fa8bb4e_6 (e : Evidence) :
    review check_48651fa8bb4e_6 e = .missing ↔ gap check_48651fa8bb4e_6 e :=
  gap_iff check_48651fa8bb4e_6 e
example : tests check_48651fa8bb4e_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第五条（节选）　市、区县人民政府应当加强工业节能管理，
加强工作
-/
def check_a705fd01a9b7_5 : Rule := ⟨"市、区县人民政府", .strengthen, "工业节能管理"⟩
theorem rule_a705fd01a9b7_5 (e : Evidence) :
    review check_a705fd01a9b7_5 e = .missing ↔ gap check_a705fd01a9b7_5 e :=
  gap_iff check_a705fd01a9b7_5 e
example : tests check_a705fd01a9b7_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二十一条（节选）　国家机关、开发区管理委员会、公立非营利机构和人民团体应当加强改革创新工作研究，
加强工作
-/
def check_9d14d03d1de7_21 : Rule := ⟨"国家机关、开发区管理委员会、公立非营利机构和人民团体", .strengthen, "改革创新工作研究"⟩
theorem rule_9d14d03d1de7_21 (e : Evidence) :
    review check_9d14d03d1de7_21 e = .missing ↔ gap check_9d14d03d1de7_21 e :=
  gap_iff check_9d14d03d1de7_21 e
example : tests check_9d14d03d1de7_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第五条（节选）　市、区县人民政府应当开展老年人权益保障法律法规和敬老爱老公益宣传、人口老龄化国情市情教育等活动。
开展活动
-/
def check_6506d34250ff_5 : Rule := ⟨"市、区县人民政府", .conduct, "老年人权益保障法律法规和敬老爱老公益宣传、人口老龄化国情市情教育等活动"⟩
theorem rule_6506d34250ff_5 (e : Evidence) :
    review check_6506d34250ff_5 e = .missing ↔ gap check_6506d34250ff_5 e :=
  gap_iff check_6506d34250ff_5 e
example : tests check_6506d34250ff_5 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第十八条（节选）　市、区县人民政府应当加强村镇基础设施、公共设施维护建设资金的管理，
加强工作
-/
def check_d93acc19c5bc_18 : Rule := ⟨"市、区县人民政府", .strengthen, "村镇基础设施、公共设施维护建设资金的管理"⟩
theorem rule_d93acc19c5bc_18 (e : Evidence) :
    review check_d93acc19c5bc_18 e = .missing ↔ gap check_d93acc19c5bc_18 e :=
  gap_iff check_d93acc19c5bc_18 e
example : tests check_d93acc19c5bc_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第三十九条（节选）　市、区县人民政府应当加强村镇房屋的产权、产籍管理，
加强工作
-/
def check_d93acc19c5bc_39 : Rule := ⟨"市、区县人民政府", .strengthen, "村镇房屋的产权、产籍管理"⟩
theorem rule_d93acc19c5bc_39 (e : Evidence) :
    review check_d93acc19c5bc_39 e = .missing ↔ gap check_d93acc19c5bc_39 e :=
  gap_iff check_d93acc19c5bc_39 e
example : tests check_d93acc19c5bc_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第四条（节选）　市、区、县人民政府应当加强对气象灾害防御工作的领导，
加强工作
-/
def check_d54a50f9525d_4 : Rule := ⟨"市、区、县人民政府", .strengthen, "对气象灾害防御工作的领导"⟩
theorem rule_d54a50f9525d_4 (e : Evidence) :
    review check_d54a50f9525d_4 e = .missing ↔ gap check_d54a50f9525d_4 e :=
  gap_iff check_d54a50f9525d_4 e
example : tests check_d54a50f9525d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第十二条（节选）　市、区、县人民政府应当加强气象灾害监测预警系统、预警信息传播系统和应急气象服务系统等气象灾害防御基础设施的建设，
加强工作
-/
def check_d54a50f9525d_12 : Rule := ⟨"市、区、县人民政府", .strengthen, "气象灾害监测预警系统、预警信息传播系统和应急气象服务系统等气象灾害防御基础设施的建设"⟩
theorem rule_d54a50f9525d_12 (e : Evidence) :
    review check_d54a50f9525d_12 e = .missing ↔ gap check_d54a50f9525d_12 e :=
  gap_iff check_d54a50f9525d_12 e
example : tests check_d54a50f9525d_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第二十四条（节选）　市、区、县气象主管机构应当组织对本行政区域内发生的重大气象灾害及时作出评估，
组织活动
-/
def check_d54a50f9525d_24 : Rule := ⟨"市、区、县气象主管机构", .organize, "对本行政区域内发生的重大气象灾害及时作出评估"⟩
theorem rule_d54a50f9525d_24 (e : Evidence) :
    review check_d54a50f9525d_24 e = .missing ↔ gap check_d54a50f9525d_24 e :=
  gap_iff check_d54a50f9525d_24 e
example : tests check_d54a50f9525d_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五十四条（节选）　市、区县人民政府应当加强流域水生态功能的保护和修复，
加强工作
-/
def check_13c7196527c7_54 : Rule := ⟨"市、区县人民政府", .strengthen, "流域水生态功能的保护和修复"⟩
theorem rule_13c7196527c7_54 (e : Evidence) :
    review check_13c7196527c7_54 e = .missing ↔ gap check_13c7196527c7_54 e :=
  gap_iff check_13c7196527c7_54 e
example : tests check_13c7196527c7_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五十六条（节选）　市、区县人民政府及其生态环境、资源规划、水行政等有关部门应当加强地下水水质监测，
加强工作
-/
def check_13c7196527c7_56 : Rule := ⟨"市、区县人民政府及其生态环境、资源规划、水行政等有关部门", .strengthen, "地下水水质监测"⟩
theorem rule_13c7196527c7_56 (e : Evidence) :
    review check_13c7196527c7_56 e = .missing ↔ gap check_13c7196527c7_56 e :=
  gap_iff check_13c7196527c7_56 e
example : tests check_13c7196527c7_56 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十一条（节选）　管护单位应当加强对道路的维护和保养，
加强工作
-/
def check_0ca721803c3d_31 : Rule := ⟨"管护单位", .strengthen, "对道路的维护和保养"⟩
theorem rule_0ca721803c3d_31 (e : Evidence) :
    review check_0ca721803c3d_31 e = .missing ↔ gap check_0ca721803c3d_31 e :=
  gap_iff check_0ca721803c3d_31 e
example : tests check_0ca721803c3d_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第五十三条（节选）　市、区县人民政府有关部门应当加强产品生产和流通过程监督管理，
加强工作
-/
def check_bd90f033091b_53 : Rule := ⟨"市、区县人民政府有关部门", .strengthen, "产品生产和流通过程监督管理"⟩
theorem rule_bd90f033091b_53 (e : Evidence) :
    review check_bd90f033091b_53 e = .missing ↔ gap check_bd90f033091b_53 e :=
  gap_iff check_bd90f033091b_53 e
example : tests check_bd90f033091b_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第二十四条（节选）　学校应当开展急救知识宣传教育，
开展活动
-/
def check_c93f040a9dc9_24 : Rule := ⟨"学校", .conduct, "急救知识宣传教育"⟩
theorem rule_c93f040a9dc9_24 (e : Evidence) :
    review check_c93f040a9dc9_24 e = .missing ↔ gap check_c93f040a9dc9_24 e :=
  gap_iff check_c93f040a9dc9_24 e
example : tests check_c93f040a9dc9_24 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第十六条（节选）　市、相关区县人民政府应当加强秦岭生态环境保护综合执法工作，
加强工作
-/
def check_d3c2dd0ec7f5_16 : Rule := ⟨"市、相关区县人民政府", .strengthen, "秦岭生态环境保护综合执法工作"⟩
theorem rule_d3c2dd0ec7f5_16 (e : Evidence) :
    review check_d3c2dd0ec7f5_16 e = .missing ↔ gap check_d3c2dd0ec7f5_16 e :=
  gap_iff check_d3c2dd0ec7f5_16 e
example : tests check_d3c2dd0ec7f5_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第十一条（节选）　税务机关应当加强税收信用体系建设，
加强工作
-/
def check_a364d2d0eba5_11 : Rule := ⟨"税务机关", .strengthen, "税收信用体系建设"⟩
theorem rule_a364d2d0eba5_11 (e : Evidence) :
    review check_a364d2d0eba5_11 e = .missing ↔ gap check_a364d2d0eba5_11 e :=
  gap_iff check_a364d2d0eba5_11 e
example : tests check_a364d2d0eba5_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第五条（节选）　市、区县人民政府应当加强对节约用水工作的组织领导，
加强工作
-/
def check_4cd559c5f47e_5 : Rule := ⟨"市、区县人民政府", .strengthen, "对节约用水工作的组织领导"⟩
theorem rule_4cd559c5f47e_5 (e : Evidence) :
    review check_4cd559c5f47e_5 e = .missing ↔ gap check_4cd559c5f47e_5 e :=
  gap_iff check_4cd559c5f47e_5 e
example : tests check_4cd559c5f47e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第三十七条（节选）　园林绿化、环境卫生、消防等公共用水设施的管理单位应当加强巡查维护，
加强工作
-/
def check_4cd559c5f47e_37 : Rule := ⟨"园林绿化、环境卫生、消防等公共用水设施的管理单位", .strengthen, "巡查维护"⟩
theorem rule_4cd559c5f47e_37 (e : Evidence) :
    review check_4cd559c5f47e_37 e = .missing ↔ gap check_4cd559c5f47e_37 e :=
  gap_iff check_4cd559c5f47e_37 e
example : tests check_4cd559c5f47e_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第四十四条（节选）　公安机关交通管理部门应当加强对警务辅助人员的培训和管理。
加强工作
-/
def check_7a974c3dd5b4_44 : Rule := ⟨"公安机关交通管理部门", .strengthen, "对警务辅助人员的培训和管理"⟩
theorem rule_7a974c3dd5b4_44 (e : Evidence) :
    review check_7a974c3dd5b4_44 e = .missing ↔ gap check_7a974c3dd5b4_44 e :=
  gap_iff check_7a974c3dd5b4_44 e
example : tests check_7a974c3dd5b4_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文节选
第五条（节选）　市、区、县人民政府应当加强对预防和制止家庭暴力工作的领导，
加强工作
-/
def check_0e210d04a60f_5 : Rule := ⟨"市、区、县人民政府", .strengthen, "对预防和制止家庭暴力工作的领导"⟩
theorem rule_0e210d04a60f_5 (e : Evidence) :
    review check_0e210d04a60f_5 e = .missing ↔ gap check_0e210d04a60f_5 e :=
  gap_iff check_0e210d04a60f_5 e
example : tests check_0e210d04a60f_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
