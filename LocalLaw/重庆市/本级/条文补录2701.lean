import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第八条（节选）　市投资、贸易、金融监管、市场监管等主管部门应当按照规定职责推动实施相关领域的制度创新和改革试点。
遵照依据核对
-/
def check_13bb0ee18277_8 : Rule := ⟨"市投资、贸易、金融监管、市场监管等主管部门", .source, "按照", "规定职责", "推动实施相关领域的制度创新和改革试点"⟩
theorem rule_13bb0ee18277_8 (e : Evidence) :
    review check_13bb0ee18277_8 e = .met ↔ fulfilled check_13bb0ee18277_8 e :=
  met_iff check_13bb0ee18277_8 e
example : tests check_13bb0ee18277_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第十七条（节选）　市、区县（自治县）人民政府应当根据国民经济和社会发展规划、城乡总体规划、土地利用总体规划和适龄儿童、少年的分布状况等因素，编制学校布局专业规划。
遵照依据核对
-/
def check_309203bf7c3a_17 : Rule := ⟨"市、区县（自治县）人民政府", .source, "根据", "国民经济和社会发展规划、城乡总体规划、土地利用总体规划和适龄儿童、少年的分布状况等因素", "编制学校布局专业规划"⟩
theorem rule_309203bf7c3a_17 (e : Evidence) :
    review check_309203bf7c3a_17 e = .met ↔ fulfilled check_309203bf7c3a_17 e :=
  met_iff check_309203bf7c3a_17 e
example : tests check_309203bf7c3a_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第六十五条（节选）　实施义务教育的民办学校的教师、学生与公办学校的教师、学生具有同等的法律地位，市、区县（自治县）人民政府应当按照公办学校学生人均公用经费标准，拨付相应的教育经费。
遵照依据核对
-/
def check_309203bf7c3a_65 : Rule := ⟨"实施义务教育的民办学校的教师、学生与公办学校的教师、学生具有同等的法律地位，市、区县（自治县）人民政府", .source, "按照", "公办学校学生人均公用经费标准", "拨付相应的教育经费"⟩
theorem rule_309203bf7c3a_65 (e : Evidence) :
    review check_309203bf7c3a_65 e = .met ↔ fulfilled check_309203bf7c3a_65 e :=
  met_iff check_309203bf7c3a_65 e
example : tests check_309203bf7c3a_65 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四十九条（节选）　对无固定工资收入的代表执行代表职务，还应当根据实际情况给予适当补贴。
遵照依据核对
-/
def check_2469a33f4d6e_49 : Rule := ⟨"对无固定工资收入的代表执行代表职务，还", .source, "根据", "实际情况", "给予适当补贴"⟩
theorem rule_2469a33f4d6e_49 (e : Evidence) :
    review check_2469a33f4d6e_49 e = .met ↔ fulfilled check_2469a33f4d6e_49 e :=
  met_iff check_2469a33f4d6e_49 e
example : tests check_2469a33f4d6e_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十六条（节选）　市、区县（自治县）人民政府应当采取措施，整合各部门的信息资源，
明示途径核对
-/
def check_6021afe05ab6_26 : Rule := ⟨"市、区县（自治县）人民政府", .means, "采取", "措施", "整合各部门的信息资源"⟩
theorem rule_6021afe05ab6_26 (e : Evidence) :
    review check_6021afe05ab6_26 e = .met ↔ fulfilled check_6021afe05ab6_26 e :=
  met_iff check_6021afe05ab6_26 e
example : tests check_6021afe05ab6_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第九条（节选）　公共汽车客运专业规划应当与道路、铁路、航空、水路、城市轨道运输等规划相协调，
协调关系核对
-/
def check_e8bbcef12b25_9 : Rule := ⟨"公共汽车客运专业规划", .relation, "与", "道路、铁路、航空、水路、城市轨道运输等规划", "相协调"⟩
theorem rule_e8bbcef12b25_9 (e : Evidence) :
    review check_e8bbcef12b25_9 e = .met ↔ fulfilled check_e8bbcef12b25_9 e :=
  met_iff check_e8bbcef12b25_9 e
example : tests check_e8bbcef12b25_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第八条（节选）　招聘辅警应当按照公开、公平、竞争、择优的原则，严格聘用条件和程序。
遵照依据核对
-/
def check_bbf1aaed97cc_8 : Rule := ⟨"招聘辅警", .source, "按照", "公开、公平、竞争、择优的原则", "严格聘用条件和程序"⟩
theorem rule_bbf1aaed97cc_8 (e : Evidence) :
    review check_bbf1aaed97cc_8 e = .met ↔ fulfilled check_bbf1aaed97cc_8 e :=
  met_iff check_bbf1aaed97cc_8 e
example : tests check_bbf1aaed97cc_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第三十八条（节选）　公路管理机构应当根据其制定、核准的加固、改造方案，委托具有资质的单位对通行的公路桥梁、涵洞等设施进行加固、改造；
遵照依据核对
-/
def check_bd6e978d743a_38 : Rule := ⟨"公路管理机构", .source, "根据", "其制定、核准的加固、改造方案", "委托具有资质的单位对通行的公路桥梁、涵洞等设施进行加固、改造"⟩
theorem rule_bd6e978d743a_38 (e : Evidence) :
    review check_bd6e978d743a_38 e = .met ↔ fulfilled check_bd6e978d743a_38 e :=
  met_iff check_bd6e978d743a_38 e
