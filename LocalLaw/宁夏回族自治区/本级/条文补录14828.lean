import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第四条（节选）　公示地方性法规草案工作，应当充分发扬民主，尊重人民的意志，保障人民通过公示等途径参与地方立法。
主语或事项与履行记录
-/
def check_400a51e4ba9e_4 : Rule :=
  ⟨"公示地方性法规草案工作，", .subject, "应当充分发扬民主，尊重人民的意志，保障人民通过公示等途径参与地方立法"⟩
theorem rule_400a51e4ba9e_4 (e : Evidence) :
    review check_400a51e4ba9e_4 e = .supports ↔ e.scope check_400a51e4ba9e_4.lead = .yes ∧
      e.subject check_400a51e4ba9e_4.lead = .yes ∧ frameMatches check_400a51e4ba9e_4 e = .yes ∧ e.excepted = .no ∧
      found check_400a51e4ba9e_4 e true = true ∧ found check_400a51e4ba9e_4 e false = false :=
  support_iff check_400a51e4ba9e_4 e
example : tests check_400a51e4ba9e_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第八条（节选）　用人单位与劳动者建立或者形成劳动关系，必须订立劳动合同。
主语或事项与履行记录
-/
def check_99e644f36e45_8 : Rule :=
  ⟨"用人单位与劳动者建立或者形成劳动关系，", .subject, "必须订立劳动合同"⟩
theorem rule_99e644f36e45_8 (e : Evidence) :
    review check_99e644f36e45_8 e = .supports ↔ e.scope check_99e644f36e45_8.lead = .yes ∧
      e.subject check_99e644f36e45_8.lead = .yes ∧ frameMatches check_99e644f36e45_8 e = .yes ∧ e.excepted = .no ∧
      found check_99e644f36e45_8 e true = true ∧ found check_99e644f36e45_8 e false = false :=
  support_iff check_99e644f36e45_8 e
example : tests check_99e644f36e45_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第四条（节选）　厂务公开应当遵循法律法规的规定，坚持实事求是，注重实效，有利于改革发展稳定的原则。
主语或事项与履行记录
-/
def check_09f06efc14a4_4 : Rule :=
  ⟨"厂务公开", .subject, "应当遵循法律法规的规定，坚持实事求是，注重实效，有利于改革发展稳定的原则"⟩
theorem rule_09f06efc14a4_4 (e : Evidence) :
    review check_09f06efc14a4_4 e = .supports ↔ e.scope check_09f06efc14a4_4.lead = .yes ∧
      e.subject check_09f06efc14a4_4.lead = .yes ∧ frameMatches check_09f06efc14a4_4 e = .yes ∧ e.excepted = .no ∧
      found check_09f06efc14a4_4 e true = true ∧ found check_09f06efc14a4_4 e false = false :=
  support_iff check_09f06efc14a4_4 e
example : tests check_09f06efc14a4_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第二十四条（节选）　各类农业基地和区域性农业开发建设项目，应当包括农业技术推广方面的建设。
主语或事项与履行记录
-/
def check_70da0b228b39_24 : Rule :=
  ⟨"各类农业基地和区域性农业开发建设项目，", .subject, "应当包括农业技术推广方面的建设"⟩
theorem rule_70da0b228b39_24 (e : Evidence) :
    review check_70da0b228b39_24 e = .supports ↔ e.scope check_70da0b228b39_24.lead = .yes ∧
      e.subject check_70da0b228b39_24.lead = .yes ∧ frameMatches check_70da0b228b39_24 e = .yes ∧ e.excepted = .no ∧
      found check_70da0b228b39_24 e true = true ∧ found check_70da0b228b39_24 e false = false :=
  support_iff check_70da0b228b39_24 e
