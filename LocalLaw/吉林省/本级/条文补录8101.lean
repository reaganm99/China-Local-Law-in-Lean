import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第二十七条（节选）　展销会、博览会、交易会等展会活动的主办方可以与参展商在合同中签订专利保护条款，
与字限定与同案行为核对
-/
def check_8ba98cc32898_27 : Rule :=
  ⟨"展销会、博览会、交易会等展会活动的主办方", true, .withParty, "参展商在合同中", "签订", "专利保护条款"⟩
theorem rule_8ba98cc32898_27 (e : Evidence) :
    review check_8ba98cc32898_27 e = .matched ↔ confirmed check_8ba98cc32898_27 e :=
  matched_iff check_8ba98cc32898_27 e
example : tests check_8ba98cc32898_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三十四条（节选）　省人民政府和有关的县（市、区）人民政府应当对人参产业发展予以资金扶持。
对字限定与同案行为核对
-/
def check_2e4d9cf7473b_34 : Rule :=
  ⟨"省人民政府和有关的县（市、区）人民政府", false, .regarding, "人参产业发展", "予以", "资金扶持"⟩
theorem rule_2e4d9cf7473b_34 (e : Evidence) :
    review check_2e4d9cf7473b_34 e = .matched ↔ confirmed check_2e4d9cf7473b_34 e :=
  matched_iff check_2e4d9cf7473b_34 e
example : tests check_2e4d9cf7473b_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第十九条（节选）　可以向常务委员会提出属于常务委员会职权范围内的议案，
向字限定与同案行为核对
-/
def check_896b435b3e96_19 : Rule :=
  ⟨"", true, .toward, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_896b435b3e96_19 (e : Evidence) :
    review check_896b435b3e96_19 e = .matched ↔ confirmed check_896b435b3e96_19 e :=
  matched_iff check_896b435b3e96_19 e
example : tests check_896b435b3e96_19 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十一条（节选）　可以向常务委员会提出组织关于特定问题的调查委员会，
向字限定与同案行为核对
-/
def check_896b435b3e96_31 : Rule :=
  ⟨"", true, .toward, "常务委员会", "提出", "组织关于特定问题的调查委员会"⟩
theorem rule_896b435b3e96_31 (e : Evidence) :
    review check_896b435b3e96_31 e = .matched ↔ confirmed check_896b435b3e96_31 e :=
  matched_iff check_896b435b3e96_31 e
example : tests check_896b435b3e96_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十七条（节选）　必要时，可以向常务委员会提出报告。
向字限定与同案行为核对
-/
def check_896b435b3e96_37 : Rule :=
  ⟨"必要时，", true, .toward, "常务委员会", "提出", "报告"⟩
theorem rule_896b435b3e96_37 (e : Evidence) :
    review check_896b435b3e96_37 e = .matched ↔ confirmed check_896b435b3e96_37 e :=
  matched_iff check_896b435b3e96_37 e
example : tests check_896b435b3e96_37 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第十四条（节选）　主席团常务主席可以对属于主席团职权范围内的事项向主席团提出建议。
对字限定与同案行为核对
-/
def check_d63fdf5fb53d_14 : Rule :=
  ⟨"主席团常务主席", true, .regarding, "属于主席团职权范围内的事项向主席团", "提出", "建议"⟩
theorem rule_d63fdf5fb53d_14 (e : Evidence) :
    review check_d63fdf5fb53d_14 e = .matched ↔ confirmed check_d63fdf5fb53d_14 e :=
  matched_iff check_d63fdf5fb53d_14 e
example : tests check_d63fdf5fb53d_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第三十三条（节选）　各政党、各人民团体和选民提出的候选人名单由选举委员会汇总后，交各选区选民反复酝酿、讨论、协商，根据较多数选民的意见，确定正式代表候选人名单，正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前公布。
在字限定与同案行为核对
-/
def check_b609e7393bec_33 : Rule :=
  ⟨"各政党、各人民团体和选民提出的候选人名单由选举委员会汇总后，交各选区选民反复酝酿、讨论、协商，根据较多数选民的意见，确定正式代表候选人名单，正式代表候选人名单及代表候选人的基本情况", false, .setting, "选举日的七日以前", "公布", ""⟩
theorem rule_b609e7393bec_33 (e : Evidence) :
    review check_b609e7393bec_33 e = .matched ↔ confirmed check_b609e7393bec_33 e :=
  matched_iff check_b609e7393bec_33 e