example : tests check_bd6e978d743a_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第三十二条（节选）　从事犬只养殖、出售、诊疗、寄养、培训、理容等经营活动的，经营者应当采取措施，防止犬只伤人、扰民、影响环境卫生。
明示途径核对
-/
def check_94ba3c592b64_32 : Rule := ⟨"从事犬只养殖、出售、诊疗、寄养、培训、理容等经营活动的，经营者", .means, "采取", "措施", "防止犬只伤人、扰民、影响环境卫生"⟩
theorem rule_94ba3c592b64_32 (e : Evidence) :
    review check_94ba3c592b64_32 e = .met ↔ fulfilled check_94ba3c592b64_32 e :=
  met_iff check_94ba3c592b64_32 e
example : tests check_94ba3c592b64_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三十六条（节选）　施工单位在历史文化名城、名镇、名村、街区，传统风貌区和历史建筑保护范围内从事建设活动，应当采取有效措施，保障历史建筑安全，
明示途径核对
-/
def check_ddf2fb5a196c_36 : Rule := ⟨"施工单位在历史文化名城、名镇、名村、街区，传统风貌区和历史建筑保护范围内从事建设活动，", .means, "采取", "有效措施", "保障历史建筑安全"⟩
theorem rule_ddf2fb5a196c_36 (e : Evidence) :
    review check_ddf2fb5a196c_36 e = .met ↔ fulfilled check_ddf2fb5a196c_36 e :=
  met_iff check_ddf2fb5a196c_36 e
example : tests check_ddf2fb5a196c_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第六条（节选）　市台湾同胞投资企业协会应当依照法律、法规和章程开展活动，
遵照依据核对
-/
def check_da46986c004a_6 : Rule := ⟨"市台湾同胞投资企业协会", .source, "依照", "法律、法规和章程", "开展活动"⟩
theorem rule_da46986c004a_6 (e : Evidence) :
    review check_da46986c004a_6 e = .met ↔ fulfilled check_da46986c004a_6 e :=
  met_iff check_da46986c004a_6 e
example : tests check_da46986c004a_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第五十三条（节选）　区县（自治县）人大常委会和有关国家机关应当按照各自职责和信息数据共享、开放、利用的需要，参与数据库建设和维护。
遵照依据核对
-/
def check_db50c4654fe3_53 : Rule := ⟨"区县（自治县）人大常委会和有关国家机关", .source, "按照", "各自职责和信息数据共享、开放、利用的需要", "参与数据库建设和维护"⟩
theorem rule_db50c4654fe3_53 (e : Evidence) :
    review check_db50c4654fe3_53 e = .met ↔ fulfilled check_db50c4654fe3_53 e :=
  met_iff check_db50c4654fe3_53 e
example : tests check_db50c4654fe3_53 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第三条（节选）　市、区县（自治县）人民政府应当按照军民融合深度发展的要求，将国防动员工作纳入国民经济和社会发展计划，
遵照依据核对
-/
def check_b2f111a027c4_3 : Rule := ⟨"市、区县（自治县）人民政府", .source, "按照", "军民融合深度发展的要求", "将国防动员工作纳入国民经济和社会发展计划"⟩
theorem rule_b2f111a027c4_3 (e : Evidence) :
    review check_b2f111a027c4_3 e = .met ↔ fulfilled check_b2f111a027c4_3 e :=
  met_iff check_b2f111a027c4_3 e
example : tests check_b2f111a027c4_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第十五条（节选）　市、区县（自治县）人民政府统计机构和有关部门应当按照本级国防动员委员会专业办公室的要求，准确及时地提供有关统计资料。
遵照依据核对
-/
def check_b2f111a027c4_15 : Rule := ⟨"市、区县（自治县）人民政府统计机构和有关部门", .source, "按照", "本级国防动员委员会专业办公室的要求", "准确及时地提供有关统计资料"⟩
theorem rule_b2f111a027c4_15 (e : Evidence) :
    review check_b2f111a027c4_15 e = .met ↔ fulfilled check_b2f111a027c4_15 e :=
  met_iff check_b2f111a027c4_15 e
example : tests check_b2f111a027c4_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第十六条（节选）　承担国防科研生产、国防设施建设、国防交通保障等任务的企业事业单位，应当根据所担负的任务，有针对性地对职工进行国防教育。
遵照依据核对
-/
def check_ea413b64fcc3_16 : Rule := ⟨"承担国防科研生产、国防设施建设、国防交通保障等任务的企业事业单位，", .source, "根据", "所担负的任务", "有针对性地对职工进行国防教育"⟩
theorem rule_ea413b64fcc3_16 (e : Evidence) :
    review check_ea413b64fcc3_16 e = .met ↔ fulfilled check_ea413b64fcc3_16 e :=
  met_iff check_ea413b64fcc3_16 e
example : tests check_ea413b64fcc3_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第二十四条（节选）　地名标志的制作和设置，应当按照国家标准执行，
遵照依据核对
-/
def check_57ba35863e8a_24 : Rule := ⟨"地名标志的制作和设置，", .source, "按照", "国家标准", "执行"⟩
theorem rule_57ba35863e8a_24 (e : Evidence) :
    review check_57ba35863e8a_24 e = .met ↔ fulfilled check_57ba35863e8a_24 e :=
  met_iff check_57ba35863e8a_24 e
example : tests check_57ba35863e8a_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第十五条（节选）　相关责任单位应当按照规划开展相关工作，
遵照依据核对
-/
def check_6e1533977beb_15 : Rule := ⟨"相关责任单位", .source, "按照", "规划", "开展相关工作"⟩
theorem rule_6e1533977beb_15 (e : Evidence) :
    review check_6e1533977beb_15 e = .met ↔ fulfilled check_6e1533977beb_15 e :=
  met_iff check_6e1533977beb_15 e
