import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第四十九条（节选）　旅游景区导游、讲解员及其他景区工作人员应当在讲解过程中开展景区防火教育，
在字限定与同案行为核对
-/
def check_53829ec33b70_49 : Rule :=
  ⟨"旅游景区导游、讲解员及其他景区工作人员", false, .setting, "讲解过程中", "开展", "景区防火教育"⟩
theorem rule_53829ec33b70_49 (e : Evidence) :
    review check_53829ec33b70_49 e = .matched ↔ confirmed check_53829ec33b70_49 e :=
  matched_iff check_53829ec33b70_49 e
example : tests check_53829ec33b70_49 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第十六条（节选）　建设控制地带内新建、改建、扩建建筑物或者构筑物，其形式、高度、体量、色调、建筑风格等应当与承德避暑山庄及周围寺庙的环境、历史风貌相协调。
与字限定与同案行为核对
-/
def check_110a8015eabd_16 : Rule :=
  ⟨"建设控制地带内新建、改建、扩建建筑物或者构筑物，其形式、高度、体量、色调、建筑风格等", false, .withParty, "承德避暑山庄及周围寺庙的环境、历史风貌", "相协调", ""⟩
theorem rule_110a8015eabd_16 (e : Evidence) :
    review check_110a8015eabd_16 e = .matched ↔ confirmed check_110a8015eabd_16 e :=
  matched_iff check_110a8015eabd_16 e
example : tests check_110a8015eabd_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第二十一条（节选）　行政机关应当与检察机关建立生态环境损害赔偿与生态环境公益诉讼衔接机制，
与字限定与同案行为核对
-/
def check_8d9f8ee866f8_21 : Rule :=
  ⟨"行政机关", false, .withParty, "检察机关", "建立", "生态环境损害赔偿与生态环境公益诉讼衔接机制"⟩
theorem rule_8d9f8ee866f8_21 (e : Evidence) :
    review check_8d9f8ee866f8_21 e = .matched ↔ confirmed check_8d9f8ee866f8_21 e :=
  matched_iff check_8d9f8ee866f8_21 e
example : tests check_8d9f8ee866f8_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第三十五条（节选）　有条件的中小学可以将冰雪、足球、武术等运动项目列入体育课教学内容。
将字限定与同案行为核对
-/
def check_0ddd2fef7141_35 : Rule :=
  ⟨"有条件的中小学", true, .object, "冰雪、足球、武术等运动项目", "列入", "体育课教学内容"⟩
theorem rule_0ddd2fef7141_35 (e : Evidence) :
    review check_0ddd2fef7141_35 e = .matched ↔ confirmed check_0ddd2fef7141_35 e :=
  matched_iff check_0ddd2fef7141_35 e
example : tests check_0ddd2fef7141_35 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第二十七条（节选）　行业协会应当为会员提供农业机械化的相关信息咨询、技术指导、市场营销、宣传培训等服务，
为字限定与同案行为核对
-/
def check_f7dd40b06231_27 : Rule :=
  ⟨"行业协会", false, .forParty, "会员", "提供", "农业机械化的相关信息咨询、技术指导、市场营销、宣传培训等服务"⟩
theorem rule_f7dd40b06231_27 (e : Evidence) :
    review check_f7dd40b06231_27 e = .matched ↔ confirmed check_f7dd40b06231_27 e :=
  matched_iff check_f7dd40b06231_27 e
example : tests check_f7dd40b06231_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第十一条（节选）　发包方应当与承包方签订书面土地承包合同。
与字限定与同案行为核对
-/
def check_178af47c225c_11 : Rule :=
  ⟨"发包方", false, .withParty, "承包方", "签订", "书面土地承包合同"⟩
theorem rule_178af47c225c_11 (e : Evidence) :
    review check_178af47c225c_11 e = .matched ↔ confirmed check_178af47c225c_11 e :=
  matched_iff check_178af47c225c_11 e
example : tests check_178af47c225c_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第十七条（节选）　农民合作社应当为每个成员设立成员账户，
为字限定与同案行为核对
-/
def check_93c79d4d222c_17 : Rule :=
  ⟨"农民合作社", false, .forParty, "每个成员", "设立", "成员账户"⟩
