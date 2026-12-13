import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十一条（节选）　市、县（市）区人民政府应当与人民法院、人民检察院建立健全府院联动工作机制，
与字限定与同案行为核对
-/
def check_45549668c7df_71 : Rule :=
  ⟨"市、县（市）区人民政府", false, .withParty, "人民法院、人民检察院", "建立", "健全府院联动工作机制"⟩
theorem rule_45549668c7df_71 (e : Evidence) :
    review check_45549668c7df_71 e = .matched ↔ confirmed check_45549668c7df_71 e :=
  matched_iff check_45549668c7df_71 e
example : tests check_45549668c7df_71 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第十五条（节选）　新建住宅项目配套建设养老服务用房权属归县（市）区人民政府所有的，项目建设单位在新建住宅项目验收合格后，应当将配套建设的养老服务用房无偿移交县（市）区人民政府，
将字限定与同案行为核对
-/
def check_1f7058b70cb9_15 : Rule :=
  ⟨"新建住宅项目配套建设养老服务用房权属归县（市）区人民政府所有的，项目建设单位在新建住宅项目验收合格后，", false, .object, "配套建设的养老服务用房无偿", "移交", "县（市）区人民政府"⟩
theorem rule_1f7058b70cb9_15 (e : Evidence) :
    review check_1f7058b70cb9_15 e = .matched ↔ confirmed check_1f7058b70cb9_15 e :=
  matched_iff check_1f7058b70cb9_15 e
example : tests check_1f7058b70cb9_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第三十一条（节选）　畜禽养殖户应当对畜禽粪污进行收集，
对字限定与同案行为核对
-/
def check_b66879de6dcf_31 : Rule :=
  ⟨"畜禽养殖户", false, .regarding, "畜禽粪污", "进行", "收集"⟩
theorem rule_b66879de6dcf_31 (e : Evidence) :
    review check_b66879de6dcf_31 e = .matched ↔ confirmed check_b66879de6dcf_31 e :=
  matched_iff check_b66879de6dcf_31 e
example : tests check_b66879de6dcf_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第四十七条（节选）　常务委员会法制工作委员会可以对有关具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_3808b0159140_47 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "有关具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_3808b0159140_47 (e : Evidence) :
    review check_3808b0159140_47 e = .matched ↔ confirmed check_3808b0159140_47 e :=
  matched_iff check_3808b0159140_47 e
example : tests check_3808b0159140_47 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第八条（节选）　需要进行地震安全性评价的建设工程，建设单位应当在工程设计前组织完成地震安全性评价工作。
在字限定与同案行为核对
-/
def check_2a6b89065aaa_8 : Rule :=
  ⟨"需要进行地震安全性评价的建设工程，建设单位", false, .setting, "工程设计前", "组织", "完成地震安全性评价工作"⟩
theorem rule_2a6b89065aaa_8 (e : Evidence) :
    review check_2a6b89065aaa_8 e = .matched ↔ confirmed check_2a6b89065aaa_8 e :=
  matched_iff check_2a6b89065aaa_8 e
example : tests check_2a6b89065aaa_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第六十条（节选）　在乡、村庄规划区内进行乡村公共设施、公益事业建设和村民住宅建设的，建设单位或者个人应当向乡（镇）人民政府提出申请，
向字限定与同案行为核对
-/
def check_5152916e18a2_60 : Rule :=
  ⟨"在乡、村庄规划区内进行乡村公共设施、公益事业建设和村民住宅建设的，建设单位或者个人", false, .toward, "乡（镇）人民政府", "提出", "申请"⟩
theorem rule_5152916e18a2_60 (e : Evidence) :
    review check_5152916e18a2_60 e = .matched ↔ confirmed check_5152916e18a2_60 e :=
  matched_iff check_5152916e18a2_60 e
example : tests check_5152916e18a2_60 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十八条（节选）　有关部门和单位的城市建设和运行的信息化系统应当与市数字化城市管理平台实现互联互通、资源共享。
与字限定与同案行为核对
-/
def check_0b4d06f02c98_38 : Rule :=
  ⟨"有关部门和单位的城市建设和运行的信息化系统", false, .withParty, "市数字化城市管理平台", "实现", "互联互通、资源共享"⟩
theorem rule_0b4d06f02c98_38 (e : Evidence) :
    review check_0b4d06f02c98_38 e = .matched ↔ confirmed check_0b4d06f02c98_38 e :=
  matched_iff check_0b4d06f02c98_38 e
example : tests check_0b4d06f02c98_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十七条（节选）　文物保护责任人应当与市、县（市）文物主管部门签订文物保护责任书，
与字限定与同案行为核对
-/
def check_5308d29a92f2_17 : Rule :=
  ⟨"文物保护责任人", false, .withParty, "市、县（市）文物主管部门", "签订", "文物保护责任书"⟩
theorem rule_5308d29a92f2_17 (e : Evidence) :
    review check_5308d29a92f2_17 e = .matched ↔ confirmed check_5308d29a92f2_17 e :=
  matched_iff check_5308d29a92f2_17 e