example : tests check_6e1533977beb_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第三十条（节选）　民政部门应当按照政府信息公开要求，将最低生活保障标准、享受人数和保障金支付情况每年向社会公布。
遵照依据核对
-/
def check_5d91112b9b8a_30 : Rule := ⟨"民政部门", .source, "按照", "政府信息公开要求", "将最低生活保障标准、享受人数和保障金支付情况每年向社会公布"⟩
theorem rule_5d91112b9b8a_30 (e : Evidence) :
    review check_5d91112b9b8a_30 e = .met ↔ fulfilled check_5d91112b9b8a_30 e :=
  met_iff check_5d91112b9b8a_30 e
example : tests check_5d91112b9b8a_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第二十八条（节选）　天然气经营企业不能正常经营、影响天然气用户用气的，天然气管理部门应当采取调配供气量、临时指定经营企业、临时接管等应对措施，保障天然气用户正常用气。
明示途径核对
-/
def check_bb459f0b56b4_28 : Rule := ⟨"天然气经营企业不能正常经营、影响天然气用户用气的，天然气管理部门", .means, "采取", "调配供气量、临时指定经营企业、临时接管等应对措施", "保障天然气用户正常用气"⟩
theorem rule_bb459f0b56b4_28 (e : Evidence) :
    review check_bb459f0b56b4_28 e = .met ↔ fulfilled check_bb459f0b56b4_28 e :=
  met_iff check_bb459f0b56b4_28 e
example : tests check_bb459f0b56b4_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第四十二条（节选）　管道天然气经营企业应当按照供用气合同的约定，对天然气单位用户的天然气设施承担相应的管理责任。
遵照依据核对
-/
def check_bb459f0b56b4_42 : Rule := ⟨"管道天然气经营企业", .source, "按照", "供用气合同的约定", "对天然气单位用户的天然气设施承担相应的管理责任"⟩
theorem rule_bb459f0b56b4_42 (e : Evidence) :
    review check_bb459f0b56b4_42 e = .met ↔ fulfilled check_bb459f0b56b4_42 e :=
  met_iff check_bb459f0b56b4_42 e
example : tests check_bb459f0b56b4_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第五十八条（节选）　市、区县（自治县）人民政府应当按照国家有关规定，对在生产安全事故应急救援中伤亡的人员及时给予救治和抚恤；
遵照依据核对
-/
def check_a76a38920ba6_58 : Rule := ⟨"市、区县（自治县）人民政府", .source, "按照", "国家有关规定", "对在生产安全事故应急救援中伤亡的人员及时给予救治和抚恤"⟩
theorem rule_a76a38920ba6_58 (e : Evidence) :
    review check_a76a38920ba6_58 e = .met ↔ fulfilled check_a76a38920ba6_58 e :=
  met_iff check_a76a38920ba6_58 e
example : tests check_a76a38920ba6_58 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十八条（节选）　无固定工资收入的代表依法执行代表职务，还应当根据实际情况给予适当补贴。
遵照依据核对
-/
def check_a75e051f3c19_48 : Rule := ⟨"无固定工资收入的代表依法执行代表职务，还", .source, "根据", "实际情况", "给予适当补贴"⟩
theorem rule_a75e051f3c19_48 (e : Evidence) :
    review check_a75e051f3c19_48 e = .met ↔ fulfilled check_a75e051f3c19_48 e :=
  met_iff check_a75e051f3c19_48 e
example : tests check_a75e051f3c19_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第六十八条（节选）　市、区县（自治县）人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_a75e051f3c19_68 : Rule := ⟨"市、区县（自治县）人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_a75e051f3c19_68 (e : Evidence) :
    review check_a75e051f3c19_68 e = .met ↔ fulfilled check_a75e051f3c19_68 e :=
  met_iff check_a75e051f3c19_68 e
example : tests check_a75e051f3c19_68 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第十条（节选）　市、区县（自治县）人民政府应当采取措施，鼓励和支持公民、法人和其他组织参与公共文化服务，
明示途径核对
-/
def check_e5e70d0fa486_10 : Rule := ⟨"市、区县（自治县）人民政府", .means, "采取", "措施", "鼓励和支持公民、法人和其他组织参与公共文化服务"⟩
theorem rule_e5e70d0fa486_10 (e : Evidence) :
    review check_e5e70d0fa486_10 e = .met ↔ fulfilled check_e5e70d0fa486_10 e :=
  met_iff check_e5e70d0fa486_10 e
example : tests check_e5e70d0fa486_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第二十六条（节选）　制作城市地图、开发公众服务平台、建设公共交通站台及其相应报站系统、设置道路交通标志和道路标牌等，应当结合公共文化设施特点和分布情况，将涉及的主要公共文化设施相关信息免费列入其内容。
结合情形核对
-/
def check_e5e70d0fa486_26 : Rule := ⟨"制作城市地图、开发公众服务平台、建设公共交通站台及其相应报站系统、设置道路交通标志和道路标牌等，", .circumstance, "结合", "公共文化设施特点和分布情况", "将涉及的主要公共文化设施相关信息免费列入其内容"⟩
theorem rule_e5e70d0fa486_26 (e : Evidence) :
    review check_e5e70d0fa486_26 e = .met ↔ fulfilled check_e5e70d0fa486_26 e :=
  met_iff check_e5e70d0fa486_26 e
