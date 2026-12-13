import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二十三条（节选）　自贸试验区应当对外商投资实行准入前国民待遇加负面清单管理制度，
对字限定与同案行为核对
-/
def check_9698b9dfea35_23 : Rule :=
  ⟨"自贸试验区", false, .regarding, "外商投资", "实行", "准入前国民待遇加负面清单管理制度"⟩
theorem rule_9698b9dfea35_23 (e : Evidence) :
    review check_9698b9dfea35_23 e = .matched ↔ confirmed check_9698b9dfea35_23 e :=
  matched_iff check_9698b9dfea35_23 e
example : tests check_9698b9dfea35_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十六条（节选）　省人民代表大会常务委员会对报请批准的法规，应当对其合法性进行审查，
对字限定与同案行为核对
-/
def check_f6f074ff7291_56 : Rule :=
  ⟨"省人民代表大会常务委员会对报请批准的法规，", false, .regarding, "其合法性", "进行", "审查"⟩
theorem rule_f6f074ff7291_56 (e : Evidence) :
    review check_f6f074ff7291_56 e = .matched ↔ confirmed check_f6f074ff7291_56 e :=
  matched_iff check_f6f074ff7291_56 e
example : tests check_f6f074ff7291_56 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七十六条（节选）　有关专门委员会或者工作委员会可以对编制立法规划、立法计划进行调查研究，
对字限定与同案行为核对
-/
def check_f6f074ff7291_76 : Rule :=
  ⟨"有关专门委员会或者工作委员会", true, .regarding, "编制立法规划、立法计划", "进行", "调查研究"⟩
theorem rule_f6f074ff7291_76 (e : Evidence) :
    review check_f6f074ff7291_76 e = .matched ↔ confirmed check_f6f074ff7291_76 e :=
  matched_iff check_f6f074ff7291_76 e
example : tests check_f6f074ff7291_76 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第九十条（节选）　省人民代表大会常务委员会有关工作委员会，可以对有关法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_f6f074ff7291_90 : Rule :=
  ⟨"省人民代表大会常务委员会有关工作委员会，", true, .regarding, "有关法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_f6f074ff7291_90 (e : Evidence) :
    review check_f6f074ff7291_90 e = .matched ↔ confirmed check_f6f074ff7291_90 e :=
  matched_iff check_f6f074ff7291_90 e
example : tests check_f6f074ff7291_90 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第二十八条（节选）　省人民代表大会举行会议时，主席团、省人民代表大会常务委员会、各专门委员会、省人民政府、省监察委员会、省高级人民法院、省人民检察院，可以向省人民代表大会提出属于省人民代表大会职权范围内的议案，
向字限定与同案行为核对
-/
def check_718df954bca4_28 : Rule :=
  ⟨"省人民代表大会举行会议时，主席团、省人民代表大会常务委员会、各专门委员会、省人民政府、省监察委员会、省高级人民法院、省人民检察院，", true, .toward, "省人民代表大会", "提出", "属于省人民代表大会职权范围内的议案"⟩
theorem rule_718df954bca4_28 (e : Evidence) :
    review check_718df954bca4_28 e = .matched ↔ confirmed check_718df954bca4_28 e :=
  matched_iff check_718df954bca4_28 e
example : tests check_718df954bca4_28 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第八条（节选）　企业应当在开业之日起一年内召开首次职工代表大会。
在字限定与同案行为核对
-/
def check_a57eea822575_8 : Rule :=
  ⟨"企业", false, .setting, "开业之日起一年内", "召开", "首次职工代表大会"⟩
theorem rule_a57eea822575_8 (e : Evidence) :
    review check_a57eea822575_8 e = .matched ↔ confirmed check_a57eea822575_8 e :=
  matched_iff check_a57eea822575_8 e
example : tests check_a57eea822575_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第十六条（节选）　根据农业机械生产者或者销售者的委托，农业机械试验鉴定机构可以对农业机械产品进行适用性、安全性和可靠性检测，
对字限定与同案行为核对
-/
def check_ad99656251ee_16 : Rule :=
  ⟨"根据农业机械生产者或者销售者的委托，农业机械试验鉴定机构", true, .regarding, "农业机械产品", "进行", "适用性、安全性和可靠性检测"⟩