example : tests check_70da0b228b39_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第二十七条（节选）　县级以上人民政府农业技术推广部门和农业技术推广机构，应当加强对农业技术推广人员的新技术培训，组织专业进修，保证农业技术推广人员有一定的脱产学习时间，以提高技术人员的业务素质。
主语或事项与履行记录
-/
def check_70da0b228b39_27 : Rule :=
  ⟨"县级以上人民政府农业技术推广部门和农业技术推广机构，", .subject, "应当加强对农业技术推广人员的新技术培训，组织专业进修，保证农业技术推广人员有一定的脱产学习时间，以提高技术人员的业务素质"⟩
theorem rule_70da0b228b39_27 (e : Evidence) :
    review check_70da0b228b39_27 e = .supports ↔ e.scope check_70da0b228b39_27.lead = .yes ∧
      e.subject check_70da0b228b39_27.lead = .yes ∧ frameMatches check_70da0b228b39_27 e = .yes ∧ e.excepted = .no ∧
      found check_70da0b228b39_27 e true = true ∧ found check_70da0b228b39_27 e false = false :=
  support_iff check_70da0b228b39_27 e
example : tests check_70da0b228b39_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第十二条（节选）　教师平均工资水平应当按照国家规定，不低于或者高于同类地区国家公务员的平均工资水平，并逐步提高。
主语或事项与履行记录
-/
def check_0b1039559448_12 : Rule :=
  ⟨"教师平均工资水平", .subject, "应当按照国家规定，不低于或者高于同类地区国家公务员的平均工资水平，并逐步提高"⟩
theorem rule_0b1039559448_12 (e : Evidence) :
    review check_0b1039559448_12 e = .supports ↔ e.scope check_0b1039559448_12.lead = .yes ∧
      e.subject check_0b1039559448_12.lead = .yes ∧ frameMatches check_0b1039559448_12 e = .yes ∧ e.excepted = .no ∧
      found check_0b1039559448_12 e true = true ∧ found check_0b1039559448_12 e false = false :=
  support_iff check_0b1039559448_12 e
example : tests check_0b1039559448_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第二十一条（节选）　本自治区内的公共图书馆、博物馆、科技馆、体育场（馆）等社会公共文化体育设施，应当对教师实行减免收费或者其他优待。
主语或事项与履行记录
-/
def check_0b1039559448_21 : Rule :=
  ⟨"本自治区内的公共图书馆、博物馆、科技馆、体育场（馆）等社会公共文化体育设施，", .subject, "应当对教师实行减免收费或者其他优待"⟩
theorem rule_0b1039559448_21 (e : Evidence) :
    review check_0b1039559448_21 e = .supports ↔ e.scope check_0b1039559448_21.lead = .yes ∧
      e.subject check_0b1039559448_21.lead = .yes ∧ frameMatches check_0b1039559448_21 e = .yes ∧ e.excepted = .no ∧
      found check_0b1039559448_21 e true = true ∧ found check_0b1039559448_21 e false = false :=
  support_iff check_0b1039559448_21 e
example : tests check_0b1039559448_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第三条（节选）　标准化工作应当遵循统一管理，分工负责的原则，建立和完善标准化体系，保障标准的实施。
主语或事项与履行记录
-/
def check_f50ca03f939c_3 : Rule :=
  ⟨"标准化工作", .subject, "应当遵循统一管理，分工负责的原则，建立和完善标准化体系，保障标准的实施"⟩
theorem rule_f50ca03f939c_3 (e : Evidence) :
    review check_f50ca03f939c_3 e = .supports ↔ e.scope check_f50ca03f939c_3.lead = .yes ∧
      e.subject check_f50ca03f939c_3.lead = .yes ∧ frameMatches check_f50ca03f939c_3 e = .yes ∧ e.excepted = .no ∧
      found check_f50ca03f939c_3 e true = true ∧ found check_f50ca03f939c_3 e false = false :=
  support_iff check_f50ca03f939c_3 e
example : tests check_f50ca03f939c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第十九条（节选）　企业研制新产品、改进产品、进行技术改造或技术设备引进，应当自行审查或报请有关行政主管部门或标准化行政主管部门进行标准化审查。
主语或事项与履行记录
-/
def check_f50ca03f939c_19 : Rule :=
  ⟨"企业研制新产品、改进产品、进行技术改造或技术设备引进，", .subject, "应当自行审查或报请有关行政主管部门或标准化行政主管部门进行标准化审查"⟩