example : tests check_b609e7393bec_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第八十三条（节选）　常务委员会法制工作机构可以对地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_cd18224d19e5_83 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_cd18224d19e5_83 (e : Evidence) :
    review check_cd18224d19e5_83 e = .matched ↔ confirmed check_cd18224d19e5_83 e :=
  matched_iff check_cd18224d19e5_83 e
example : tests check_cd18224d19e5_83 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第九条（节选）　城市人民政府应当在国土空间规划中确定相关城市公共客运设施用地，
在字限定与同案行为核对
-/
def check_4f7b9d5e80c3_9 : Rule :=
  ⟨"城市人民政府", false, .setting, "国土空间规划中", "确定", "相关城市公共客运设施用地"⟩
theorem rule_4f7b9d5e80c3_9 (e : Evidence) :
    review check_4f7b9d5e80c3_9 e = .matched ↔ confirmed check_4f7b9d5e80c3_9 e :=
  matched_iff check_4f7b9d5e80c3_9 e
example : tests check_4f7b9d5e80c3_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第二十八条（节选）　儿童的监护人应当为儿童提供必要的教育条件。
为字限定与同案行为核对
-/
def check_fa9cb7ce2361_28 : Rule :=
  ⟨"儿童的监护人", false, .forParty, "儿童", "提供", "必要的教育条件"⟩
theorem rule_fa9cb7ce2361_28 (e : Evidence) :
    review check_fa9cb7ce2361_28 e = .matched ↔ confirmed check_fa9cb7ce2361_28 e :=
  matched_iff check_fa9cb7ce2361_28 e
example : tests check_fa9cb7ce2361_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十二条（节选）　财政经济委员会或者财政经济工作机构根据常务委员会会议听取和审议国民经济和社会发展计划执行情况报告的需要，可以对计划执行情况和经济运行情况进行调查分析研究，
对字限定与同案行为核对
-/
def check_8c311be551e7_22 : Rule :=
  ⟨"财政经济委员会或者财政经济工作机构根据常务委员会会议听取和审议国民经济和社会发展计划执行情况报告的需要，", true, .regarding, "计划执行情况和经济运行情况", "进行", "调查分析研究"⟩
theorem rule_8c311be551e7_22 (e : Evidence) :
    review check_8c311be551e7_22 e = .matched ↔ confirmed check_8c311be551e7_22 e :=
  matched_iff check_8c311be551e7_22 e
example : tests check_8c311be551e7_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第十四条（节选）　各部门、各单位在安排职工生活、调整工作岗位，子女入托和入学等方面，同等条件下应当对归侨、侨眷给予优先照顾。
对字限定与同案行为核对
-/
def check_76896c41a232_14 : Rule :=
  ⟨"各部门、各单位在安排职工生活、调整工作岗位，子女入托和入学等方面，同等条件下", false, .regarding, "归侨、侨眷", "给予", "优先照顾"⟩
theorem rule_76896c41a232_14 (e : Evidence) :
    review check_76896c41a232_14 e = .matched ↔ confirmed check_76896c41a232_14 e :=
  matched_iff check_76896c41a232_14 e
example : tests check_76896c41a232_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当与中小学校、幼儿园、婴幼儿照护服务机构、社区密切配合，
与字限定与同案行为核对
-/
def check_2c2c9f7ed72f_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人", false, .withParty, "中小学校、幼儿园、婴幼儿照护服务机构、社区密切", "配合", ""⟩
theorem rule_2c2c9f7ed72f_10 (e : Evidence) :
    review check_2c2c9f7ed72f_10 e = .matched ↔ confirmed check_2c2c9f7ed72f_10 e :=
  matched_iff check_2c2c9f7ed72f_10 e
example : tests check_2c2c9f7ed72f_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第四十六条（节选）　高等院校应当对高校毕业生就业进行指导，
对字限定与同案行为核对
-/
def check_e90f7417c287_46 : Rule :=
  ⟨"高等院校", false, .regarding, "高校毕业生就业", "进行", "指导"⟩
theorem rule_e90f7417c287_46 (e : Evidence) :
    review check_e90f7417c287_46 e = .matched ↔ confirmed check_e90f7417c287_46 e :=
  matched_iff check_e90f7417c287_46 e