theorem rule_ad99656251ee_16 (e : Evidence) :
    review check_ad99656251ee_16 e = .matched ↔ confirmed check_ad99656251ee_16 e :=
  matched_iff check_ad99656251ee_16 e
example : tests check_ad99656251ee_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第二十七条（节选）　专业从事畜禽饲养和农畜产品加工的单位和个人，应当对粪便、废水和其他废弃物进行综合利用和无害化处理，
对字限定与同案行为核对
-/
def check_41386f0ad75b_27 : Rule :=
  ⟨"专业从事畜禽饲养和农畜产品加工的单位和个人，", false, .regarding, "粪便、废水和其他废弃物", "进行", "综合利用和无害化处理"⟩
theorem rule_41386f0ad75b_27 (e : Evidence) :
    review check_41386f0ad75b_27 e = .matched ↔ confirmed check_41386f0ad75b_27 e :=
  matched_iff check_41386f0ad75b_27 e
example : tests check_41386f0ad75b_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第十一条（节选）　发生劳动人事争议时，劳动者可以与用人单位协商，
与字限定与同案行为核对
-/
def check_5546a2343297_11 : Rule :=
  ⟨"发生劳动人事争议时，劳动者", true, .withParty, "用人单位", "协商", ""⟩
theorem rule_5546a2343297_11 (e : Evidence) :
    review check_5546a2343297_11 e = .matched ↔ confirmed check_5546a2343297_11 e :=
  matched_iff check_5546a2343297_11 e
example : tests check_5546a2343297_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第二十一条（节选）　常务委员会根据情况可以对专项工作报告进行满意度测评。
对字限定与同案行为核对
-/
def check_4c700194e7f5_21 : Rule :=
  ⟨"常务委员会根据情况", true, .regarding, "专项工作报告", "进行", "满意度测评"⟩
theorem rule_4c700194e7f5_21 (e : Evidence) :
    review check_4c700194e7f5_21 e = .matched ↔ confirmed check_4c700194e7f5_21 e :=
  matched_iff check_4c700194e7f5_21 e
example : tests check_4c700194e7f5_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第二十七条（节选）　居民委员会成员可以向居民委员会提出辞职申请，
向字限定与同案行为核对
-/
def check_3dc27f4d1066_27 : Rule :=
  ⟨"居民委员会成员", true, .toward, "居民委员会", "提出", "辞职申请"⟩
theorem rule_3dc27f4d1066_27 (e : Evidence) :
    review check_3dc27f4d1066_27 e = .matched ↔ confirmed check_3dc27f4d1066_27 e :=
  matched_iff check_3dc27f4d1066_27 e
example : tests check_3dc27f4d1066_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第二十三条（节选）　幼儿园应当为教师配备必要的教学用书，
为字限定与同案行为核对
-/
def check_4a2203e96636_23 : Rule :=
  ⟨"幼儿园", false, .forParty, "教师", "配备", "必要的教学用书"⟩
theorem rule_4a2203e96636_23 (e : Evidence) :
    review check_4a2203e96636_23 e = .matched ↔ confirmed check_4a2203e96636_23 e :=
  matched_iff check_4a2203e96636_23 e
example : tests check_4a2203e96636_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第十七条（节选）　设立执行监事或者监事会的农民专业合作社，由执行监事或者监事会负责对本社财务进行监督和内部审计，监督和审计结果应当向成员大会报告。
向字限定与同案行为核对
-/
def check_df2309c455d7_17 : Rule :=
  ⟨"设立执行监事或者监事会的农民专业合作社，由执行监事或者监事会负责对本社财务进行监督和内部审计，监督和审计结果", false, .toward, "成员大会", "报告", ""⟩
theorem rule_df2309c455d7_17 (e : Evidence) :
    review check_df2309c455d7_17 e = .matched ↔ confirmed check_df2309c455d7_17 e :=
  matched_iff check_df2309c455d7_17 e
