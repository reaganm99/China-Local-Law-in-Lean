import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第十六条（节选）　合理利用河道岸线资源，岸线利用的具体控制指标应当在相应规划中予以明确。
在字限定与同案行为核对
-/
def check_69225fb6b000_16 : Rule :=
  ⟨"合理利用河道岸线资源，岸线利用的具体控制指标", false, .setting, "相应规划中", "予以", "明确"⟩
theorem rule_69225fb6b000_16 (e : Evidence) :
    review check_69225fb6b000_16 e = .matched ↔ confirmed check_69225fb6b000_16 e :=
  matched_iff check_69225fb6b000_16 e
example : tests check_69225fb6b000_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第三十条（节选）　规模以下畜禽养殖场（户）应当对废弃物进行收集、贮存、处理，
对字限定与同案行为核对
-/
def check_fd93cda3a578_30 : Rule :=
  ⟨"规模以下畜禽养殖场（户）", false, .regarding, "废弃物", "进行", "收集、贮存、处理"⟩
theorem rule_fd93cda3a578_30 (e : Evidence) :
    review check_fd93cda3a578_30 e = .matched ↔ confirmed check_fd93cda3a578_30 e :=
  matched_iff check_fd93cda3a578_30 e
example : tests check_fd93cda3a578_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第六十二条（节选）　本市应当与德阳市、眉山市、资阳市加强监管执法协同，
与字限定与同案行为核对
-/
def check_aafa900937ca_62 : Rule :=
  ⟨"本市", false, .withParty, "德阳市、眉山市、资阳市", "加强", "监管执法协同"⟩
theorem rule_aafa900937ca_62 (e : Evidence) :
    review check_aafa900937ca_62 e = .matched ↔ confirmed check_aafa900937ca_62 e :=
  matched_iff check_aafa900937ca_62 e
example : tests check_aafa900937ca_62 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第十九条（节选）　因工程建设确需改装、迁移、拆除公共供水设施的，建设单位应当与供水单位协商，
与字限定与同案行为核对
-/
def check_2b41c3236617_19 : Rule :=
  ⟨"因工程建设确需改装、迁移、拆除公共供水设施的，建设单位", false, .withParty, "供水单位", "协商", ""⟩
theorem rule_2b41c3236617_19 (e : Evidence) :
    review check_2b41c3236617_19 e = .matched ↔ confirmed check_2b41c3236617_19 e :=
  matched_iff check_2b41c3236617_19 e
example : tests check_2b41c3236617_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第二十六条（节选）　公厕管理部门应当对公厕的卫生、设施、设备、安全等进行监督检查，
对字限定与同案行为核对
-/
def check_a88d2e34a41d_26 : Rule :=
  ⟨"公厕管理部门", false, .regarding, "公厕的卫生、设施、设备、安全等", "进行", "监督检查"⟩
theorem rule_a88d2e34a41d_26 (e : Evidence) :
    review check_a88d2e34a41d_26 e = .matched ↔ confirmed check_a88d2e34a41d_26 e :=
  matched_iff check_a88d2e34a41d_26 e
example : tests check_a88d2e34a41d_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三十四条（节选）　城市轨道交通运营单位应当在城市轨道交通车站周边的适当位置设置导向标志，
在字限定与同案行为核对
-/
def check_41d7b33bcc53_34 : Rule :=
  ⟨"城市轨道交通运营单位", false, .setting, "城市轨道交通车站周边的适当位置", "设置", "导向标志"⟩
theorem rule_41d7b33bcc53_34 (e : Evidence) :
    review check_41d7b33bcc53_34 e = .matched ↔ confirmed check_41d7b33bcc53_34 e :=
  matched_iff check_41d7b33bcc53_34 e
example : tests check_41d7b33bcc53_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第五十二条（节选）　市和区(市)县人民政府应当对人力资源市场建设实行统一规划、合理布局。
对字限定与同案行为核对
-/
def check_b038cac912cf_52 : Rule :=
  ⟨"市和区(市)县人民政府", false, .regarding, "人力资源市场建设", "实行", "统一规划、合理布局"⟩
theorem rule_b038cac912cf_52 (e : Evidence) :
    review check_b038cac912cf_52 e = .matched ↔ confirmed check_b038cac912cf_52 e :=
  matched_iff check_b038cac912cf_52 e
example : tests check_b038cac912cf_52 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第三十六条（节选）　管廊管理单位应当与入廊管线单位签订使用协议，
与字限定与同案行为核对
-/
def check_9d62371b0773_36 : Rule :=
  ⟨"管廊管理单位", false, .withParty, "入廊管线单位", "签订", "使用协议"⟩
theorem rule_9d62371b0773_36 (e : Evidence) :
    review check_9d62371b0773_36 e = .matched ↔ confirmed check_9d62371b0773_36 e :=
  matched_iff check_9d62371b0773_36 e
example : tests check_9d62371b0773_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第二十二条（节选）　志愿者组织和志愿服务对象应当为参加服务的志愿者提供开展志愿服务所必要的条件。
为字限定与同案行为核对
-/
def check_f8cb3d6c8e7b_22 : Rule :=
  ⟨"志愿者组织和志愿服务对象", false, .forParty, "参加服务的志愿者", "提供", "开展志愿服务所必要的条件"⟩
theorem rule_f8cb3d6c8e7b_22 (e : Evidence) :
    review check_f8cb3d6c8e7b_22 e = .matched ↔ confirmed check_f8cb3d6c8e7b_22 e :=
  matched_iff check_f8cb3d6c8e7b_22 e