theorem rule_93c79d4d222c_17 (e : Evidence) :
    review check_93c79d4d222c_17 e = .matched ↔ confirmed check_93c79d4d222c_17 e :=
  matched_iff check_93c79d4d222c_17 e
example : tests check_93c79d4d222c_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第四十一条（节选）　配套工程水质保障实行目标责任制和考核评价制度，受水区县级以上人民政府应当将目标完成情况作为对本级人民政府相关部门及其负责人和下级人民政府及其负责人考核评价的内容。
将字限定与同案行为核对
-/
def check_2d3df403292f_41 : Rule :=
  ⟨"配套工程水质保障实行目标责任制和考核评价制度，受水区县级以上人民政府", false, .object, "目标完成情况", "作为", "对本级人民政府相关部门及其负责人和下级人民政府及其负责人考核评价的内容"⟩
theorem rule_2d3df403292f_41 (e : Evidence) :
    review check_2d3df403292f_41 e = .matched ↔ confirmed check_2d3df403292f_41 e :=
  matched_iff check_2d3df403292f_41 e
example : tests check_2d3df403292f_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第十条（节选）　省人大常委会可以在必要时组织省人民政府、省高级人民法院、省人民检察院的负责人员就某些重大问题向代表通报情况，
在字限定与同案行为核对
-/
def check_595d2e57a812_10 : Rule :=
  ⟨"省人大常委会", true, .setting, "必要时", "组织", "省人民政府、省高级人民法院、省人民检察院的负责人员就某些重大问题向代表通报情况"⟩
theorem rule_595d2e57a812_10 (e : Evidence) :
    review check_595d2e57a812_10 e = .matched ↔ confirmed check_595d2e57a812_10 e :=
  matched_iff check_595d2e57a812_10 e
example : tests check_595d2e57a812_10 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七十条（节选）　省人民代表大会常务委员会法制工作委员会可以对地方性法规有关具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_acb76ce5812d_70 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究"⟩
theorem rule_acb76ce5812d_70 (e : Evidence) :
    review check_acb76ce5812d_70 e = .matched ↔ confirmed check_acb76ce5812d_70 e :=
  matched_iff check_acb76ce5812d_70 e
example : tests check_acb76ce5812d_70 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第十六条（节选）　小额贷款公司应当在国家规定的贷款利率幅度内确定发放贷款的利率，
在字限定与同案行为核对
-/
def check_62e00ae2e86d_16 : Rule :=
  ⟨"小额贷款公司", false, .setting, "国家规定的贷款利率幅度内", "确定", "发放贷款的利率"⟩
theorem rule_62e00ae2e86d_16 (e : Evidence) :
    review check_62e00ae2e86d_16 e = .matched ↔ confirmed check_62e00ae2e86d_16 e :=
  matched_iff check_62e00ae2e86d_16 e
example : tests check_62e00ae2e86d_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第二十六条（节选）　地方金融组织从事金融活动存在违规行为的，地方金融监管机构可以对其董事、监事、高级管理人员等进行约谈和风险提示，
对字限定与同案行为核对
-/
def check_62e00ae2e86d_26 : Rule :=
  ⟨"地方金融组织从事金融活动存在违规行为的，地方金融监管机构", true, .regarding, "其董事、监事、高级管理人员等", "进行", "约谈和风险提示"⟩
theorem rule_62e00ae2e86d_26 (e : Evidence) :
    review check_62e00ae2e86d_26 e = .matched ↔ confirmed check_62e00ae2e86d_26 e :=
  matched_iff check_62e00ae2e86d_26 e
example : tests check_62e00ae2e86d_26 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第三十六条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
将字限定与同案行为核对
-/
def check_8b9a2175b1ed_36 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", false, .object, "厨余垃圾", "交由", "具备相应资质条件的单位进行无害化处理"⟩
theorem rule_8b9a2175b1ed_36 (e : Evidence) :
    review check_8b9a2175b1ed_36 e = .matched ↔ confirmed check_8b9a2175b1ed_36 e :=
  matched_iff check_8b9a2175b1ed_36 e