example : tests check_df2309c455d7_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第三十二条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
将字限定与同案行为核对
-/
def check_0f9032ecef29_32 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", false, .object, "厨余垃圾", "交由", "具备相应资质条件的单位进行无害化处理"⟩
theorem rule_0f9032ecef29_32 (e : Evidence) :
    review check_0f9032ecef29_32 e = .matched ↔ confirmed check_0f9032ecef29_32 e :=
  matched_iff check_0f9032ecef29_32 e
example : tests check_0f9032ecef29_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二十四条（节选）　图书馆、文化馆、美术馆、博物馆、科技馆和革命纪念馆（地）等，应当对教师实行免费或半价优待。
对字限定与同案行为核对
-/
def check_1c27c6e89571_24 : Rule :=
  ⟨"图书馆、文化馆、美术馆、博物馆、科技馆和革命纪念馆（地）等，", false, .regarding, "教师", "实行", "免费或半价优待"⟩
theorem rule_1c27c6e89571_24 (e : Evidence) :
    review check_1c27c6e89571_24 e = .matched ↔ confirmed check_1c27c6e89571_24 e :=
  matched_iff check_1c27c6e89571_24 e
example : tests check_1c27c6e89571_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第十六条（节选）　企业或者个人经营烟草制品零售业务，应当向烟草专卖行政主管部门申请领取烟草专卖零售许可证，
向字限定与同案行为核对
-/
def check_88171c16cdfe_16 : Rule :=
  ⟨"企业或者个人经营烟草制品零售业务，", false, .toward, "烟草专卖行政主管部门", "申请", "领取烟草专卖零售许可证"⟩
theorem rule_88171c16cdfe_16 (e : Evidence) :
    review check_88171c16cdfe_16 e = .matched ↔ confirmed check_88171c16cdfe_16 e :=
  matched_iff check_88171c16cdfe_16 e
example : tests check_88171c16cdfe_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第二十五条（节选）　建设主管部门应当对本行政区域内从事建设工程造价活动的建设、设计、施工、招标代理、工程监理、工程造价咨询等企业和从业人员进行监督检查，
对字限定与同案行为核对
-/
def check_49976b2cb930_25 : Rule :=
  ⟨"建设主管部门", false, .regarding, "本行政区域内从事建设工程造价活动的建设、设计、施工、招标代理、工程监理、工程造价咨询等企业和从业人员", "进行", "监督检查"⟩
theorem rule_49976b2cb930_25 (e : Evidence) :
    review check_49976b2cb930_25 e = .matched ↔ confirmed check_49976b2cb930_25 e :=
  matched_iff check_49976b2cb930_25 e
example : tests check_49976b2cb930_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第九条（节选）　具备条件的开发区，应当将社会事务管理职能交由所在地人民政府承担，
将字限定与同案行为核对
-/
def check_f9a55d8ca21e_9 : Rule :=
  ⟨"具备条件的开发区，", false, .object, "社会事务管理职能", "交由", "所在地人民政府承担"⟩
theorem rule_f9a55d8ca21e_9 (e : Evidence) :
    review check_f9a55d8ca21e_9 e = .matched ↔ confirmed check_f9a55d8ca21e_9 e :=
  matched_iff check_f9a55d8ca21e_9 e
example : tests check_f9a55d8ca21e_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第十七条（节选）　制定薪酬方案应当将开发区管理机构工作目标完成情况作为重要依据。
将字限定与同案行为核对
-/
def check_f9a55d8ca21e_17 : Rule :=
  ⟨"制定薪酬方案", false, .object, "开发区管理机构工作目标完成情况", "作为", "重要依据"⟩
theorem rule_f9a55d8ca21e_17 (e : Evidence) :
    review check_f9a55d8ca21e_17 e = .matched ↔ confirmed check_f9a55d8ca21e_17 e :=
  matched_iff check_f9a55d8ca21e_17 e
example : tests check_f9a55d8ca21e_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第二十三条（节选）　经营性互联网文化单位应当对互联网文化产品进行审查，
对字限定与同案行为核对
-/
def check_fe34fe33036a_23 : Rule :=
  ⟨"经营性互联网文化单位", false, .regarding, "互联网文化产品", "进行", "审查"⟩
