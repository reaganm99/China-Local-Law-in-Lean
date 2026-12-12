import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第二十二条（节选）　其中，申请居民区、大型建筑物（群）命名的，应当填写申请表，并提交建设项目批准文件和法律、法规规定的其他材料。
同案两步履行核对
-/
def check_38bfce2b8504_22 : Rule :=
  ⟨"其中，申请居民区、大型建筑物（群）命名的，应当", "填写申请表", "并", "提交建设项目批准文件和法律、法规规定的其他材料", .must⟩
theorem rule_38bfce2b8504_22 (e : Evidence) :
    review check_38bfce2b8504_22 e = .met ↔ complete check_38bfce2b8504_22 e :=
  met_iff check_38bfce2b8504_22 e
example : tests check_38bfce2b8504_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第十三条（节选）　新建、改建、扩建工程建设项目应当实行建筑垃圾源头减量目标管理，遵守国家和省有关建筑垃圾排放限额的规定。
并列行动分别核对
-/
def check_48608b8dc31b_13 : Rule :=
  ⟨"新建、改建、扩建工程建设项目应当", "实行建筑垃圾源头减量目标管理", "", "遵守国家和省有关建筑垃圾排放限额的规定", .must⟩
theorem rule_48608b8dc31b_13 (e : Evidence) :
    review check_48608b8dc31b_13 e = .met ↔ complete check_48608b8dc31b_13 e :=
  met_iff check_48608b8dc31b_13 e
example : tests check_48608b8dc31b_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第二十七条（节选）　施工单位对建设单位拨付的安全防护和文明施工费用，应当用于施工安全防护用具（品）及设施的采购和更新、安全和文明施工措施的落实、安全和文明施工生产条件的改善，不得挪作他用。
同案履行及禁止核对
-/
def check_ba9e1a2068c9_27 : Rule :=
  ⟨"施工单位对建设单位拨付的安全防护和文明施工费用，应当", "用于施工安全防护用具（品）及设施的采购和更新、安全和文明施工措施的落实、安全和文明施工生产条件的改善", "不得", "挪作他用", .mustNot⟩
theorem rule_ba9e1a2068c9_27 (e : Evidence) :
    review check_ba9e1a2068c9_27 e = .met ↔ complete check_ba9e1a2068c9_27 e :=
  met_iff check_ba9e1a2068c9_27 e
example : tests check_ba9e1a2068c9_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第十六条（节选）　施工单位应当与建筑工人签订劳动合同，并进行职业技能和质量安全教育培训；
同案两步履行核对
-/
def check_baea46f1855e_16 : Rule :=
  ⟨"施工单位应当", "与建筑工人签订劳动合同", "并", "进行职业技能和质量安全教育培训", .must⟩
theorem rule_baea46f1855e_16 (e : Evidence) :
    review check_baea46f1855e_16 e = .met ↔ complete check_baea46f1855e_16 e :=
  met_iff check_baea46f1855e_16 e
example : tests check_baea46f1855e_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第十三条（节选）　房屋装修应当保证房屋的整体性和结构安全，不得影响房屋共有部分和毗连房屋的使用安全。
同案履行及禁止核对
-/
def check_f073d67d341c_13 : Rule :=
  ⟨"房屋装修应当", "保证房屋的整体性和结构安全", "不得", "影响房屋共有部分和毗连房屋的使用安全", .mustNot⟩
theorem rule_f073d67d341c_13 (e : Evidence) :
    review check_f073d67d341c_13 e = .met ↔ complete check_f073d67d341c_13 e :=
  met_iff check_f073d67d341c_13 e
example : tests check_f073d67d341c_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第三十条（节选）　实行排污许可重点管理的排水户安装的水质自动监控装置，应当与全市排水监测监控系统联网，并确保正常运行。
同案两步履行核对
-/
def check_949201351e5f_30 : Rule :=
  ⟨"实行排污许可重点管理的排水户安装的水质自动监控装置，应当", "与全市排水监测监控系统联网", "并", "确保正常运行", .must⟩
theorem rule_949201351e5f_30 (e : Evidence) :
    review check_949201351e5f_30 e = .met ↔ complete check_949201351e5f_30 e :=
  met_iff check_949201351e5f_30 e
example : tests check_949201351e5f_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第十条（节选）　旅游经营者通过网络经营旅游产品和服务的，应当在其网站首页或者从事经营活动的主页醒目位置公示营业执照登载的信息或者营业执照的电子链接标识，并标明与业务经营有关的行政许可信息；
同案两步履行核对
-/
def check_59f5b49100cd_10 : Rule :=
  ⟨"旅游经营者通过网络经营旅游产品和服务的，应当", "在其网站首页或者从事经营活动的主页醒目位置公示营业执照登载的信息或者营业执照的电子链接标识", "并", "标明与业务经营有关的行政许可信息", .must⟩
theorem rule_59f5b49100cd_10 (e : Evidence) :
    review check_59f5b49100cd_10 e = .met ↔ complete check_59f5b49100cd_10 e :=
  met_iff check_59f5b49100cd_10 e