example : tests check_8b9a2175b1ed_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第二十一条（节选）　市容和环境卫生行政主管部门、街道办事处，应当在街巷、居住区选择适当地点组织设置公共信息栏，
在字限定与同案行为核对
-/
def check_204ded70c591_21 : Rule :=
  ⟨"市容和环境卫生行政主管部门、街道办事处，", false, .setting, "街巷、居住区选择适当地点", "组织", "设置公共信息栏"⟩
theorem rule_204ded70c591_21 (e : Evidence) :
    review check_204ded70c591_21 e = .matched ↔ confirmed check_204ded70c591_21 e :=
  matched_iff check_204ded70c591_21 e
example : tests check_204ded70c591_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第三十四条（节选）　处置建筑垃圾的单位，应当向市容和环境卫生主管部门提出申请，
向字限定与同案行为核对
-/
def check_204ded70c591_34 : Rule :=
  ⟨"处置建筑垃圾的单位，", false, .toward, "市容和环境卫生主管部门", "提出", "申请"⟩
theorem rule_204ded70c591_34 (e : Evidence) :
    review check_204ded70c591_34 e = .matched ↔ confirmed check_204ded70c591_34 e :=
  matched_iff check_204ded70c591_34 e
example : tests check_204ded70c591_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第五十三条（节选）　社会组织、企事业单位、村（居）民委员会应当为其设立的调解组织提供必要的办公条件和工作经费。
为字限定与同案行为核对
-/
def check_e8c1c5396bf2_53 : Rule :=
  ⟨"社会组织、企事业单位、村（居）民委员会", false, .forParty, "其设立的调解组织", "提供", "必要的办公条件和工作经费"⟩
theorem rule_e8c1c5396bf2_53 (e : Evidence) :
    review check_e8c1c5396bf2_53 e = .matched ↔ confirmed check_e8c1c5396bf2_53 e :=
  matched_iff check_e8c1c5396bf2_53 e
example : tests check_e8c1c5396bf2_53 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第十九条（节选）　国家机关、企业事业单位和社会团体应当为教师的社会调查和社会实践提供方便，
为字限定与同案行为核对
-/
def check_63b1c111e238_19 : Rule :=
  ⟨"国家机关、企业事业单位和社会团体", false, .forParty, "教师的社会调查和社会实践", "提供", "方便"⟩
theorem rule_63b1c111e238_19 (e : Evidence) :
    review check_63b1c111e238_19 e = .matched ↔ confirmed check_63b1c111e238_19 e :=
  matched_iff check_63b1c111e238_19 e
example : tests check_63b1c111e238_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二十二条（节选）　教育行政部门、学校或者其他教育机构的主管部门，应当对教师的考核工作进行指导和监督。
对字限定与同案行为核对
-/
def check_63b1c111e238_22 : Rule :=
  ⟨"教育行政部门、学校或者其他教育机构的主管部门，", false, .regarding, "教师的考核工作", "进行", "指导和监督"⟩
theorem rule_63b1c111e238_22 (e : Evidence) :
    review check_63b1c111e238_22 e = .matched ↔ confirmed check_63b1c111e238_22 e :=
  matched_iff check_63b1c111e238_22 e
example : tests check_63b1c111e238_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第六条（节选）　矿山建设项目的可行性研究报告和总体设计，必须对矿山开采的安全条件进行论证，
对字限定与同案行为核对
-/
def check_c27ae4528192_6 : Rule :=
  ⟨"矿山建设项目的可行性研究报告和总体设计，", false, .regarding, "矿山开采的安全条件", "进行", "论证"⟩
theorem rule_c27ae4528192_6 (e : Evidence) :
    review check_c27ae4528192_6 e = .matched ↔ confirmed check_c27ae4528192_6 e :=
  matched_iff check_c27ae4528192_6 e
example : tests check_c27ae4528192_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第二十七条（节选）　承担使用国有资金投资或者国家融资的建筑工程的监理任务的监理单位，应当为派驻现场的监理人员办理执业保险。
为字限定与同案行为核对
-/
def check_71241f330ea1_27 : Rule :=
  ⟨"承担使用国有资金投资或者国家融资的建筑工程的监理任务的监理单位，", false, .forParty, "派驻现场的监理人员", "办理", "执业保险"⟩