theorem rule_fe34fe33036a_23 (e : Evidence) :
    review check_fe34fe33036a_23 e = .matched ↔ confirmed check_fe34fe33036a_23 e :=
  matched_iff check_fe34fe33036a_23 e
example : tests check_fe34fe33036a_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第二十七条（节选）　村民委员会成员可以向村民委员会提出辞职申请，
向字限定与同案行为核对
-/
def check_c9e3feb27a86_27 : Rule :=
  ⟨"村民委员会成员", true, .toward, "村民委员会", "提出", "辞职申请"⟩
theorem rule_c9e3feb27a86_27 (e : Evidence) :
    review check_c9e3feb27a86_27 e = .matched ↔ confirmed check_c9e3feb27a86_27 e :=
  matched_iff check_c9e3feb27a86_27 e
example : tests check_c9e3feb27a86_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第四十五条（节选）　设有无障碍设施或者提供信息交流无障碍服务的公共场所，应当在适当位置设置符合国家标准的无障碍标识。
在字限定与同案行为核对
-/
def check_37b92f9c4313_45 : Rule :=
  ⟨"设有无障碍设施或者提供信息交流无障碍服务的公共场所，", false, .setting, "适当位置", "设置", "符合国家标准的无障碍标识"⟩
theorem rule_37b92f9c4313_45 (e : Evidence) :
    review check_37b92f9c4313_45 e = .matched ↔ confirmed check_37b92f9c4313_45 e :=
  matched_iff check_37b92f9c4313_45 e
example : tests check_37b92f9c4313_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门分配救济物资、资金，应当对生活困难的少数民族公民予以照顾。
对字限定与同案行为核对
-/
def check_0c2e78fc951c_26 : Rule :=
  ⟨"县级以上人民政府及其有关部门分配救济物资、资金，", false, .regarding, "生活困难的少数民族公民", "予以", "照顾"⟩
theorem rule_0c2e78fc951c_26 (e : Evidence) :
    review check_0c2e78fc951c_26 e = .matched ↔ confirmed check_0c2e78fc951c_26 e :=
  matched_iff check_0c2e78fc951c_26 e
example : tests check_0c2e78fc951c_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第二十八条（节选）　传播媒体借助传播气象信息所获得的收益，应当与发布该气象信息的气象台站共同分享。
与字限定与同案行为核对
-/
def check_76b96af48ee4_28 : Rule :=
  ⟨"传播媒体借助传播气象信息所获得的收益，", false, .withParty, "发布该气象信息的气象台站", "共同", "分享"⟩
theorem rule_76b96af48ee4_28 (e : Evidence) :
    review check_76b96af48ee4_28 e = .matched ↔ confirmed check_76b96af48ee4_28 e :=
  matched_iff check_76b96af48ee4_28 e
example : tests check_76b96af48ee4_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第十条（节选）　货运经营者应当对所属货运车辆驾驶人进行依法装载和安全知识的培训，
对字限定与同案行为核对
-/
def check_63873c4e4175_10 : Rule :=
  ⟨"货运经营者", false, .regarding, "所属货运车辆驾驶人", "进行", "依法装载和安全知识的培训"⟩
theorem rule_63873c4e4175_10 (e : Evidence) :
    review check_63873c4e4175_10 e = .matched ↔ confirmed check_63873c4e4175_10 e :=
  matched_iff check_63873c4e4175_10 e
example : tests check_63873c4e4175_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第五十条（节选）　消费者权益保护委员会可以将消费者投诉转交有关部门，
将字限定与同案行为核对
-/
def check_eb3019d1c5c5_50 : Rule :=
  ⟨"消费者权益保护委员会", true, .object, "消费者投诉", "转交", "有关部门"⟩
theorem rule_eb3019d1c5c5_50 (e : Evidence) :
    review check_eb3019d1c5c5_50 e = .matched ↔ confirmed check_eb3019d1c5c5_50 e :=
  matched_iff check_eb3019d1c5c5_50 e
