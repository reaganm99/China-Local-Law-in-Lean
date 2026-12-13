import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第七条（节选）　度假区应当为投资者提供良好的投资环境。
为字限定与同案行为核对
-/
def check_c878bac02b72_7 : Rule :=
  ⟨"度假区", false, .forParty, "投资者", "提供", "良好的投资环境"⟩
theorem rule_c878bac02b72_7 (e : Evidence) :
    review check_c878bac02b72_7 e = .matched ↔ confirmed check_c878bac02b72_7 e :=
  matched_iff check_c878bac02b72_7 e
example : tests check_c878bac02b72_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第十二条（节选）　施工单位应当对施工作业人员进行安全生产教育和培训；
对字限定与同案行为核对
-/
def check_80fadcb6927e_12 : Rule :=
  ⟨"施工单位", false, .regarding, "施工作业人员", "进行", "安全生产教育和培训"⟩
theorem rule_80fadcb6927e_12 (e : Evidence) :
    review check_80fadcb6927e_12 e = .matched ↔ confirmed check_80fadcb6927e_12 e :=
  matched_iff check_80fadcb6927e_12 e
example : tests check_80fadcb6927e_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第二十三条（节选）　建设工程施工可能影响电车供电设施安全的，建设单位应当与公共汽车客运经营者协商，
与字限定与同案行为核对
-/
def check_817154cf3755_23 : Rule :=
  ⟨"建设工程施工可能影响电车供电设施安全的，建设单位", false, .withParty, "公共汽车客运经营者", "协商", ""⟩
theorem rule_817154cf3755_23 (e : Evidence) :
    review check_817154cf3755_23 e = .matched ↔ confirmed check_817154cf3755_23 e :=
  matched_iff check_817154cf3755_23 e
example : tests check_817154cf3755_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第四条（节选）　市和区、县（市）人民政府负责本行政区域内的历史文化名城保护和监督管理，应当将历史文化名城保护纳入国民经济和社会发展规划纲要，
将字限定与同案行为核对
-/
def check_f480ea87c881_4 : Rule :=
  ⟨"市和区、县（市）人民政府负责本行政区域内的历史文化名城保护和监督管理，", false, .object, "历史文化名城保护", "纳入", "国民经济和社会发展规划纲要"⟩
theorem rule_f480ea87c881_4 (e : Evidence) :
    review check_f480ea87c881_4 e = .matched ↔ confirmed check_f480ea87c881_4 e :=
  matched_iff check_f480ea87c881_4 e
example : tests check_f480ea87c881_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第二十二条（节选）　经营者应当为乘客提供安全、便捷的服务，
为字限定与同案行为核对
-/
def check_4aceeae286f2_22 : Rule :=
  ⟨"经营者", false, .forParty, "乘客", "提供", "安全、便捷的服务"⟩
theorem rule_4aceeae286f2_22 (e : Evidence) :
    review check_4aceeae286f2_22 e = .matched ↔ confirmed check_4aceeae286f2_22 e :=
  matched_iff check_4aceeae286f2_22 e
example : tests check_4aceeae286f2_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第三十四条（节选）　环境卫生主管部门应当对直接利用、资源化利用场所信息的真实性进行核查。
对字限定与同案行为核对
-/
def check_e93747391600_34 : Rule :=
  ⟨"环境卫生主管部门", false, .regarding, "直接利用、资源化利用场所信息的真实性", "进行", "核查"⟩
theorem rule_e93747391600_34 (e : Evidence) :
    review check_e93747391600_34 e = .matched ↔ confirmed check_e93747391600_34 e :=
  matched_iff check_e93747391600_34 e
example : tests check_e93747391600_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第九条（节选）　为提高志愿服务工作质量，保障志愿服务对象合法权益，志愿服务组织应当对志愿者进行志愿服务基本理念和专门服务的知识、技能培训。
对字限定与同案行为核对
-/
def check_1798c800d825_9 : Rule :=
  ⟨"为提高志愿服务工作质量，保障志愿服务对象合法权益，志愿服务组织", false, .regarding, "志愿者", "进行", "志愿服务基本理念和专门服务的知识、技能培训"⟩