example : tests check_e5e70d0fa486_26 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第四十一条（节选）　市级财政应当通过转移支付等方式，重点支持革命老区、民族地区、边远地区、欠发达地区等公共文化薄弱地区开展公共文化服务。
明示途径核对
-/
def check_e5e70d0fa486_41 : Rule := ⟨"市级财政", .means, "通过", "转移支付等方式", "重点支持革命老区、民族地区、边远地区、欠发达地区等公共文化薄弱地区开展公共文化服务"⟩
theorem rule_e5e70d0fa486_41 (e : Evidence) :
    review check_e5e70d0fa486_41 e = .met ↔ fulfilled check_e5e70d0fa486_41 e :=
  met_iff check_e5e70d0fa486_41 e
example : tests check_e5e70d0fa486_41 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第五条（节选）　学校应当通过教职工代表大会等组织形式，保障教师参与民主管理和监督。
明示途径核对
-/
def check_24fccb016346_5 : Rule := ⟨"学校", .means, "通过", "教职工代表大会等组织形式", "保障教师参与民主管理和监督"⟩
theorem rule_24fccb016346_5 (e : Evidence) :
    review check_24fccb016346_5 e = .met ↔ fulfilled check_24fccb016346_5 e :=
  met_iff check_24fccb016346_5 e
example : tests check_24fccb016346_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第十二条（节选）　崩塌、滑坡危险区和泥石流易发区的划定，应当与地质灾害防治规划确定的地质灾害易发区、重点防治区相衔接。
衔接关系核对
-/
def check_8216a44c56b8_12 : Rule := ⟨"崩塌、滑坡危险区和泥石流易发区的划定，", .relation, "与", "地质灾害防治规划确定的地质灾害易发区、重点防治区", "相衔接"⟩
theorem rule_8216a44c56b8_12 (e : Evidence) :
    review check_8216a44c56b8_12 e = .met ↔ fulfilled check_8216a44c56b8_12 e :=
  met_iff check_8216a44c56b8_12 e
example : tests check_8216a44c56b8_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第十九条（节选）　区县（自治县）人民政府及迁建单位和居民应当按照城镇迁建规划进行迁建，
遵照依据核对
-/
def check_540e00300e52_19 : Rule := ⟨"区县（自治县）人民政府及迁建单位和居民", .source, "按照", "城镇迁建规划", "进行迁建"⟩
theorem rule_540e00300e52_19 (e : Evidence) :
    review check_540e00300e52_19 e = .met ↔ fulfilled check_540e00300e52_19 e :=
  met_iff check_540e00300e52_19 e
example : tests check_540e00300e52_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十七条（节选）　移民资金的拨付必须按年度移民投资计划进行。
遵照依据核对
-/
def check_540e00300e52_47 : Rule := ⟨"移民资金的拨付", .source, "按", "年度移民投资计划", "进行"⟩
theorem rule_540e00300e52_47 (e : Evidence) :
    review check_540e00300e52_47 e = .met ↔ fulfilled check_540e00300e52_47 e :=
  met_iff check_540e00300e52_47 e
example : tests check_540e00300e52_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第十八条（节选）　市政设施养护维修及相关经费应当按照国家有关规定和标准纳入各级财政预算，实行专款专用。
遵照依据核对
-/
def check_c13323a40263_18 : Rule := ⟨"市政设施养护维修及相关经费", .source, "按照", "国家有关规定和标准纳入各级财政预算", "实行专款专用"⟩
theorem rule_c13323a40263_18 (e : Evidence) :
    review check_c13323a40263_18 e = .met ↔ fulfilled check_c13323a40263_18 e :=
  met_iff check_c13323a40263_18 e
example : tests check_c13323a40263_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第十五条（节选）　住房城乡建设主管部门应当按照规定核发和管理资质证书，
遵照依据核对
-/
def check_9502480e74c6_15 : Rule := ⟨"住房城乡建设主管部门", .source, "按照", "规定", "核发和管理资质证书"⟩
theorem rule_9502480e74c6_15 (e : Evidence) :
    review check_9502480e74c6_15 e = .met ↔ fulfilled check_9502480e74c6_15 e :=
  met_iff check_9502480e74c6_15 e
example : tests check_9502480e74c6_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第十六条（节选）　施工单位、监理单位应当按照国家和本市有关建筑节能要求、建筑节能强制性标准和施工图设计文件进行施工、监理。
遵照依据核对
-/
def check_16d9b2888cc0_16 : Rule := ⟨"施工单位、监理单位", .source, "按照", "国家和本市有关建筑节能要求、建筑节能强制性标准和施工图设计文件", "进行施工、监理"⟩
theorem rule_16d9b2888cc0_16 (e : Evidence) :
    review check_16d9b2888cc0_16 e = .met ↔ fulfilled check_16d9b2888cc0_16 e :=
  met_iff check_16d9b2888cc0_16 e
example : tests check_16d9b2888cc0_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第七条（节选）　设置户外广告，应当根据城市风貌、格局和区域功能、道路特点等统一规划，保证城市容貌的整洁、美观。
遵照依据核对
-/
def check_48c03fe9e630_7 : Rule := ⟨"设置户外广告，", .source, "根据", "城市风貌、格局和区域功能、道路特点等统一规划", "保证城市容貌的整洁、美观"⟩
theorem rule_48c03fe9e630_7 (e : Evidence) :
    review check_48c03fe9e630_7 e = .met ↔ fulfilled check_48c03fe9e630_7 e :=
  met_iff check_48c03fe9e630_7 e
