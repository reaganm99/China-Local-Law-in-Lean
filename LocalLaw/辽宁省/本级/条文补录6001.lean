import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十五条（节选）　自贸试验区应当完善境外投资合作业务管理和服务措施，支持境外投资企业以境外资产和股权、矿权等权益抵押获得贷款。
并列行动分别核对
-/
def check_717d784f77f3_15 : Rule :=
  ⟨"自贸试验区应当", "完善境外投资合作业务管理和服务措施", "", "支持境外投资企业以境外资产和股权、矿权等权益抵押获得贷款", .must⟩
theorem rule_717d784f77f3_15 (e : Evidence) :
    review check_717d784f77f3_15 e = .met ↔ complete check_717d784f77f3_15 e :=
  met_iff check_717d784f77f3_15 e
example : tests check_717d784f77f3_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四十二条（节选）　自贸试验区应当完善配套税收政策，逐步推行上海、天津、广东、福建等自贸试验区已经试点的税收政策。
并列行动分别核对
-/
def check_717d784f77f3_42 : Rule :=
  ⟨"自贸试验区应当", "完善配套税收政策", "", "逐步推行上海、天津、广东、福建等自贸试验区已经试点的税收政策", .must⟩
theorem rule_717d784f77f3_42 (e : Evidence) :
    review check_717d784f77f3_42 e = .met ↔ complete check_717d784f77f3_42 e :=
  met_iff check_717d784f77f3_42 e
example : tests check_717d784f77f3_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第十八条（节选）　质量技术监督、经济和信息化等有关行政部门，应当引导、支持拥有自主专利的单位和个人参与国家标准、行业标准、地方标准的制定工作，推动自主专利形成相关技术标准。
并列行动分别核对
-/
def check_c68baed0e66b_18 : Rule :=
  ⟨"质量技术监督、经济和信息化等有关行政部门，应当", "引导、支持拥有自主专利的单位和个人参与国家标准、行业标准、地方标准的制定工作", "", "推动自主专利形成相关技术标准", .must⟩
theorem rule_c68baed0e66b_18 (e : Evidence) :
    review check_c68baed0e66b_18 e = .met ↔ complete check_c68baed0e66b_18 e :=
  met_iff check_c68baed0e66b_18 e
example : tests check_c68baed0e66b_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第二十二条（节选）　从工程直接取水的用水单位应当与工程管理单位签订供用水合同，并及时足额缴纳水费。
同案两步履行核对
-/
def check_16a55e2d1ea0_22 : Rule :=
  ⟨"从工程直接取水的用水单位应当", "与工程管理单位签订供用水合同", "并", "及时足额缴纳水费", .must⟩
theorem rule_16a55e2d1ea0_22 (e : Evidence) :
    review check_16a55e2d1ea0_22 e = .met ↔ complete check_16a55e2d1ea0_22 e :=
  met_iff check_16a55e2d1ea0_22 e
example : tests check_16a55e2d1ea0_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第四条（节选）　价格监督检查必须保护合法、公平正当的价格竞争，制止价格欺诈、价格垄断、牟取暴利和乱涨价、滥收费等扰乱市场价格秩序和破坏物价稳定的价格违法行为。
并列行动分别核对
-/
def check_74eb9f6ab263_4 : Rule :=
  ⟨"价格监督检查必须", "保护合法、公平正当的价格竞争", "", "制止价格欺诈、价格垄断、牟取暴利和乱涨价、滥收费等扰乱市场价格秩序和破坏物价稳定的价格违法行为", .must⟩
theorem rule_74eb9f6ab263_4 (e : Evidence) :
    review check_74eb9f6ab263_4 e = .met ↔ complete check_74eb9f6ab263_4 e :=
  met_iff check_74eb9f6ab263_4 e
example : tests check_74eb9f6ab263_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第三十五条（节选）　对涉企行政事业性收费、政府性基金项目，以及实施政府定价或者指导价的经营服务性收费项目实行清单管理，财政、发改等部门每年应当依法核定，并在政府网站向社会公布清单目录。
同案两步履行核对
-/
def check_40647c718fb4_35 : Rule :=
  ⟨"对涉企行政事业性收费、政府性基金项目，以及实施政府定价或者指导价的经营服务性收费项目实行清单管理，财政、发改等部门每年应当", "依法核定", "并", "在政府网站向社会公布清单目录", .must⟩