theorem rule_1798c800d825_9 (e : Evidence) :
    review check_1798c800d825_9 e = .matched ↔ confirmed check_1798c800d825_9 e :=
  matched_iff check_1798c800d825_9 e
example : tests check_1798c800d825_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第三十一条（节选）　乡（镇）人民政府、街道办事处和居民委员会、村民委员会应当将文明行为促进工作纳入各自工作日程，
将字限定与同案行为核对
-/
def check_6f77528500ac_31 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和居民委员会、村民委员会", false, .object, "文明行为促进工作", "纳入", "各自工作日程"⟩
theorem rule_6f77528500ac_31 (e : Evidence) :
    review check_6f77528500ac_31 e = .matched ↔ confirmed check_6f77528500ac_31 e :=
  matched_iff check_6f77528500ac_31 e
example : tests check_6f77528500ac_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第十六条（节选）　民用建筑节能评估机构开展节能评估活动应当对成果的准确性和真实性负责。
对字限定与同案行为核对
-/
def check_847d4b1e5572_16 : Rule :=
  ⟨"民用建筑节能评估机构开展节能评估活动", false, .regarding, "成果的准确性和真实性", "负责", ""⟩
theorem rule_847d4b1e5572_16 (e : Evidence) :
    review check_847d4b1e5572_16 e = .matched ↔ confirmed check_847d4b1e5572_16 e :=
  matched_iff check_847d4b1e5572_16 e
example : tests check_847d4b1e5572_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第六十条（节选）　发展和改革、商务、文化旅游、市场监督管理等部门，应当对旅游、住宿等行业提供一次性用品情况开展定期检查。
对字限定与同案行为核对
-/
def check_29d522835563_60 : Rule :=
  ⟨"发展和改革、商务、文化旅游、市场监督管理等部门，", false, .regarding, "旅游、住宿等行业", "提供", "一次性用品情况开展定期检查"⟩
theorem rule_29d522835563_60 (e : Evidence) :
    review check_29d522835563_60 e = .matched ↔ confirmed check_29d522835563_60 e :=
  matched_iff check_29d522835563_60 e
example : tests check_29d522835563_60 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第二十七条（节选）　市人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_5a09125f22fb_27 : Rule :=
  ⟨"市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_5a09125f22fb_27 (e : Evidence) :
    review check_5a09125f22fb_27 e = .matched ↔ confirmed check_5a09125f22fb_27 e :=
  matched_iff check_5a09125f22fb_27 e
example : tests check_5a09125f22fb_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第六十一条（节选）　法制委员会可以对有关具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_5a09125f22fb_61 : Rule :=
  ⟨"法制委员会", true, .regarding, "有关具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_5a09125f22fb_61 (e : Evidence) :
    review check_5a09125f22fb_61 e = .matched ↔ confirmed check_5a09125f22fb_61 e :=
  matched_iff check_5a09125f22fb_61 e
example : tests check_5a09125f22fb_61 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第二十九条（节选）　绩效管理机构应当将绩效评估结果报请绩效管理委员会批准。
将字限定与同案行为核对
-/
def check_1fa10459c64f_29 : Rule :=
  ⟨"绩效管理机构", false, .object, "绩效评估结果", "报请", "绩效管理委员会批准"⟩
theorem rule_1fa10459c64f_29 (e : Evidence) :
    review check_1fa10459c64f_29 e = .matched ↔ confirmed check_1fa10459c64f_29 e :=
  matched_iff check_1fa10459c64f_29 e
example : tests check_1fa10459c64f_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第九条（节选）　市跨境电商综试办应当与驻区机构、有关部门建立合作协调和联动工作机制，
与字限定与同案行为核对
-/
def check_1397956036ca_9 : Rule :=
  ⟨"市跨境电商综试办", false, .withParty, "驻区机构、有关部门", "建立", "合作协调和联动工作机制"⟩
theorem rule_1397956036ca_9 (e : Evidence) :
    review check_1397956036ca_9 e = .matched ↔ confirmed check_1397956036ca_9 e :=
  matched_iff check_1397956036ca_9 e
example : tests check_1397956036ca_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