example : tests check_48c03fe9e630_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第三十九条（节选）　开标应当按照招标文件规定的时间、地点、方式公开进行。
遵照依据核对
-/
def check_52e643524797_39 : Rule := ⟨"开标", .source, "按照", "招标文件规定的时间、地点、方式", "公开进行"⟩
theorem rule_52e643524797_39 (e : Evidence) :
    review check_52e643524797_39 e = .met ↔ fulfilled check_52e643524797_39 e :=
  met_iff check_52e643524797_39 e
example : tests check_52e643524797_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第五十一条（节选）　中标人应当按照合同约定履行义务，
遵照依据核对
-/
def check_52e643524797_51 : Rule := ⟨"中标人", .source, "按照", "合同约定", "履行义务"⟩
theorem rule_52e643524797_51 (e : Evidence) :
    review check_52e643524797_51 e = .met ↔ fulfilled check_52e643524797_51 e :=
  met_iff check_52e643524797_51 e
example : tests check_52e643524797_51 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第二十条（节选）　本市各类中等学校、高等院校应当按照国家政策和本市有关规定，对少数民族考生在录取标准和条件方面给予适当照顾。
遵照依据核对
-/
def check_e64bb3ae9cd4_20 : Rule := ⟨"本市各类中等学校、高等院校", .source, "按照", "国家政策和本市有关规定", "对少数民族考生在录取标准和条件方面给予适当照顾"⟩
theorem rule_e64bb3ae9cd4_20 (e : Evidence) :
    review check_e64bb3ae9cd4_20 e = .met ↔ fulfilled check_e64bb3ae9cd4_20 e :=
  met_iff check_e64bb3ae9cd4_20 e
example : tests check_e64bb3ae9cd4_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第二十四条（节选）　云服务商应当按照相关法律、法规规定，为其服务所承载的数据以及业务系统提供相应的数据安全防护能力，
遵照依据核对
-/
def check_6bd4072b5580_24 : Rule := ⟨"云服务商", .source, "按照", "相关法律、法规规定", "为其服务所承载的数据以及业务系统提供相应的数据安全防护能力"⟩
theorem rule_6bd4072b5580_24 (e : Evidence) :
    review check_6bd4072b5580_24 e = .met ↔ fulfilled check_6bd4072b5580_24 e :=
  met_iff check_6bd4072b5580_24 e
example : tests check_6bd4072b5580_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四十二条（节选）　规划自然资源、住房城乡建设、城市管理、农业农村等部门规划建设城乡基础设施、公共服务设施、公益广告设施等，应当与文明行为促进工作相协调。
协调关系核对
-/
def check_5d1e7e210deb_42 : Rule := ⟨"规划自然资源、住房城乡建设、城市管理、农业农村等部门规划建设城乡基础设施、公共服务设施、公益广告设施等，", .relation, "与", "文明行为促进工作", "相协调"⟩
theorem rule_5d1e7e210deb_42 (e : Evidence) :
    review check_5d1e7e210deb_42 e = .met ↔ fulfilled check_5d1e7e210deb_42 e :=
  met_iff check_5d1e7e210deb_42 e
example : tests check_5d1e7e210deb_42 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第五十条（节选）　市、区县（自治县）人民代表大会常务委员会应当通过听取和审议专项工作报告、开展执法检查等方式，加强对文明行为促进工作的监督检查。
明示途径核对
-/
def check_5d1e7e210deb_50 : Rule := ⟨"市、区县（自治县）人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、开展执法检查等方式", "加强对文明行为促进工作的监督检查"⟩
theorem rule_5d1e7e210deb_50 (e : Evidence) :
    review check_5d1e7e210deb_50 e = .met ↔ fulfilled check_5d1e7e210deb_50 e :=
  met_iff check_5d1e7e210deb_50 e
example : tests check_5d1e7e210deb_50 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第八条（节选）　村镇供水规划应当与村镇规划、城市供水规划等有关规划相衔接。
衔接关系核对
-/
def check_c4c5ea623b58_8 : Rule := ⟨"村镇供水规划", .relation, "与", "村镇规划、城市供水规划等有关规划", "相衔接"⟩
theorem rule_c4c5ea623b58_8 (e : Evidence) :
    review check_c4c5ea623b58_8 e = .met ↔ fulfilled check_c4c5ea623b58_8 e :=
  met_iff check_c4c5ea623b58_8 e
example : tests check_c4c5ea623b58_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第八条（节选）　有关行业协会商会应当依照法律、法规和章程，发挥协调和自律作用，
遵照依据核对
-/
def check_b9136bcbbbc2_8 : Rule := ⟨"有关行业协会商会", .source, "依照", "法律、法规和章程", "发挥协调和自律作用"⟩
theorem rule_b9136bcbbbc2_8 (e : Evidence) :
    review check_b9136bcbbbc2_8 e = .met ↔ fulfilled check_b9136bcbbbc2_8 e :=
  met_iff check_b9136bcbbbc2_8 e
example : tests check_b9136bcbbbc2_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第三十一条（节选）　水上交通安全事故发生后，海事管理机构应当采取有效措施，保障航路畅通，
明示途径核对
-/
def check_9ab1719119f5_31 : Rule := ⟨"水上交通安全事故发生后，海事管理机构", .means, "采取", "有效措施", "保障航路畅通"⟩
theorem rule_9ab1719119f5_31 (e : Evidence) :
    review check_9ab1719119f5_31 e = .met ↔ fulfilled check_9ab1719119f5_31 e :=
  met_iff check_9ab1719119f5_31 e