theorem rule_40647c718fb4_35 (e : Evidence) :
    review check_40647c718fb4_35 e = .met ↔ complete check_40647c718fb4_35 e :=
  met_iff check_40647c718fb4_35 e
example : tests check_40647c718fb4_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十一条（节选）　省、市、县人民政府及其有关部门拖欠市场主体工程款、政府采购款等款项，应当与市场主体签订书面还款协议，并依法纳入预算。
同案两步履行核对
-/
def check_40647c718fb4_51 : Rule :=
  ⟨"省、市、县人民政府及其有关部门拖欠市场主体工程款、政府采购款等款项，应当", "与市场主体签订书面还款协议", "并", "依法纳入预算", .must⟩
theorem rule_40647c718fb4_51 (e : Evidence) :
    review check_40647c718fb4_51 e = .met ↔ complete check_40647c718fb4_51 e :=
  met_iff check_40647c718fb4_51 e
example : tests check_40647c718fb4_51 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第二十五条（节选）　收费所得应当用于公共体育设施的日常维修、保养和管理，不得挪作他用。
同案履行及禁止核对
-/
def check_8524f5f043c9_25 : Rule :=
  ⟨"收费所得应当", "用于公共体育设施的日常维修、保养和管理", "不得", "挪作他用", .mustNot⟩
theorem rule_8524f5f043c9_25 (e : Evidence) :
    review check_8524f5f043c9_25 e = .met ↔ complete check_8524f5f043c9_25 e :=
  met_iff check_8524f5f043c9_25 e
example : tests check_8524f5f043c9_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第二十五条（节选）　农业机械作业者提供有偿作业服务，应当按照农业机械作业标准或者技术规范进行，并保证作业质量。
同案两步履行核对
-/
def check_fe950581c609_25 : Rule :=
  ⟨"农业机械作业者提供有偿作业服务，应当", "按照农业机械作业标准或者技术规范进行", "并", "保证作业质量", .must⟩
theorem rule_fe950581c609_25 (e : Evidence) :
    review check_fe950581c609_25 e = .met ↔ complete check_fe950581c609_25 e :=
  met_iff check_fe950581c609_25 e
example : tests check_fe950581c609_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
原文节选
第五条（节选）　对列入清单管理的工作事项，乡镇人民政府、街道办事处和有关部门应当提供必要的经费、工作条件、信息支持，并进行业务指导。
同案两步履行核对
-/
def check_f2ac13c1d25c_5 : Rule :=
  ⟨"对列入清单管理的工作事项，乡镇人民政府、街道办事处和有关部门应当", "提供必要的经费、工作条件、信息支持", "并", "进行业务指导", .must⟩
theorem rule_f2ac13c1d25c_5 (e : Evidence) :
    review check_f2ac13c1d25c_5 e = .met ↔ complete check_f2ac13c1d25c_5 e :=
  met_iff check_f2ac13c1d25c_5 e
example : tests check_f2ac13c1d25c_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当履行对辖区内学校安全工作的领导、协调、监督、检查的职责，保障学校安全。
并列行动分别核对
-/
def check_343cf70ce6f5_4 : Rule :=
  ⟨"省、市、县（含县级市、区，下同）人民政府应当", "履行对辖区内学校安全工作的领导、协调、监督、检查的职责", "", "保障学校安全", .must⟩
theorem rule_343cf70ce6f5_4 (e : Evidence) :
    review check_343cf70ce6f5_4 e = .met ↔ complete check_343cf70ce6f5_4 e :=
  met_iff check_343cf70ce6f5_4 e
example : tests check_343cf70ce6f5_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第五十六条（节选）　省、市、县人民政府及其有关部门应当做好与生产安全事故相关的政务舆情回应工作，及时发布事故权威信息。
并列行动分别核对
-/
def check_bc112a34703f_56 : Rule :=
  ⟨"省、市、县人民政府及其有关部门应当", "做好与生产安全事故相关的政务舆情回应工作", "", "及时发布事故权威信息", .must⟩
theorem rule_bc112a34703f_56 (e : Evidence) :
    review check_bc112a34703f_56 e = .met ↔ complete check_bc112a34703f_56 e :=
  met_iff check_bc112a34703f_56 e