example : tests check_e90f7417c287_46 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第十九条（节选）　架设通信和电力等线路、埋设地下缆线或者管道等，应当与广播电视传输光（电）缆保持安全距离。
与字限定与同案行为核对
-/
def check_68763c07e918_19 : Rule :=
  ⟨"架设通信和电力等线路、埋设地下缆线或者管道等，", false, .withParty, "广播电视传输光（电）缆", "保持", "安全距离"⟩
theorem rule_68763c07e918_19 (e : Evidence) :
    review check_68763c07e918_19 e = .matched ↔ confirmed check_68763c07e918_19 e :=
  matched_iff check_68763c07e918_19 e
example : tests check_68763c07e918_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第十一条（节选）　施工图审查机构承接施工图审查业务，应当与建设单位签订审查合同。
与字限定与同案行为核对
-/
def check_35b941641280_11 : Rule :=
  ⟨"施工图审查机构承接施工图审查业务，", false, .withParty, "建设单位", "签订", "审查合同"⟩
theorem rule_35b941641280_11 (e : Evidence) :
    review check_35b941641280_11 e = .matched ↔ confirmed check_35b941641280_11 e :=
  matched_iff check_35b941641280_11 e
example : tests check_35b941641280_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第三十七条（节选）　旅游主管部门和其他有关部门应当为旅游业投资提供信息和其他相关服务。
为字限定与同案行为核对
-/
def check_919056f00d1e_37 : Rule :=
  ⟨"旅游主管部门和其他有关部门", false, .forParty, "旅游业投资", "提供", "信息和其他相关服务"⟩
theorem rule_919056f00d1e_37 (e : Evidence) :
    review check_919056f00d1e_37 e = .matched ↔ confirmed check_919056f00d1e_37 e :=
  matched_iff check_919056f00d1e_37 e
example : tests check_919056f00d1e_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第二十一条（节选）　无线电台（站）的使用者应当对无线电发射设备和天线进行维护和管理，
对字限定与同案行为核对
-/
def check_f7d5f7ad694b_21 : Rule :=
  ⟨"无线电台（站）的使用者", false, .regarding, "无线电发射设备和天线", "进行", "维护和管理"⟩
theorem rule_f7d5f7ad694b_21 (e : Evidence) :
    review check_f7d5f7ad694b_21 e = .matched ↔ confirmed check_f7d5f7ad694b_21 e :=
  matched_iff check_f7d5f7ad694b_21 e
example : tests check_f7d5f7ad694b_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四十一条（节选）　森林火灾扑灭后，火灾扑救队伍应当对火灾现场进行全面检查，
对字限定与同案行为核对
-/
def check_016e878c4211_41 : Rule :=
  ⟨"森林火灾扑灭后，火灾扑救队伍", false, .regarding, "火灾现场", "进行", "全面检查"⟩
theorem rule_016e878c4211_41 (e : Evidence) :
    review check_016e878c4211_41 e = .matched ↔ confirmed check_016e878c4211_41 e :=
  matched_iff check_016e878c4211_41 e
example : tests check_016e878c4211_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第十九条（节选）　各级无线电管理机构、电信和信息产业部门应当与气象主管机构密切配合，
与字限定与同案行为核对
-/
def check_9f629c603d43_19 : Rule :=
  ⟨"各级无线电管理机构、电信和信息产业部门", false, .withParty, "气象主管机构密切", "配合", ""⟩
theorem rule_9f629c603d43_19 (e : Evidence) :
    review check_9f629c603d43_19 e = .matched ↔ confirmed check_9f629c603d43_19 e :=
  matched_iff check_9f629c603d43_19 e
example : tests check_9f629c603d43_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第二十三条（节选）　省、市（州）人民政府应当将政府粮食储备情况列为年度国有资产报告内容，
将字限定与同案行为核对
-/
def check_48e77c1b2f4f_23 : Rule :=
  ⟨"省、市（州）人民政府", false, .object, "政府粮食储备情况", "列为", "年度国有资产报告内容"⟩
theorem rule_48e77c1b2f4f_23 (e : Evidence) :
    review check_48e77c1b2f4f_23 e = .matched ↔ confirmed check_48e77c1b2f4f_23 e :=
  matched_iff check_48e77c1b2f4f_23 e
example : tests check_48e77c1b2f4f_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第五十一条（节选）　红色资源管理部门应当对志愿服务组织给予指导、支持和保障。
对字限定与同案行为核对
-/
def check_72d025b3457e_51 : Rule :=
  ⟨"红色资源管理部门", false, .regarding, "志愿服务组织", "给予", "指导、支持和保障"⟩