example : tests check_9ab1719119f5_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第九条（节选）　修改水文站网建设规划，应当按照规划编制程序报原批准机关批准。
遵照依据核对
-/
def check_0a720ed8e961_9 : Rule := ⟨"修改水文站网建设规划，", .source, "按照", "规划", "编制程序报原批准机关批准"⟩
theorem rule_0a720ed8e961_9 (e : Evidence) :
    review check_0a720ed8e961_9 e = .met ↔ fulfilled check_0a720ed8e961_9 e :=
  met_iff check_0a720ed8e961_9 e
example : tests check_0a720ed8e961_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第十四条（节选）　区县（自治县）人民政府应当采取有效措施，确保重点水污染物排放总量控制在核定指标内。
明示途径核对
-/
def check_a2ce1adef102_14 : Rule := ⟨"区县（自治县）人民政府", .means, "采取", "有效措施", "确保重点水污染物排放总量控制在核定指标内"⟩
theorem rule_a2ce1adef102_14 (e : Evidence) :
    review check_a2ce1adef102_14 e = .met ↔ fulfilled check_a2ce1adef102_14 e :=
  met_iff check_a2ce1adef102_14 e
example : tests check_a2ce1adef102_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第十一条（节选）　各级人民政府及有关部门和单位应当采取有效措施，加强水资源保护和水污染防治的监督管理，
明示途径核对
-/
def check_53a67d8c3adb_11 : Rule := ⟨"各级人民政府及有关部门和单位", .means, "采取", "有效措施", "加强水资源保护和水污染防治的监督管理"⟩
theorem rule_53a67d8c3adb_11 (e : Evidence) :
    review check_53a67d8c3adb_11 e = .met ↔ fulfilled check_53a67d8c3adb_11 e :=
  met_iff check_53a67d8c3adb_11 e
example : tests check_53a67d8c3adb_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第三十七条（节选）　供水价格应当按照补偿成本、合理收益、优质优价、公平负担的原则确定，
遵照依据核对
-/
def check_53a67d8c3adb_37 : Rule := ⟨"供水价格", .source, "按照", "补偿成本、合理收益、优质优价、公平负担的原则", "确定"⟩
theorem rule_53a67d8c3adb_37 (e : Evidence) :
    review check_53a67d8c3adb_37 e = .met ↔ fulfilled check_53a67d8c3adb_37 e :=
  met_iff check_53a67d8c3adb_37 e
example : tests check_53a67d8c3adb_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第十七条（节选）　城市规划区的河道治理工程，应当与城市景观、休闲娱乐、历史人文等功能相结合。
结合关系核对
-/
def check_d67616795869_17 : Rule := ⟨"城市规划区的河道治理工程，", .relation, "与", "城市景观、休闲娱乐、历史人文等功能", "相结合"⟩
theorem rule_d67616795869_17 (e : Evidence) :
    review check_d67616795869_17 e = .met ↔ fulfilled check_d67616795869_17 e :=
  met_iff check_d67616795869_17 e
example : tests check_d67616795869_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第五条（节选）　各级人民法院应当采取措施，方便消费者诉讼。
明示途径核对
-/
def check_04601ef9c3f2_5 : Rule := ⟨"各级人民法院", .means, "采取", "措施", "方便消费者诉讼"⟩
theorem rule_04601ef9c3f2_5 (e : Evidence) :
    review check_04601ef9c3f2_5 e = .met ↔ fulfilled check_04601ef9c3f2_5 e :=
  met_iff check_04601ef9c3f2_5 e
example : tests check_04601ef9c3f2_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十五条（节选）　从事摄影业的经营者应当按照其与消费者约定的质量、数量、时间等内容提供拍摄、印放照片、冲洗胶卷等服务。
遵照依据核对
-/
def check_04601ef9c3f2_25 : Rule := ⟨"从事摄影业的经营者", .source, "按照", "其与消费者约定的质量、数量、时间等内容", "提供拍摄、印放照片、冲洗胶卷等服务"⟩
theorem rule_04601ef9c3f2_25 (e : Evidence) :
    review check_04601ef9c3f2_25 e = .met ↔ fulfilled check_04601ef9c3f2_25 e :=
  met_iff check_04601ef9c3f2_25 e
example : tests check_04601ef9c3f2_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第二十七条（节选）　生态环境主管部门应当根据核定的重点污染物排放指标、区域的生态环境质量状况和重点污染物削减要求，将重点污染物排放指标进行分配，
遵照依据核对
-/
def check_35b3ceb95a12_27 : Rule := ⟨"生态环境主管部门", .source, "根据", "核定的重点污染物排放指标、区域的生态环境质量状况和重点污染物削减要求", "将重点污染物排放指标进行分配"⟩
theorem rule_35b3ceb95a12_27 (e : Evidence) :
    review check_35b3ceb95a12_27 e = .met ↔ fulfilled check_35b3ceb95a12_27 e :=
  met_iff check_35b3ceb95a12_27 e
example : tests check_35b3ceb95a12_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十五条（节选）　市、区县（自治县）人民政府及其有关部门应当结合本地特色，开展信用城市、信用乡镇（街道）、信用村居（社区）等示范创建活动，
结合情形核对
-/
def check_380fb232551f_15 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", .circumstance, "结合", "本地特色", "开展信用城市、信用乡镇（街道）、信用村居（社区）等示范创建活动"⟩
theorem rule_380fb232551f_15 (e : Evidence) :
    review check_380fb232551f_15 e = .met ↔ fulfilled check_380fb232551f_15 e :=
  met_iff check_380fb232551f_15 e