example : tests check_bc112a34703f_56 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第二十条（节选）　宗教活动场所管理组织成员应当爱国守法、诚实守信、公正廉洁、办事民主，并具备必要的宗教学识和管理能力。
同案两步履行核对
-/
def check_882c7199b59d_20 : Rule :=
  ⟨"宗教活动场所管理组织成员应当", "爱国守法、诚实守信、公正廉洁、办事民主", "并", "具备必要的宗教学识和管理能力", .must⟩
theorem rule_882c7199b59d_20 (e : Evidence) :
    review check_882c7199b59d_20 e = .met ↔ complete check_882c7199b59d_20 e :=
  met_iff check_882c7199b59d_20 e
example : tests check_882c7199b59d_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第二十七条（节选）　进入宗教活动场所的人员，应当尊重该宗教的信仰和习俗，不得干扰正常的宗教活动。
同案履行及禁止核对
-/
def check_882c7199b59d_27 : Rule :=
  ⟨"进入宗教活动场所的人员，应当", "尊重该宗教的信仰和习俗", "不得", "干扰正常的宗教活动", .mustNot⟩
theorem rule_882c7199b59d_27 (e : Evidence) :
    review check_882c7199b59d_27 e = .met ↔ complete check_882c7199b59d_27 e :=
  met_iff check_882c7199b59d_27 e
example : tests check_882c7199b59d_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第六条（节选）　企业的名称、牌匾、广告及其在境内销售的产品包装、说明，应当以国家通用语言文字为基本的用语用字，不得单独使用外国文字。
同案履行及禁止核对
-/
def check_0473f72108c5_6 : Rule :=
  ⟨"企业的名称、牌匾、广告及其在境内销售的产品包装、说明，应当", "以国家通用语言文字为基本的用语用字", "不得", "单独使用外国文字", .mustNot⟩
theorem rule_0473f72108c5_6 (e : Evidence) :
    review check_0473f72108c5_6 e = .met ↔ complete check_0473f72108c5_6 e :=
  met_iff check_0473f72108c5_6 e
example : tests check_0473f72108c5_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第十条（节选）　公共场所和公共设施名称标志，应当使用规范汉字，不得单独使用外国文字。
同案履行及禁止核对
-/
def check_0473f72108c5_10 : Rule :=
  ⟨"公共场所和公共设施名称标志，应当", "使用规范汉字", "不得", "单独使用外国文字", .mustNot⟩
theorem rule_0473f72108c5_10 (e : Evidence) :
    review check_0473f72108c5_10 e = .met ↔ complete check_0473f72108c5_10 e :=
  met_iff check_0473f72108c5_10 e
example : tests check_0473f72108c5_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第十二条（节选）　各类开发区以及教育、科技园区、旅游度假区等的规划建设，应当纳入城市的统一规划管理，不得违背省域城镇体系规划、城市总体规划、镇总体规划。
同案履行及禁止核对
-/
def check_13dc0411ae5a_12 : Rule :=
  ⟨"各类开发区以及教育、科技园区、旅游度假区等的规划建设，应当", "纳入城市的统一规划管理", "不得", "违背省域城镇体系规划、城市总体规划、镇总体规划", .mustNot⟩
theorem rule_13dc0411ae5a_12 (e : Evidence) :
    review check_13dc0411ae5a_12 e = .met ↔ complete check_13dc0411ae5a_12 e :=
  met_iff check_13dc0411ae5a_12 e
example : tests check_13dc0411ae5a_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第十二条（节选）　学校、幼儿园、托儿所和教师应当对属于残疾、孤儿、单亲家庭、再婚家庭以及父母服刑等情形的未成年学生给予特别关心，不得歧视。
同案履行及禁止核对
-/
def check_af323d6bc0c2_12 : Rule :=
  ⟨"学校、幼儿园、托儿所和教师应当", "对属于残疾、孤儿、单亲家庭、再婚家庭以及父母服刑等情形的未成年学生给予特别关心", "不得", "歧视", .mustNot⟩
theorem rule_af323d6bc0c2_12 (e : Evidence) :
    review check_af323d6bc0c2_12 e = .met ↔ complete check_af323d6bc0c2_12 e :=
  met_iff check_af323d6bc0c2_12 e
example : tests check_af323d6bc0c2_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第七条（节选）　省、市、自治县人民政府安排的乡村基础设施建设资金，应当全额拨付，并确保专款专用。
同案两步履行核对
-/
def check_4d8ffbd0de34_7 : Rule :=
  ⟨"省、市、自治县人民政府安排的乡村基础设施建设资金，应当", "全额拨付", "并", "确保专款专用", .must⟩