example : tests check_eb3019d1c5c5_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第十四条（节选）　物业服务合同应当对物业共用部位、公共场地的环境卫生管理和生活垃圾处理等进行约定。
对字限定与同案行为核对
-/
def check_e5f7a5454c9e_14 : Rule :=
  ⟨"物业服务合同", false, .regarding, "物业共用部位、公共场地的环境卫生管理和生活垃圾处理等", "进行", "约定"⟩
theorem rule_e5f7a5454c9e_14 (e : Evidence) :
    review check_e5f7a5454c9e_14 e = .matched ↔ confirmed check_e5f7a5454c9e_14 e :=
  matched_iff check_e5f7a5454c9e_14 e
example : tests check_e5f7a5454c9e_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第四十二条（节选）　文明城市等群众性精神文明创建活动应当将生活垃圾分类工作相关情况纳入评选标准。
将字限定与同案行为核对
-/
def check_10eb88f5813f_42 : Rule :=
  ⟨"文明城市等群众性精神文明创建活动", false, .object, "生活垃圾分类工作相关情况", "纳入", "评选标准"⟩
theorem rule_10eb88f5813f_42 (e : Evidence) :
    review check_10eb88f5813f_42 e = .matched ↔ confirmed check_10eb88f5813f_42 e :=
  matched_iff check_10eb88f5813f_42 e
example : tests check_10eb88f5813f_42 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第二十二条（节选）　市场举办者应当在市场监督管理部门监督下在场内显著位置设置公示牌。
在字限定与同案行为核对
-/
def check_5bf7acbd44e9_22 : Rule :=
  ⟨"市场举办者", false, .setting, "市场监督管理部门监督下在场内显著位置", "设置", "公示牌"⟩
theorem rule_5bf7acbd44e9_22 (e : Evidence) :
    review check_5bf7acbd44e9_22 e = .matched ↔ confirmed check_5bf7acbd44e9_22 e :=
  matched_iff check_5bf7acbd44e9_22 e
example : tests check_5bf7acbd44e9_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第三十九条（节选）　县级以上人民政府和有关部门、科学技术协会应当对科普工作中做出重要贡献的组织和个人予以表彰和奖励。
对字限定与同案行为核对
-/
def check_253f3f6f4997_39 : Rule :=
  ⟨"县级以上人民政府和有关部门、科学技术协会", false, .regarding, "科普工作中做出重要贡献的组织和个人", "予以", "表彰和奖励"⟩
theorem rule_253f3f6f4997_39 (e : Evidence) :
    review check_253f3f6f4997_39 e = .matched ↔ confirmed check_253f3f6f4997_39 e :=
  matched_iff check_253f3f6f4997_39 e
example : tests check_253f3f6f4997_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十条（节选）　国家机关、企业事业单位、社会团体和其他组织应当对本单位的见义勇为人员予以奖励和保护。
对字限定与同案行为核对
-/
def check_24a5bc6495e9_20 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他组织", false, .regarding, "本单位的见义勇为人员", "予以", "奖励和保护"⟩
theorem rule_24a5bc6495e9_20 (e : Evidence) :
    review check_24a5bc6495e9_20 e = .matched ↔ confirmed check_24a5bc6495e9_20 e :=
  matched_iff check_24a5bc6495e9_20 e
example : tests check_24a5bc6495e9_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十七条（节选）　海事管理机构和省交通运输、生态环境、住房城乡建设等部门应当与本省长江水域相邻省（市）相关部门建立沟通协作机制，
与字限定与同案行为核对
-/
def check_a0207cd7bf41_47 : Rule :=
  ⟨"海事管理机构和省交通运输、生态环境、住房城乡建设等部门", false, .withParty, "本省长江水域相邻省（市）相关部门", "建立", "沟通协作机制"⟩
theorem rule_a0207cd7bf41_47 (e : Evidence) :
    review check_a0207cd7bf41_47 e = .matched ↔ confirmed check_a0207cd7bf41_47 e :=
  matched_iff check_a0207cd7bf41_47 e
example : tests check_a0207cd7bf41_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