example : tests check_380fb232551f_15 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第十五条（节选）　报社、杂志社、电台、电视台、电影院以及从事网络、移动通讯、公共显示屏等信息服务的单位，应当根据禁毒工作需要，刊登、播放禁毒公益广告和禁毒节目，
遵照依据核对
-/
def check_ed1e06f43f4a_15 : Rule := ⟨"报社、杂志社、电台、电视台、电影院以及从事网络、移动通讯、公共显示屏等信息服务的单位，", .source, "根据", "禁毒工作需要", "刊登、播放禁毒公益广告和禁毒节目"⟩
theorem rule_ed1e06f43f4a_15 (e : Evidence) :
    review check_ed1e06f43f4a_15 e = .met ↔ fulfilled check_ed1e06f43f4a_15 e :=
  met_iff check_ed1e06f43f4a_15 e
example : tests check_ed1e06f43f4a_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五十二条（节选）　区县（自治县）人民政府应当按照财政事权和支出责任划分原则，重点支持服务本地、基层的技术开发和转化应用。
遵照依据核对
-/
def check_5d8cb914bc4c_52 : Rule := ⟨"区县（自治县）人民政府", .source, "按照", "财政事权和支出责任划分原则", "重点支持服务本地、基层的技术开发和转化应用"⟩
theorem rule_5d8cb914bc4c_52 (e : Evidence) :
    review check_5d8cb914bc4c_52 e = .met ↔ fulfilled check_5d8cb914bc4c_52 e :=
  met_iff check_5d8cb914bc4c_52 e
example : tests check_5d8cb914bc4c_52 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第十四条（节选）　统计调查应当按照统计调查制度组织实施。
遵照依据核对
-/
def check_842985b7e795_14 : Rule := ⟨"统计调查", .source, "按照", "统计调查制度", "组织实施"⟩
theorem rule_842985b7e795_14 (e : Evidence) :
    review check_842985b7e795_14 e = .met ↔ fulfilled check_842985b7e795_14 e :=
  met_iff check_842985b7e795_14 e
example : tests check_842985b7e795_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第十九条（节选）　国土绿化必须按照技术规程进行，
遵照依据核对
-/
def check_6a51f6bb66ea_19 : Rule := ⟨"国土绿化", .source, "按照", "技术规程", "进行"⟩
theorem rule_6a51f6bb66ea_19 (e : Evidence) :
    review check_6a51f6bb66ea_19 e = .met ↔ fulfilled check_6a51f6bb66ea_19 e :=
  met_iff check_6a51f6bb66ea_19 e
example : tests check_6a51f6bb66ea_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六条（节选）　市、区县（自治县）人民政府应当采取措施，健全保障老年人权益的各项制度，
明示途径核对
-/
def check_829fc067c267_6 : Rule := ⟨"市、区县（自治县）人民政府", .means, "采取", "措施", "健全保障老年人权益的各项制度"⟩
theorem rule_829fc067c267_6 (e : Evidence) :
    review check_829fc067c267_6 e = .met ↔ fulfilled check_829fc067c267_6 e :=
  met_iff check_829fc067c267_6 e
example : tests check_829fc067c267_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第五条（节选）　市蚕种管理机构应当根据全市蚕业发展，编制蚕种计划，
遵照依据核对
-/
def check_bc4b0a915e8e_5 : Rule := ⟨"市蚕种管理机构", .source, "根据", "全市蚕业发展", "编制蚕种计划"⟩
theorem rule_bc4b0a915e8e_5 (e : Evidence) :
    review check_bc4b0a915e8e_5 e = .met ↔ fulfilled check_bc4b0a915e8e_5 e :=
  met_iff check_bc4b0a915e8e_5 e
example : tests check_bc4b0a915e8e_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第八条（节选）　向国外提供（包括交换和出售）蚕品种资源，必须按国家有关种质资源对外交流的规定办理。
遵照依据核对
-/
def check_bc4b0a915e8e_8 : Rule := ⟨"向国外提供（包括交换和出售）蚕品种资源，", .source, "按", "国家有关种质资源对外交流的规定", "办理"⟩
theorem rule_bc4b0a915e8e_8 (e : Evidence) :
    review check_bc4b0a915e8e_8 e = .met ↔ fulfilled check_bc4b0a915e8e_8 e :=
  met_iff check_bc4b0a915e8e_8 e
example : tests check_bc4b0a915e8e_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第二十一条（节选）　迁改进度应当与轨道交通建设进度相匹配。
匹配关系核对
-/
def check_ffbbccced29c_21 : Rule := ⟨"迁改进度", .relation, "与", "轨道交通建设进度", "相匹配"⟩
theorem rule_ffbbccced29c_21 (e : Evidence) :
    review check_ffbbccced29c_21 e = .met ↔ fulfilled check_ffbbccced29c_21 e :=
  met_iff check_ffbbccced29c_21 e
example : tests check_ffbbccced29c_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第十一条（节选）　机动车所有人、管理人和驾驶人应当按照国家机动车安全技术标准和本市有关规定，对车辆进行维护和保养，
遵照依据核对
-/
def check_01e10a361e8c_11 : Rule := ⟨"机动车所有人、管理人和驾驶人", .source, "按照", "国家机动车安全技术标准和本市有关规定", "对车辆进行维护和保养"⟩
theorem rule_01e10a361e8c_11 (e : Evidence) :
    review check_01e10a361e8c_11 e = .met ↔ fulfilled check_01e10a361e8c_11 e :=
  met_iff check_01e10a361e8c_11 e