example : tests check_5308d29a92f2_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第十一条（节选）　机关、团体、企业、事业单位和其他社会组织，应当为档案机构提供必要的物质条件，
为字限定与同案行为核对
-/
def check_9ee2f44c6a15_11 : Rule :=
  ⟨"机关、团体、企业、事业单位和其他社会组织，", false, .forParty, "档案机构", "提供", "必要的物质条件"⟩
theorem rule_9ee2f44c6a15_11 (e : Evidence) :
    review check_9ee2f44c6a15_11 e = .matched ↔ confirmed check_9ee2f44c6a15_11 e :=
  matched_iff check_9ee2f44c6a15_11 e
example : tests check_9ee2f44c6a15_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第三条（节选）　市、县（市)区人民政府应当将残疾人事业纳入国民经济和社会发展规划，
将字限定与同案行为核对
-/
def check_173809891173_3 : Rule :=
  ⟨"市、县（市)区人民政府", false, .object, "残疾人事业", "纳入", "国民经济和社会发展规划"⟩
theorem rule_173809891173_3 (e : Evidence) :
    review check_173809891173_3 e = .matched ↔ confirmed check_173809891173_3 e :=
  matched_iff check_173809891173_3 e
example : tests check_173809891173_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第二十七条（节选）　取水人应当对水位、水量、水质等进行监测，
对字限定与同案行为核对
-/
def check_16ca5008cc00_27 : Rule :=
  ⟨"取水人", false, .regarding, "水位、水量、水质等", "进行", "监测"⟩
theorem rule_16ca5008cc00_27 (e : Evidence) :
    review check_16ca5008cc00_27 e = .matched ↔ confirmed check_16ca5008cc00_27 e :=
  matched_iff check_16ca5008cc00_27 e
example : tests check_16ca5008cc00_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第二十六条（节选）　向永久基本农田提供肥料和作为肥料的城市垃圾、污泥、灌溉污水的，必须向同级农业、蔬菜、环境保护行政主管部门提出报告和有关资料，
向字限定与同案行为核对
-/
def check_ed6aa9107147_26 : Rule :=
  ⟨"向永久基本农田提供肥料和作为肥料的城市垃圾、污泥、灌溉污水的，", false, .toward, "同级农业、蔬菜、环境保护行政主管部门", "提出", "报告和有关资料"⟩
theorem rule_ed6aa9107147_26 (e : Evidence) :
    review check_ed6aa9107147_26 e = .matched ↔ confirmed check_ed6aa9107147_26 e :=
  matched_iff check_ed6aa9107147_26 e
example : tests check_ed6aa9107147_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第四十二条（节选）　有关部门在开展文明单位、文明社区、文明乡村、文明街道、文明家庭等精神文明创建活动中，应当将生活垃圾源头减量与分类情况纳入评选标准。
将字限定与同案行为核对
-/
def check_37a5d2476fb6_42 : Rule :=
  ⟨"有关部门在开展文明单位、文明社区、文明乡村、文明街道、文明家庭等精神文明创建活动中，", false, .object, "生活垃圾源头减量与分类情况", "纳入", "评选标准"⟩
theorem rule_37a5d2476fb6_42 (e : Evidence) :
    review check_37a5d2476fb6_42 e = .matched ↔ confirmed check_37a5d2476fb6_42 e :=
  matched_iff check_37a5d2476fb6_42 e
example : tests check_37a5d2476fb6_42 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第五条（节选）　本市制定流域保护地方性法规、政府规章等规范性文件，应当与四平市、辽源市沟通协商，
与字限定与同案行为核对
-/
def check_a5f58f2ad871_5 : Rule :=
  ⟨"本市制定流域保护地方性法规、政府规章等规范性文件，", false, .withParty, "四平市、辽源市沟通", "协商", ""⟩
theorem rule_a5f58f2ad871_5 (e : Evidence) :
    review check_a5f58f2ad871_5 e = .matched ↔ confirmed check_a5f58f2ad871_5 e :=
  matched_iff check_a5f58f2ad871_5 e
example : tests check_a5f58f2ad871_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第二十七条（节选）　机关、企事业单位、物业服务单位、村（居）民委员会等，应当为邮政企业、快递企业投递邮件、快件提供通行、临时停车、派送等便利，
为字限定与同案行为核对
-/
def check_ecc38452e79c_27 : Rule :=
  ⟨"机关、企事业单位、物业服务单位、村（居）民委员会等，", false, .forParty, "邮政企业、快递企业投递邮件、快件", "提供", "通行、临时停车、派送等便利"⟩
theorem rule_ecc38452e79c_27 (e : Evidence) :
    review check_ecc38452e79c_27 e = .matched ↔ confirmed check_ecc38452e79c_27 e :=
  matched_iff check_ecc38452e79c_27 e
example : tests check_ecc38452e79c_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