theorem rule_72d025b3457e_51 (e : Evidence) :
    review check_72d025b3457e_51 e = .matched ↔ confirmed check_72d025b3457e_51 e :=
  matched_iff check_72d025b3457e_51 e
example : tests check_72d025b3457e_51 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第二十九条（节选）　国有资金参与投资建设的公共建筑，未达到设计使用年限，因公共利益需要，确需提前拆除的，应当向社会公示，
向字限定与同案行为核对
-/
def check_f4c0d6af6ef0_29 : Rule :=
  ⟨"国有资金参与投资建设的公共建筑，未达到设计使用年限，因公共利益需要，确需提前拆除的，", false, .toward, "社会", "公示", ""⟩
theorem rule_f4c0d6af6ef0_29 (e : Evidence) :
    review check_f4c0d6af6ef0_29 e = .matched ↔ confirmed check_f4c0d6af6ef0_29 e :=
  matched_iff check_f4c0d6af6ef0_29 e
example : tests check_f4c0d6af6ef0_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第三十一条（节选）　县级以上人民政府教育、人力资源和社会保障等部门和行业组织，应当为学校和企业提供产教融合相关信息，
为字限定与同案行为核对
-/
def check_0cf2fb8e93ea_31 : Rule :=
  ⟨"县级以上人民政府教育、人力资源和社会保障等部门和行业组织，", false, .forParty, "学校和企业", "提供", "产教融合相关信息"⟩
theorem rule_0cf2fb8e93ea_31 (e : Evidence) :
    review check_0cf2fb8e93ea_31 e = .matched ↔ confirmed check_0cf2fb8e93ea_31 e :=
  matched_iff check_0cf2fb8e93ea_31 e
example : tests check_0cf2fb8e93ea_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十三条（节选）　辐射项目竣工后，项目建设单位应当向审批单位提出辐射防护设施竣工验收申请，
向字限定与同案行为核对
-/
def check_480a04fad682_13 : Rule :=
  ⟨"辐射项目竣工后，项目建设单位", false, .toward, "审批单位", "提出", "辐射防护设施竣工验收申请"⟩
theorem rule_480a04fad682_13 (e : Evidence) :
    review check_480a04fad682_13 e = .matched ↔ confirmed check_480a04fad682_13 e :=
  matched_iff check_480a04fad682_13 e
example : tests check_480a04fad682_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第六十二条（节选）　对取用水总量接近控制指标的区域，应当对新增取水量进行限制。
对字限定与同案行为核对
-/
def check_219ff7648ca9_62 : Rule :=
  ⟨"对取用水总量接近控制指标的区域，", false, .regarding, "新增取水量", "进行", "限制"⟩
theorem rule_219ff7648ca9_62 (e : Evidence) :
    review check_219ff7648ca9_62 e = .matched ↔ confirmed check_219ff7648ca9_62 e :=
  matched_iff check_219ff7648ca9_62 e
example : tests check_219ff7648ca9_62 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第三十九条（节选）　邮政企业、快递企业应当对其从业人员加强法律法规、职业操守、服务规范、作业规范、安全生产、车辆安全驾驶等方面的教育和培训。
对字限定与同案行为核对
-/
def check_efd5e265efff_39 : Rule :=
  ⟨"邮政企业、快递企业", false, .regarding, "其从业人员", "加强", "法律法规、职业操守、服务规范、作业规范、安全生产、车辆安全驾驶等方面的教育和培训"⟩
theorem rule_efd5e265efff_39 (e : Evidence) :
    review check_efd5e265efff_39 e = .matched ↔ confirmed check_efd5e265efff_39 e :=
  matched_iff check_efd5e265efff_39 e
example : tests check_efd5e265efff_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第二十一条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩应当在生产经营场所显著位置公示登记证、备案卡、从业人员健康证明，
在字限定与同案行为核对
-/
def check_3ca79ad0afe8_21 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩", false, .setting, "生产经营场所显著位置", "公示", "登记证、备案卡、从业人员健康证明"⟩
theorem rule_3ca79ad0afe8_21 (e : Evidence) :
    review check_3ca79ad0afe8_21 e = .matched ↔ confirmed check_3ca79ad0afe8_21 e :=
  matched_iff check_3ca79ad0afe8_21 e
example : tests check_3ca79ad0afe8_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