theorem rule_4d8ffbd0de34_7 (e : Evidence) :
    review check_4d8ffbd0de34_7 e = .met ↔ complete check_4d8ffbd0de34_7 e :=
  met_iff check_4d8ffbd0de34_7 e
example : tests check_4d8ffbd0de34_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第三十八条（节选）　签订的承包或者联合的合同、协议，必须有安全生产内容，并明确规定各自的责任。
同案两步履行核对
-/
def check_8b7aaf407bf8_38 : Rule :=
  ⟨"签订的承包或者联合的合同、协议，必须", "有安全生产内容", "并", "明确规定各自的责任", .must⟩
theorem rule_8b7aaf407bf8_38 (e : Evidence) :
    review check_8b7aaf407bf8_38 e = .met ↔ complete check_8b7aaf407bf8_38 e :=
  met_iff check_8b7aaf407bf8_38 e
example : tests check_8b7aaf407bf8_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第十六条（节选）　企业进行技术改造和从国外引进先进技术，必须经过专家论证，并作好引进后的消化吸收和创新工作。
同案两步履行核对
-/
def check_6624395082bc_16 : Rule :=
  ⟨"企业进行技术改造和从国外引进先进技术，必须", "经过专家论证", "并", "作好引进后的消化吸收和创新工作", .must⟩
theorem rule_6624395082bc_16 (e : Evidence) :
    review check_6624395082bc_16 e = .met ↔ complete check_6624395082bc_16 e :=
  met_iff check_6624395082bc_16 e
example : tests check_6624395082bc_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二十四条（节选）　高新技术产业开发区内的企业，必须实行新的体制和机制，建立现代企业制度。
并列行动分别核对
-/
def check_6624395082bc_24 : Rule :=
  ⟨"高新技术产业开发区内的企业，必须", "实行新的体制和机制", "", "建立现代企业制度", .must⟩
theorem rule_6624395082bc_24 (e : Evidence) :
    review check_6624395082bc_24 e = .met ↔ complete check_6624395082bc_24 e :=
  met_iff check_6624395082bc_24 e
example : tests check_6624395082bc_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第十三条（节选）　红十字会应当按照募捐方案、捐赠人意愿或者捐赠协议处分其接受的捐赠款物，并将款物使用结果告知捐赠者、资助者或者向社会公布。
同案两步履行核对
-/
def check_1a986b50da23_13 : Rule :=
  ⟨"红十字会应当", "按照募捐方案、捐赠人意愿或者捐赠协议处分其接受的捐赠款物", "并", "将款物使用结果告知捐赠者、资助者或者向社会公布", .must⟩
theorem rule_1a986b50da23_13 (e : Evidence) :
    review check_1a986b50da23_13 e = .met ↔ complete check_1a986b50da23_13 e :=
  met_iff check_1a986b50da23_13 e
example : tests check_1a986b50da23_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第三十一条（节选）　对违法经营的中介组织及其从业人员，应当建议并协助政府有关部门予以查处，并将惩戒、处罚情况及时在行业内通报。
同案两步履行核对
-/
def check_08781e342b86_31 : Rule :=
  ⟨"对违法经营的中介组织及其从业人员，应当", "建议并协助政府有关部门予以查处", "并", "将惩戒、处罚情况及时在行业内通报", .must⟩
theorem rule_08781e342b86_31 (e : Evidence) :
    review check_08781e342b86_31 e = .met ↔ complete check_08781e342b86_31 e :=
  met_iff check_08781e342b86_31 e
example : tests check_08781e342b86_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第三十二条（节选）　影响供热设施正常运转的施工作业，必须经市政公用设施管理单位同意，并采取相应的保护措施。
同案两步履行核对
-/
def check_af4bfef039e4_32 : Rule :=
  ⟨"影响供热设施正常运转的施工作业，必须", "经市政公用设施管理单位同意", "并", "采取相应的保护措施", .must⟩
theorem rule_af4bfef039e4_32 (e : Evidence) :
    review check_af4bfef039e4_32 e = .met ↔ complete check_af4bfef039e4_32 e :=
  met_iff check_af4bfef039e4_32 e