theorem rule_71241f330ea1_27 (e : Evidence) :
    review check_71241f330ea1_27 e = .matched ↔ confirmed check_71241f330ea1_27 e :=
  matched_iff check_71241f330ea1_27 e
example : tests check_71241f330ea1_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第十一条（节选）　各级国家机关在处理涉及散居少数民族的特殊问题的时候，必须与他们的代表和有关部门充分协商，
与字限定与同案行为核对
-/
def check_3a2385d78f22_11 : Rule :=
  ⟨"各级国家机关在处理涉及散居少数民族的特殊问题的时候，", false, .withParty, "他们的代表和有关部门充分", "协商", ""⟩
theorem rule_3a2385d78f22_11 (e : Evidence) :
    review check_3a2385d78f22_11 e = .matched ↔ confirmed check_3a2385d78f22_11 e :=
  matched_iff check_3a2385d78f22_11 e
example : tests check_3a2385d78f22_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十二条（节选）　分配支援不发达地区资金和其他专项资金的时候，应当对民族乡（镇）给予照顾。
对字限定与同案行为核对
-/
def check_3a2385d78f22_22 : Rule :=
  ⟨"分配支援不发达地区资金和其他专项资金的时候，", false, .regarding, "民族乡（镇）", "给予", "照顾"⟩
theorem rule_3a2385d78f22_22 (e : Evidence) :
    review check_3a2385d78f22_22 e = .matched ↔ confirmed check_3a2385d78f22_22 e :=
  matched_iff check_3a2385d78f22_22 e
example : tests check_3a2385d78f22_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第二十八条（节选）　建设单位组织竣工验收，应当对民用建筑是否符合民用建筑节能标准进行查验，
对字限定与同案行为核对
-/
def check_b8f215997880_28 : Rule :=
  ⟨"建设单位组织竣工验收，", false, .regarding, "民用建筑是否符合民用建筑节能标准", "进行", "查验"⟩
theorem rule_b8f215997880_28 (e : Evidence) :
    review check_b8f215997880_28 e = .matched ↔ confirmed check_b8f215997880_28 e :=
  matched_iff check_b8f215997880_28 e
example : tests check_b8f215997880_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第三十三条（节选）　县级以上气象主管机构及其所属的气象台站，应当对灾害性天气进行实时监测，
对字限定与同案行为核对
-/
def check_e597296f2b7a_33 : Rule :=
  ⟨"县级以上气象主管机构及其所属的气象台站，", false, .regarding, "灾害性天气", "进行", "实时监测"⟩
theorem rule_e597296f2b7a_33 (e : Evidence) :
    review check_e597296f2b7a_33 e = .matched ↔ confirmed check_e597296f2b7a_33 e :=
  matched_iff check_e597296f2b7a_33 e
example : tests check_e597296f2b7a_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第二十条（节选）　水利工程管理范围内的建设项目施工期间，水行政主管部门可以对建设项目的施工进行监督，
对字限定与同案行为核对
-/
def check_7c2b09fcee1e_20 : Rule :=
  ⟨"水利工程管理范围内的建设项目施工期间，水行政主管部门", true, .regarding, "建设项目的施工", "进行", "监督"⟩
theorem rule_7c2b09fcee1e_20 (e : Evidence) :
    review check_7c2b09fcee1e_20 e = .matched ↔ confirmed check_7c2b09fcee1e_20 e :=
  matched_iff check_7c2b09fcee1e_20 e
example : tests check_7c2b09fcee1e_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第三十六条（节选）　建立相对独立的平面坐标系统，应当与国家坐标系统相联系。
与字限定与同案行为核对
-/
def check_cd176c1254da_36 : Rule :=
  ⟨"建立相对独立的平面坐标系统，", false, .withParty, "国家坐标系统", "相联系", ""⟩
theorem rule_cd176c1254da_36 (e : Evidence) :
    review check_cd176c1254da_36 e = .matched ↔ confirmed check_cd176c1254da_36 e :=
  matched_iff check_cd176c1254da_36 e
example : tests check_cd176c1254da_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三十三条（节选）　旅行社应当与旅游消费者签订旅游合同，
与字限定与同案行为核对
-/
def check_e832468b6ebf_33 : Rule :=
  ⟨"旅行社", false, .withParty, "旅游消费者", "签订", "旅游合同"⟩