theorem rule_f50ca03f939c_19 (e : Evidence) :
    review check_f50ca03f939c_19 e = .supports ↔ e.scope check_f50ca03f939c_19.lead = .yes ∧
      e.subject check_f50ca03f939c_19.lead = .yes ∧ frameMatches check_f50ca03f939c_19 e = .yes ∧ e.excepted = .no ∧
      found check_f50ca03f939c_19 e true = true ∧ found check_f50ca03f939c_19 e false = false :=
  support_iff check_f50ca03f939c_19 e
example : tests check_f50ca03f939c_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十三条（节选）　新区开发、旧区改造等综合开发建设规划方案，应当包括环境卫生设施的内容。
主语或事项与履行记录
-/
def check_788d88d6087e_13 : Rule :=
  ⟨"新区开发、旧区改造等综合开发建设规划方案，", .subject, "应当包括环境卫生设施的内容"⟩
theorem rule_788d88d6087e_13 (e : Evidence) :
    review check_788d88d6087e_13 e = .supports ↔ e.scope check_788d88d6087e_13.lead = .yes ∧
      e.subject check_788d88d6087e_13.lead = .yes ∧ frameMatches check_788d88d6087e_13 e = .yes ∧ e.excepted = .no ∧
      found check_788d88d6087e_13 e true = true ∧ found check_788d88d6087e_13 e false = false :=
  support_iff check_788d88d6087e_13 e
example : tests check_788d88d6087e_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第二十条（节选）　城市建筑物、构筑物和其他设施，应当符合国家规定的城市容貌标准。
主语或事项与履行记录
-/
def check_788d88d6087e_20 : Rule :=
  ⟨"城市建筑物、构筑物和其他设施，", .subject, "应当符合国家规定的城市容貌标准"⟩
theorem rule_788d88d6087e_20 (e : Evidence) :
    review check_788d88d6087e_20 e = .supports ↔ e.scope check_788d88d6087e_20.lead = .yes ∧
      e.subject check_788d88d6087e_20.lead = .yes ∧ frameMatches check_788d88d6087e_20 e = .yes ∧ e.excepted = .no ∧
      found check_788d88d6087e_20 e true = true ∧ found check_788d88d6087e_20 e false = false :=
  support_iff check_788d88d6087e_20 e
example : tests check_788d88d6087e_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第二十六条（节选）　进入市区行驶的交通运输工具，应当保持外型完好、整洁。
主语或事项与履行记录
-/
def check_788d88d6087e_26 : Rule :=
  ⟨"进入市区行驶的交通运输工具，", .subject, "应当保持外型完好、整洁"⟩
theorem rule_788d88d6087e_26 (e : Evidence) :
    review check_788d88d6087e_26 e = .supports ↔ e.scope check_788d88d6087e_26.lead = .yes ∧
      e.subject check_788d88d6087e_26.lead = .yes ∧ frameMatches check_788d88d6087e_26 e = .yes ∧ e.excepted = .no ∧
      found check_788d88d6087e_26 e true = true ∧ found check_788d88d6087e_26 e false = false :=
  support_iff check_788d88d6087e_26 e
example : tests check_788d88d6087e_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十条（节选）　市容环境卫生行政主管部门及其执法人员的行政执法活动，应当接受监察机关、上级管理机关、社会和公民的监督。
主语或事项与履行记录
-/
def check_788d88d6087e_40 : Rule :=
  ⟨"市容环境卫生行政主管部门及其执法人员的行政执法活动，", .subject, "应当接受监察机关、上级管理机关、社会和公民的监督"⟩