example : tests check_af4bfef039e4_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第三十一条（节选）　旅行社应旅游者的要求安排包价旅游合同约定之外的其他有偿服务或者购物活动，应当在不影响其他旅游者行程安排的前提下与其他旅游者协商一致，并对有偿服务或者购物的时间、地点、次数和服务价格等作出书面约定。
同案两步履行核对
-/
def check_590508e1bd80_31 : Rule :=
  ⟨"旅行社应旅游者的要求安排包价旅游合同约定之外的其他有偿服务或者购物活动，应当", "在不影响其他旅游者行程安排的前提下与其他旅游者协商一致", "并", "对有偿服务或者购物的时间、地点、次数和服务价格等作出书面约定", .must⟩
theorem rule_590508e1bd80_31 (e : Evidence) :
    review check_590508e1bd80_31 e = .met ↔ complete check_590508e1bd80_31 e :=
  met_iff check_590508e1bd80_31 e
example : tests check_590508e1bd80_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第十九条（节选）　任何组织和个人向民办学校收取费用必须具有法律、法规依据，并严格依照法定程序进行。
同案两步履行核对
-/
def check_91b213a26f54_19 : Rule :=
  ⟨"任何组织和个人向民办学校收取费用必须", "具有法律、法规依据", "并", "严格依照法定程序进行", .must⟩
theorem rule_91b213a26f54_19 (e : Evidence) :
    review check_91b213a26f54_19 e = .met ↔ complete check_91b213a26f54_19 e :=
  met_iff check_91b213a26f54_19 e
example : tests check_91b213a26f54_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五条（节选）　行业协会、商会等行业组织应当建立健全行业经营自律规范、自律公约和职业道德准则，规范会员行为。
并列行动分别核对
-/
def check_7a9adcfda7c8_5 : Rule :=
  ⟨"行业协会、商会等行业组织应当", "建立健全行业经营自律规范、自律公约和职业道德准则", "", "规范会员行为", .must⟩
theorem rule_7a9adcfda7c8_5 (e : Evidence) :
    review check_7a9adcfda7c8_5 e = .met ↔ complete check_7a9adcfda7c8_5 e :=
  met_iff check_7a9adcfda7c8_5 e
example : tests check_7a9adcfda7c8_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第十一条（节选）　经营者对可能危及人身、财产安全的商品、服务、场所和设施，应当向消费者作出真实的说明和明确的警示，并对正确使用商品、场所、设施或者接受服务的方法以及防止危害发生的方法作出说明。
同案两步履行核对
-/
def check_7a9adcfda7c8_11 : Rule :=
  ⟨"经营者对可能危及人身、财产安全的商品、服务、场所和设施，应当", "向消费者作出真实的说明和明确的警示", "并", "对正确使用商品、场所、设施或者接受服务的方法以及防止危害发生的方法作出说明", .must⟩
theorem rule_7a9adcfda7c8_11 (e : Evidence) :
    review check_7a9adcfda7c8_11 e = .met ↔ complete check_7a9adcfda7c8_11 e :=
  met_iff check_7a9adcfda7c8_11 e
example : tests check_7a9adcfda7c8_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第四十九条（节选）　消费者要求解决消费争议，应当有明确的经营者、具体诉求、事实和理由，并能够提供消费者个人的真实信息和必要的证据。
同案两步履行核对
-/
def check_7a9adcfda7c8_49 : Rule :=
  ⟨"消费者要求解决消费争议，应当", "有明确的经营者、具体诉求、事实和理由", "并", "能够提供消费者个人的真实信息和必要的证据", .must⟩
theorem rule_7a9adcfda7c8_49 (e : Evidence) :
    review check_7a9adcfda7c8_49 e = .met ↔ complete check_7a9adcfda7c8_49 e :=
  met_iff check_7a9adcfda7c8_49 e
example : tests check_7a9adcfda7c8_49 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十八条（节选）　前往执行火灾扑救或者应急救援任务的消防车、消防艇，在确保安全的前提下，不受行驶速度、行驶路线、行驶方向和道路交通信号限制，其他车辆、船舶及行人应当让行，不得穿插超越；
同案履行及禁止核对
-/
def check_7de84bb45287_48 : Rule :=
  ⟨"前往执行火灾扑救或者应急救援任务的消防车、消防艇，在确保安全的前提下，不受行驶速度、行驶路线、行驶方向和道路交通信号限制，其他车辆、船舶及行人应当", "让行", "不得", "穿插超越", .mustNot⟩