theorem rule_e832468b6ebf_33 (e : Evidence) :
    review check_e832468b6ebf_33 e = .matched ↔ confirmed check_e832468b6ebf_33 e :=
  matched_iff check_e832468b6ebf_33 e
example : tests check_e832468b6ebf_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第十二条（节选）　制定地方统计调查项目应当对其必要性、可行性、科学性进行论证，
对字限定与同案行为核对
-/
def check_874a5b5acecb_12 : Rule :=
  ⟨"制定地方统计调查项目", false, .regarding, "其必要性、可行性、科学性", "进行", "论证"⟩
theorem rule_874a5b5acecb_12 (e : Evidence) :
    review check_874a5b5acecb_12 e = .matched ↔ confirmed check_874a5b5acecb_12 e :=
  matched_iff check_874a5b5acecb_12 e
example : tests check_874a5b5acecb_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第十条（节选）　制造计量器具的单位和个人，应当对制造的计量器具进行检定，
对字限定与同案行为核对
-/
def check_e319d6a5d829_10 : Rule :=
  ⟨"制造计量器具的单位和个人，", false, .regarding, "制造的计量器具", "进行", "检定"⟩
theorem rule_e319d6a5d829_10 (e : Evidence) :
    review check_e319d6a5d829_10 e = .matched ↔ confirmed check_e319d6a5d829_10 e :=
  matched_iff check_e319d6a5d829_10 e
example : tests check_e319d6a5d829_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第十四条（节选）　机关、企业、事业单位等应当在适宜位置设置接收邮件场所。
在字限定与同案行为核对
-/
def check_65ee4754b1f2_14 : Rule :=
  ⟨"机关、企业、事业单位等", false, .setting, "适宜位置", "设置", "接收邮件场所"⟩
theorem rule_65ee4754b1f2_14 (e : Evidence) :
    review check_65ee4754b1f2_14 e = .matched ↔ confirmed check_65ee4754b1f2_14 e :=
  matched_iff check_65ee4754b1f2_14 e
example : tests check_65ee4754b1f2_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第十条（节选）　编制预算草案、预算调整初步方案、决算草案、部门预算草案和提出相关报告，应当与人民代表大会及其常务委员会审查监督重点衔接一致。
与字限定与同案行为核对
-/
def check_7de628630cf4_10 : Rule :=
  ⟨"编制预算草案、预算调整初步方案、决算草案、部门预算草案和提出相关报告，", false, .withParty, "人民代表大会及其常务委员会审查监督重点", "衔接", "一致"⟩
theorem rule_7de628630cf4_10 (e : Evidence) :
    review check_7de628630cf4_10 e = .matched ↔ confirmed check_7de628630cf4_10 e :=
  matched_iff check_7de628630cf4_10 e
example : tests check_7de628630cf4_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第二十条（节选）　县级以上人民政府财政等部门编制预算草案，应当通过适当方式听取本级人大代表、人大财政经济委员会、人大常委会预算工作机构的意见和建议。
通过字限定与同案行为核对
-/
def check_7de628630cf4_20 : Rule :=
  ⟨"县级以上人民政府财政等部门编制预算草案，", false, .channel, "适当方式", "听取", "本级人大代表、人大财政经济委员会、人大常委会预算工作机构的意见和建议"⟩
theorem rule_7de628630cf4_20 (e : Evidence) :
    review check_7de628630cf4_20 e = .matched ↔ confirmed check_7de628630cf4_20 e :=
  matched_iff check_7de628630cf4_20 e
example : tests check_7de628630cf4_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第十七条（节选）　政府、社会、学校和家庭应当对未成年人加强社会主义核心价值观教育，
对字限定与同案行为核对
-/
def check_b7359f663cf3_17 : Rule :=
  ⟨"政府、社会、学校和家庭", false, .regarding, "未成年人", "加强", "社会主义核心价值观教育"⟩
theorem rule_b7359f663cf3_17 (e : Evidence) :
    review check_b7359f663cf3_17 e = .matched ↔ confirmed check_b7359f663cf3_17 e :=
  matched_iff check_b7359f663cf3_17 e
example : tests check_b7359f663cf3_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