theorem rule_788d88d6087e_40 (e : Evidence) :
    review check_788d88d6087e_40 e = .supports ↔ e.scope check_788d88d6087e_40.lead = .yes ∧
      e.subject check_788d88d6087e_40.lead = .yes ∧ frameMatches check_788d88d6087e_40 e = .yes ∧ e.excepted = .no ∧
      found check_788d88d6087e_40 e true = true ∧ found check_788d88d6087e_40 e false = false :=
  support_iff check_788d88d6087e_40 e
example : tests check_788d88d6087e_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十五条（节选）　建设单位在建设工程施工前应当组织勘察、设计、工程监理和施工等单位对勘察、设计文件进行图纸会审。
主语或事项与履行记录
-/
def check_6ee58cbdb214_25 : Rule :=
  ⟨"建设单位在建设工程施工前", .subject, "应当组织勘察、设计、工程监理和施工等单位对勘察、设计文件进行图纸会审"⟩
theorem rule_6ee58cbdb214_25 (e : Evidence) :
    review check_6ee58cbdb214_25 e = .supports ↔ e.scope check_6ee58cbdb214_25.lead = .yes ∧
      e.subject check_6ee58cbdb214_25.lead = .yes ∧ frameMatches check_6ee58cbdb214_25 e = .yes ∧ e.excepted = .no ∧
      found check_6ee58cbdb214_25 e true = true ∧ found check_6ee58cbdb214_25 e false = false :=
  support_iff check_6ee58cbdb214_25 e
example : tests check_6ee58cbdb214_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第十一条（节选）　提供技术商品的单位和个人，应当对该技术的可靠性、实用性负责。
主语或事项与履行记录
-/
def check_3a00ab540ea8_11 : Rule :=
  ⟨"提供技术商品的单位和个人，", .subject, "应当对该技术的可靠性、实用性负责"⟩
theorem rule_3a00ab540ea8_11 (e : Evidence) :
    review check_3a00ab540ea8_11 e = .supports ↔ e.scope check_3a00ab540ea8_11.lead = .yes ∧
      e.subject check_3a00ab540ea8_11.lead = .yes ∧ frameMatches check_3a00ab540ea8_11 e = .yes ∧ e.excepted = .no ∧
      found check_3a00ab540ea8_11 e true = true ∧ found check_3a00ab540ea8_11 e false = false :=
  support_iff check_3a00ab540ea8_11 e
example : tests check_3a00ab540ea8_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第四条（节选）　教育督导机构开展教育督导工作，应当以教育法律、法规为依据，坚持实事求是、客观公正的原则。
主语或事项与履行记录
-/
def check_333fa1257d65_4 : Rule :=
  ⟨"教育督导机构开展教育督导工作，", .subject, "应当以教育法律、法规为依据，坚持实事求是、客观公正的原则"⟩
theorem rule_333fa1257d65_4 (e : Evidence) :
    review check_333fa1257d65_4 e = .supports ↔ e.scope check_333fa1257d65_4.lead = .yes ∧
      e.subject check_333fa1257d65_4.lead = .yes ∧ frameMatches check_333fa1257d65_4 e = .yes ∧ e.excepted = .no ∧
      found check_333fa1257d65_4 e true = true ∧ found check_333fa1257d65_4 e false = false :=
  support_iff check_333fa1257d65_4 e
example : tests check_333fa1257d65_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第七条（节选）　新建、改建、扩建水工程应当服从流域或者区域规划，遵守基本建设程序，符合工程建设的有关规定。
主语或事项与履行记录
-/
def check_1c7120a31bcb_7 : Rule :=
  ⟨"新建、改建、扩建水工程", .subject, "应当服从流域或者区域规划，遵守基本建设程序，符合工程建设的有关规定"⟩
theorem rule_1c7120a31bcb_7 (e : Evidence) :
    review check_1c7120a31bcb_7 e = .supports ↔ e.scope check_1c7120a31bcb_7.lead = .yes ∧
      e.subject check_1c7120a31bcb_7.lead = .yes ∧ frameMatches check_1c7120a31bcb_7 e = .yes ∧ e.excepted = .no ∧
      found check_1c7120a31bcb_7 e true = true ∧ found check_1c7120a31bcb_7 e false = false :=
  support_iff check_1c7120a31bcb_7 e