theorem rule_7de84bb45287_48 (e : Evidence) :
    review check_7de84bb45287_48 e = .met ↔ complete check_7de84bb45287_48 e :=
  met_iff check_7de84bb45287_48 e
example : tests check_7de84bb45287_48 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第十五条（节选）　电信用户要求查询电信费用时，在计费原始数据保存期限内，电信业务经营者应当提供查询方便，做好解释工作。
并列行动分别核对
-/
def check_d7c453eee350_15 : Rule :=
  ⟨"电信用户要求查询电信费用时，在计费原始数据保存期限内，电信业务经营者应当", "提供查询方便", "", "做好解释工作", .must⟩
theorem rule_d7c453eee350_15 (e : Evidence) :
    review check_d7c453eee350_15 e = .met ↔ complete check_d7c453eee350_15 e :=
  met_iff check_d7c453eee350_15 e
example : tests check_d7c453eee350_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十二条（节选）　从事科技创新活动的高等院校、科研机构、企业、社会组织等单位应当履行科研诚信主体责任，加强本单位科研诚信建设。
并列行动分别核对
-/
def check_7cb127f765c1_42 : Rule :=
  ⟨"从事科技创新活动的高等院校、科研机构、企业、社会组织等单位应当", "履行科研诚信主体责任", "", "加强本单位科研诚信建设", .must⟩
theorem rule_7cb127f765c1_42 (e : Evidence) :
    review check_7cb127f765c1_42 e = .met ↔ complete check_7cb127f765c1_42 e :=
  met_iff check_7cb127f765c1_42 e
example : tests check_7cb127f765c1_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第十五条（节选）　紧急疏散避难场所应当设置明显标志和导引图，并向社会公布。
同案两步履行核对
-/
def check_d8ce8b1f2201_15 : Rule :=
  ⟨"紧急疏散避难场所应当", "设置明显标志和导引图", "并", "向社会公布", .must⟩
theorem rule_d8ce8b1f2201_15 (e : Evidence) :
    review check_d8ce8b1f2201_15 e = .met ↔ complete check_d8ce8b1f2201_15 e :=
  met_iff check_d8ce8b1f2201_15 e
example : tests check_d8ce8b1f2201_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二十九条（节选）　有关单位和人员报告突发事件信息，应当及时、客观、真实，不得迟报、谎报、瞒报、漏报。
同案履行及禁止核对
-/
def check_d8ce8b1f2201_29 : Rule :=
  ⟨"有关单位和人员报告突发事件信息，应当", "及时、客观、真实", "不得", "迟报、谎报、瞒报、漏报", .mustNot⟩
theorem rule_d8ce8b1f2201_29 (e : Evidence) :
    review check_d8ce8b1f2201_29 e = .met ↔ complete check_d8ce8b1f2201_29 e :=
  met_iff check_d8ce8b1f2201_29 e
example : tests check_d8ce8b1f2201_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第三十八条（节选）　行政执法机关对人民法院受理的行政诉讼案件应当依法出庭应诉，并履行人民法院依法作出的生效判决或者裁定。
同案两步履行核对
-/
def check_3c0159d4cd24_38 : Rule :=
  ⟨"行政执法机关对人民法院受理的行政诉讼案件应当", "依法出庭应诉", "并", "履行人民法院依法作出的生效判决或者裁定", .must⟩
theorem rule_3c0159d4cd24_38 (e : Evidence) :
    review check_3c0159d4cd24_38 e = .met ↔ complete check_3c0159d4cd24_38 e :=
  met_iff check_3c0159d4cd24_38 e
example : tests check_3c0159d4cd24_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第九条（节选）　广播、电视、报刊、互联网等媒体应当开展食品安全法律、法规以及食品安全标准和知识的公益宣传，并对食品安全违法行为进行舆论监督。
同案两步履行核对
-/
def check_7eb974fe22eb_9 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体应当", "开展食品安全法律、法规以及食品安全标准和知识的公益宣传", "并", "对食品安全违法行为进行舆论监督", .must⟩
theorem rule_7eb974fe22eb_9 (e : Evidence) :
    review check_7eb974fe22eb_9 e = .met ↔ complete check_7eb974fe22eb_9 e :=
  met_iff check_7eb974fe22eb_9 e
example : tests check_7eb974fe22eb_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