example : tests check_f8cb3d6c8e7b_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第七条（节选）　户外广告设置规划应当对规划区内户外广告的总量和布局进行控制，
对字限定与同案行为核对
-/
def check_1d3a7abe210d_7 : Rule :=
  ⟨"户外广告设置规划", false, .regarding, "规划区内户外广告的总量和布局", "进行", "控制"⟩
theorem rule_1d3a7abe210d_7 (e : Evidence) :
    review check_1d3a7abe210d_7 e = .matched ↔ confirmed check_1d3a7abe210d_7 e :=
  matched_iff check_1d3a7abe210d_7 e
example : tests check_1d3a7abe210d_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第六条（节选）　父母或者其他监护人应当对未成年人的人身安全提供健康有益的教育和保护。
对字限定与同案行为核对
-/
def check_999769ae7558_6 : Rule :=
  ⟨"父母或者其他监护人", false, .regarding, "未成年人的人身安全", "提供", "健康有益的教育和保护"⟩
theorem rule_999769ae7558_6 (e : Evidence) :
    review check_999769ae7558_6 e = .matched ↔ confirmed check_999769ae7558_6 e :=
  matched_iff check_999769ae7558_6 e
example : tests check_999769ae7558_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第十八条（节选）　新建住宅建设项目，开发建设单位应当在销售场所公示配套生活垃圾分类设施的位置、功能等内容。
在字限定与同案行为核对
-/
def check_2a90d6335968_18 : Rule :=
  ⟨"新建住宅建设项目，开发建设单位", false, .setting, "销售场所", "公示", "配套生活垃圾分类设施的位置、功能等内容"⟩
theorem rule_2a90d6335968_18 (e : Evidence) :
    review check_2a90d6335968_18 e = .matched ↔ confirmed check_2a90d6335968_18 e :=
  matched_iff check_2a90d6335968_18 e
example : tests check_2a90d6335968_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第二十六条（节选）　餐饮经营者、学校和单位食堂应当在用餐场所显著位置设置提示牌，
在字限定与同案行为核对
-/
def check_2a90d6335968_26 : Rule :=
  ⟨"餐饮经营者、学校和单位食堂", false, .setting, "用餐场所显著位置", "设置", "提示牌"⟩
theorem rule_2a90d6335968_26 (e : Evidence) :
    review check_2a90d6335968_26 e = .matched ↔ confirmed check_2a90d6335968_26 e :=
  matched_iff check_2a90d6335968_26 e
example : tests check_2a90d6335968_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第二十一条（节选）　职业院校应当与行业组织、企业合作，
与字限定与同案行为核对
-/
def check_76cf1a8fa0d1_21 : Rule :=
  ⟨"职业院校", false, .withParty, "行业组织、企业", "合作", ""⟩
theorem rule_76cf1a8fa0d1_21 (e : Evidence) :
    review check_76cf1a8fa0d1_21 e = .matched ↔ confirmed check_76cf1a8fa0d1_21 e :=
  matched_iff check_76cf1a8fa0d1_21 e
example : tests check_76cf1a8fa0d1_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第二十八条（节选）　职业院校应当对学生加强社会公德、职业道德教育，
对字限定与同案行为核对
-/
def check_76cf1a8fa0d1_28 : Rule :=
  ⟨"职业院校", false, .regarding, "学生", "加强", "社会公德、职业道德教育"⟩
theorem rule_76cf1a8fa0d1_28 (e : Evidence) :
    review check_76cf1a8fa0d1_28 e = .matched ↔ confirmed check_76cf1a8fa0d1_28 e :=
  matched_iff check_76cf1a8fa0d1_28 e
example : tests check_76cf1a8fa0d1_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第二十六条（节选）　市和区（市）县人民政府法制工作部门应当对行政执法责任制进行考核，
对字限定与同案行为核对
-/
def check_007131cf00a5_26 : Rule :=
  ⟨"市和区（市）县人民政府法制工作部门", false, .regarding, "行政执法责任制", "进行", "考核"⟩
theorem rule_007131cf00a5_26 (e : Evidence) :
    review check_007131cf00a5_26 e = .matched ↔ confirmed check_007131cf00a5_26 e :=
  matched_iff check_007131cf00a5_26 e
example : tests check_007131cf00a5_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十七条（节选）　企业、事业单位应当对本单位的计量工作实行统一管理，
对字限定与同案行为核对
-/
def check_0cf9e7f12707_17 : Rule :=
  ⟨"企业、事业单位", false, .regarding, "本单位的计量工作", "实行", "统一管理"⟩
theorem rule_0cf9e7f12707_17 (e : Evidence) :
    review check_0cf9e7f12707_17 e = .matched ↔ confirmed check_0cf9e7f12707_17 e :=
  matched_iff check_0cf9e7f12707_17 e
example : tests check_0cf9e7f12707_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第十五条（节选）　食用农产品生产者可以向法定机构申报无公害农产品产地、绿色食品、有机农产品基地认定。
向字限定与同案行为核对
-/
def check_1c42001855f0_15 : Rule :=
  ⟨"食用农产品生产者", true, .toward, "法定机构", "申报", "无公害农产品产地、绿色食品、有机农产品基地认定"⟩
theorem rule_1c42001855f0_15 (e : Evidence) :
    review check_1c42001855f0_15 e = .matched ↔ confirmed check_1c42001855f0_15 e :=
  matched_iff check_1c42001855f0_15 e
example : tests check_1c42001855f0_15 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