example : tests check_01e10a361e8c_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第二十一条（节选）　网络预约出租汽车车辆所有人、驾驶员应当通过取得经营许可的网络预约出租汽车服务平台提供运营服务。
明示途径核对
-/
def check_054a00526d21_21 : Rule := ⟨"网络预约出租汽车车辆所有人、驾驶员", .means, "通过", "取得经营许可的网络预约出租汽车服务平台", "提供运营服务"⟩
theorem rule_054a00526d21_21 (e : Evidence) :
    review check_054a00526d21_21 e = .met ↔ fulfilled check_054a00526d21_21 e :=
  met_iff check_054a00526d21_21 e
example : tests check_054a00526d21_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第十二条（节选）　邮政设施应当按照国家规定的标准设置。
遵照依据核对
-/
def check_579a902cfc87_12 : Rule := ⟨"邮政设施", .source, "按照", "国家规定的标准", "设置"⟩
theorem rule_579a902cfc87_12 (e : Evidence) :
    review check_579a902cfc87_12 e = .met ↔ fulfilled check_579a902cfc87_12 e :=
  met_iff check_579a902cfc87_12 e
example : tests check_579a902cfc87_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第十三条（节选）　市、区县（自治县）人民政府应当按照基本公共服务均等化的要求，重点扶持农村边远地区、三峡库区、脱贫地区和少数民族地区邮政设施的建设。
遵照依据核对
-/
def check_579a902cfc87_13 : Rule := ⟨"市、区县（自治县）人民政府", .source, "按照", "基本公共服务均等化的要求", "重点扶持农村边远地区、三峡库区、脱贫地区和少数民族地区邮政设施的建设"⟩
theorem rule_579a902cfc87_13 (e : Evidence) :
    review check_579a902cfc87_13 e = .met ↔ fulfilled check_579a902cfc87_13 e :=
  met_iff check_579a902cfc87_13 e
example : tests check_579a902cfc87_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第七条（节选）　图书馆、文化馆（站）、博物馆、美术馆、科技馆等公共文化机构和非物质文化遗产学术研究机构、保护机构、高等院校以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当根据各自业务范围，开展非物质文化遗产整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示。
遵照依据核对
-/
def check_004e049e1fa0_7 : Rule := ⟨"图书馆、文化馆（站）、博物馆、美术馆、科技馆等公共文化机构和非物质文化遗产学术研究机构、保护机构、高等院校以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，", .source, "根据", "各自业务范围", "开展非物质文化遗产整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示"⟩
theorem rule_004e049e1fa0_7 (e : Evidence) :
    review check_004e049e1fa0_7 e = .met ↔ fulfilled check_004e049e1fa0_7 e :=
  met_iff check_004e049e1fa0_7 e
example : tests check_004e049e1fa0_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三十二条（节选）　市、区县（自治县）人民政府应当根据需要支持设立非物质文化遗产展示场所，
遵照依据核对
-/
def check_004e049e1fa0_32 : Rule := ⟨"市、区县（自治县）人民政府", .source, "根据", "需要", "支持设立非物质文化遗产展示场所"⟩
theorem rule_004e049e1fa0_32 (e : Evidence) :
    review check_004e049e1fa0_32 e = .met ↔ fulfilled check_004e049e1fa0_32 e :=
  met_iff check_004e049e1fa0_32 e
example : tests check_004e049e1fa0_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第八条（节选）　人民检察院、人民法院应当按照各自职责，采用适合未成年人身心特点的办案措施，
遵照依据核对
-/
def check_da9d7d22325c_8 : Rule := ⟨"人民检察院、人民法院", .source, "按照", "各自职责", "采用适合未成年人身心特点的办案措施"⟩
theorem rule_da9d7d22325c_8 (e : Evidence) :
    review check_da9d7d22325c_8 e = .met ↔ fulfilled check_da9d7d22325c_8 e :=
  met_iff check_da9d7d22325c_8 e
example : tests check_da9d7d22325c_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第十四条（节选）　政府、社会、学校和家庭应当根据不同年龄未成年人的生理、心理特点，对未成年人加强社会主义核心价值观教育，
遵照依据核对
-/
def check_da9d7d22325c_14 : Rule := ⟨"政府、社会、学校和家庭", .source, "根据", "不同年龄未成年人的生理、心理特点", "对未成年人加强社会主义核心价值观教育"⟩
theorem rule_da9d7d22325c_14 (e : Evidence) :
    review check_da9d7d22325c_14 e = .met ↔ fulfilled check_da9d7d22325c_14 e :=
  met_iff check_da9d7d22325c_14 e
example : tests check_da9d7d22325c_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第三十条（节选）　风景名胜区内的建设工程和人造景观，其布局、体量、造型、风格、色调、用材等，应当与景区生态环境、周围景观相协调，
协调关系核对
-/
def check_582f013a7e63_30 : Rule := ⟨"风景名胜区内的建设工程和人造景观，其布局、体量、造型、风格、色调、用材等，", .relation, "与", "景区生态环境、周围景观", "相协调"⟩
theorem rule_582f013a7e63_30 (e : Evidence) :
    review check_582f013a7e63_30 e = .met ↔ fulfilled check_582f013a7e63_30 e :=
  met_iff check_582f013a7e63_30 e
example : tests check_582f013a7e63_30 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