example : tests check_59f5b49100cd_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第五十五条（节选）　公共交通工具和站所应当配置无障碍设备，标明残疾人专用座椅；
并列行动分别核对
-/
def check_cd04728146cd_55 : Rule :=
  ⟨"公共交通工具和站所应当", "配置无障碍设备", "", "标明残疾人专用座椅", .must⟩
theorem rule_cd04728146cd_55 (e : Evidence) :
    review check_cd04728146cd_55 e = .met ↔ complete check_cd04728146cd_55 e :=
  met_iff check_cd04728146cd_55 e
example : tests check_cd04728146cd_55 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第十二条（节选）　从事水土保持方案、验收报告编制以及提供水土保持监测、监理等技术服务的机构，应当遵守有关法律、法规和技术标准、规程规范，不得伪造、篡改、虚报、瞒报数据或者出具虚假报告。
同案履行及禁止核对
-/
def check_75a4bf7afca4_12 : Rule :=
  ⟨"从事水土保持方案、验收报告编制以及提供水土保持监测、监理等技术服务的机构，应当", "遵守有关法律、法规和技术标准、规程规范", "不得", "伪造、篡改、虚报、瞒报数据或者出具虚假报告", .mustNot⟩
theorem rule_75a4bf7afca4_12 (e : Evidence) :
    review check_75a4bf7afca4_12 e = .met ↔ complete check_75a4bf7afca4_12 e :=
  met_iff check_75a4bf7afca4_12 e
example : tests check_75a4bf7afca4_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第三条（节选）　海绵城市建设应当遵循生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则，落实源头减排、过程控制、系统治理的要求。
并列行动分别核对
-/
def check_7af869af640b_3 : Rule :=
  ⟨"海绵城市建设应当", "遵循生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则", "", "落实源头减排、过程控制、系统治理的要求", .must⟩
theorem rule_7af869af640b_3 (e : Evidence) :
    review check_7af869af640b_3 e = .met ↔ complete check_7af869af640b_3 e :=
  met_iff check_7af869af640b_3 e
example : tests check_7af869af640b_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第三十五条（节选）　住房城乡建设、市政园林、水利、交通运输等部门以及有关单位，应当开展海绵城市建设管理人员业务培训，加强海绵城市人才队伍建设。
并列行动分别核对
-/
def check_7af869af640b_35 : Rule :=
  ⟨"住房城乡建设、市政园林、水利、交通运输等部门以及有关单位，应当", "开展海绵城市建设管理人员业务培训", "", "加强海绵城市人才队伍建设", .must⟩
theorem rule_7af869af640b_35 (e : Evidence) :
    review check_7af869af640b_35 e = .met ↔ complete check_7af869af640b_35 e :=
  met_iff check_7af869af640b_35 e
example : tests check_7af869af640b_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第三十条（节选）　各级人民政府、街道办事处应当提供社区戒毒康复工作场所，配备必要的设备和装备。
并列行动分别核对
-/
def check_53e35a4c877b_30 : Rule :=
  ⟨"各级人民政府、街道办事处应当", "提供社区戒毒康复工作场所", "", "配备必要的设备和装备", .must⟩
theorem rule_53e35a4c877b_30 (e : Evidence) :
    review check_53e35a4c877b_30 e = .met ↔ complete check_53e35a4c877b_30 e :=
  met_iff check_53e35a4c877b_30 e
example : tests check_53e35a4c877b_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第九条（节选）　蠡湖景区外围保护地带内各项建设应当与蠡湖景区景观要求相协调，不得损害蠡湖景区自然风景。
同案履行及禁止核对
-/
def check_1c39d13e45bf_9 : Rule :=
  ⟨"蠡湖景区外围保护地带内各项建设应当", "与蠡湖景区景观要求相协调", "不得", "损害蠡湖景区自然风景", .mustNot⟩
theorem rule_1c39d13e45bf_9 (e : Evidence) :
    review check_1c39d13e45bf_9 e = .met ↔ complete check_1c39d13e45bf_9 e :=
  met_iff check_1c39d13e45bf_9 e
example : tests check_1c39d13e45bf_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第六条（节选）　开展预防职务犯罪工作，应当遵守国家的法律、法规，维护国家机关和国有公司、企业、事业单位、人民团体的正常工作、生产、经营等活动。
并列行动分别核对
-/
def check_5aa3f0165e47_6 : Rule :=
  ⟨"开展预防职务犯罪工作，应当", "遵守国家的法律、法规", "", "维护国家机关和国有公司、企业、事业单位、人民团体的正常工作、生产、经营等活动", .must⟩
theorem rule_5aa3f0165e47_6 (e : Evidence) :
    review check_5aa3f0165e47_6 e = .met ↔ complete check_5aa3f0165e47_6 e :=
  met_iff check_5aa3f0165e47_6 e
example : tests check_5aa3f0165e47_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