example : tests check_1c7120a31bcb_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第八条（节选）　水工程附属设施，应当与主体工程同时设计、同时施工、同时投入使用。
主语或事项与履行记录
-/
def check_1c7120a31bcb_8 : Rule :=
  ⟨"水工程附属设施，", .subject, "应当与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_1c7120a31bcb_8 (e : Evidence) :
    review check_1c7120a31bcb_8 e = .supports ↔ e.scope check_1c7120a31bcb_8.lead = .yes ∧
      e.subject check_1c7120a31bcb_8.lead = .yes ∧ frameMatches check_1c7120a31bcb_8 e = .yes ∧ e.excepted = .no ∧
      found check_1c7120a31bcb_8 e true = true ∧ found check_1c7120a31bcb_8 e false = false :=
  support_iff check_1c7120a31bcb_8 e
example : tests check_1c7120a31bcb_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二十九条（节选）　县级以上人民政府对在法制宣传教育工作中做出显著成绩的组织或者个人，应当给予表彰、奖励。
主语或事项与履行记录
-/
def check_e83f645c482c_29 : Rule :=
  ⟨"县级以上人民政府对在法制宣传教育工作中做出显著成绩的组织或者个人，", .subject, "应当给予表彰、奖励"⟩
theorem rule_e83f645c482c_29 (e : Evidence) :
    review check_e83f645c482c_29 e = .supports ↔ e.scope check_e83f645c482c_29.lead = .yes ∧
      e.subject check_e83f645c482c_29.lead = .yes ∧ frameMatches check_e83f645c482c_29 e = .yes ∧ e.excepted = .no ∧
      found check_e83f645c482c_29 e true = true ∧ found check_e83f645c482c_29 e false = false :=
  support_iff check_e83f645c482c_29 e
example : tests check_e83f645c482c_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第十一条（节选）　自然资源主管部门核发《测绘资质证书》和测绘作业证件，必须公开申请程序、申请资料的形式和内容。
主语或事项与履行记录
-/
def check_2ddb56b6a1aa_11 : Rule :=
  ⟨"自然资源主管部门核发《测绘资质证书》和测绘作业证件，", .subject, "必须公开申请程序、申请资料的形式和内容"⟩
theorem rule_2ddb56b6a1aa_11 (e : Evidence) :
    review check_2ddb56b6a1aa_11 e = .supports ↔ e.scope check_2ddb56b6a1aa_11.lead = .yes ∧
      e.subject check_2ddb56b6a1aa_11.lead = .yes ∧ frameMatches check_2ddb56b6a1aa_11 e = .yes ∧ e.excepted = .no ∧
      found check_2ddb56b6a1aa_11 e true = true ∧ found check_2ddb56b6a1aa_11 e false = false :=
  support_iff check_2ddb56b6a1aa_11 e
example : tests check_2ddb56b6a1aa_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十二条（节选）　自治区各行政区域的统计数据，应当以县级以上人民政府统计部门公布的数据为准。
主语或事项与履行记录
-/
def check_08ed4e88bc27_12 : Rule :=
  ⟨"自治区各行政区域的统计数据，", .subject, "应当以县级以上人民政府统计部门公布的数据为准"⟩
theorem rule_08ed4e88bc27_12 (e : Evidence) :
    review check_08ed4e88bc27_12 e = .supports ↔ e.scope check_08ed4e88bc27_12.lead = .yes ∧
      e.subject check_08ed4e88bc27_12.lead = .yes ∧ frameMatches check_08ed4e88bc27_12 e = .yes ∧ e.excepted = .no ∧
      found check_08ed4e88bc27_12 e true = true ∧ found check_08ed4e88bc27_12 e false = false :=
  support_iff check_08ed4e88bc27_12 e
example : tests check_08ed4e88bc27_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
