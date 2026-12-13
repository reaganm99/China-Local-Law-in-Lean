import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第五十七条（节选）　县级以上人民政府及其有关部门根据增加总量、优化存量、提高效能的原则，以高质量绿色发展为导向，完善农业补贴执行机制。
明示公共机构与工作事项核对
-/
def check_5f8b6588fa94_57 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "根据增加总量、优化存量、提高效能的原则，以高质量绿色发展为导向，完善农业补贴执行机制", .responsible⟩
theorem rule_5f8b6588fa94_57 (e : Evidence) :
    review check_5f8b6588fa94_57 e = finding check_5f8b6588fa94_57.role true ↔ e.sameCase = true ∧
    e.identity check_5f8b6588fa94_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8b6588fa94_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8b6588fa94_57.office check_5f8b6588fa94_57.remit = .yes :=
  seen_iff check_5f8b6588fa94_57 e
example : tests check_5f8b6588fa94_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第三条（节选）　价格监督检查的范围包括政府定价、政府指导价、行政事业性收费及政府监审的居民基本生活必需品和服务价格。
明示公共机构与工作事项核对
-/
def check_36cc2c82e290_3 : Rule :=
  ⟨"价格监督检查的范围包括政府定价、政府", "指导价、行政事业性收费及政府监审的居民基本生活必需品和服务价格", .responsible⟩
theorem rule_36cc2c82e290_3 (e : Evidence) :
    review check_36cc2c82e290_3 e = finding check_36cc2c82e290_3.role true ↔ e.sameCase = true ∧
    e.identity check_36cc2c82e290_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cc2c82e290_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cc2c82e290_3.office check_36cc2c82e290_3.remit = .yes :=
  seen_iff check_36cc2c82e290_3 e
example : tests check_36cc2c82e290_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第九条（节选）　价格监督以政府监督为主，并发挥社会监督、内部监督和新闻舆论监督的作用。
明示公共机构与工作事项核对
-/
def check_36cc2c82e290_9 : Rule :=
  ⟨"价格监督以政府", "监督为主，并发挥社会监督、内部监督和新闻舆论监督的作用", .responsible⟩
theorem rule_36cc2c82e290_9 (e : Evidence) :
    review check_36cc2c82e290_9 e = finding check_36cc2c82e290_9.role true ↔ e.sameCase = true ∧
    e.identity check_36cc2c82e290_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cc2c82e290_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cc2c82e290_9.office check_36cc2c82e290_9.remit = .yes :=
  seen_iff check_36cc2c82e290_9 e
example : tests check_36cc2c82e290_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第三十四条（节选）　县级以上人民政府对代表本行政区域参加上级组织举办的综合性运动会取得优异成绩的运动员及其教练员给予表彰和奖励。
明示公共机构与工作事项核对
-/
def check_4568346432a9_34 : Rule :=
  ⟨"县级以上人民政府", "对代表本行政区域参加上级组织举办的综合性运动会取得优异成绩的运动员及其教练员给予表彰和奖励", .responsible⟩
theorem rule_4568346432a9_34 (e : Evidence) :
    review check_4568346432a9_34 e = finding check_4568346432a9_34.role true ↔ e.sameCase = true ∧
    e.identity check_4568346432a9_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4568346432a9_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4568346432a9_34.office check_4568346432a9_34.remit = .yes :=
  seen_iff check_4568346432a9_34 e
example : tests check_4568346432a9_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第二十九条（节选）　县级以上人民代表大会及其常务委员会对本级发展规划实施情况依法进行监督。
明示公共机构与工作事项核对
-/
def check_d8803f276de1_29 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "对本级发展规划实施情况依法进行监督", .responsible⟩
theorem rule_d8803f276de1_29 (e : Evidence) :
    review check_d8803f276de1_29 e = finding check_d8803f276de1_29.role true ↔ e.sameCase = true ∧
    e.identity check_d8803f276de1_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d8803f276de1_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d8803f276de1_29.office check_d8803f276de1_29.remit = .yes :=
  seen_iff check_d8803f276de1_29 e
example : tests check_d8803f276de1_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第十三条（节选）　省人民政府生态环境主管部门根据国家环境监测规范，会同农业农村、自然资源、粮食和物资储备、住房城乡建设、工业和信息化、水行政、卫生健康、林业等主管部门制定并实施土壤环境监测制度，建立监测网络，完善统一的监测体系。
明示公共机构与工作事项核对
-/
def check_e299141fd178_13 : Rule :=
  ⟨"省人民政府生态环境主管部门", "根据国家环境监测规范，会同农业农村、自然资源、粮食和物资储备、住房城乡建设、工业和信息化、水行政、卫生健康、林业等主管部门制定并实施土壤环境监测制度，建立监测网络，完善统一的监测体系", .responsible⟩
theorem rule_e299141fd178_13 (e : Evidence) :
    review check_e299141fd178_13 e = finding check_e299141fd178_13.role true ↔ e.sameCase = true ∧
    e.identity check_e299141fd178_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e299141fd178_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e299141fd178_13.office check_e299141fd178_13.remit = .yes :=
  seen_iff check_e299141fd178_13 e
example : tests check_e299141fd178_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第二十一条（节选）　县级以上人民政府农业行政主管部门应会同同级环境保护行政主管部门对基本农田环境污染情况进行监测与评价，并定期向同级人民政府和上级业务主管部门提出环境质量与发展趋势的报告。
明示公共机构与工作事项核对
-/
def check_f35c2731f1ab_21 : Rule :=
  ⟨"县级以上人民政府农业行政主管部门应会同同级环境保护行政主管部门", "对基本农田环境污染情况进行监测与评价，并定期向同级人民政府和上级业务主管部门提出环境质量与发展趋势的报告", .responsible⟩
theorem rule_f35c2731f1ab_21 (e : Evidence) :
    review check_f35c2731f1ab_21 e = finding check_f35c2731f1ab_21.role true ↔ e.sameCase = true ∧
    e.identity check_f35c2731f1ab_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f35c2731f1ab_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f35c2731f1ab_21.office check_f35c2731f1ab_21.remit = .yes :=
  seen_iff check_f35c2731f1ab_21 e
example : tests check_f35c2731f1ab_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第八条（节选）　县级以上人民政府和有关部门按照国家和本省有关规定，对在医疗卫生与健康促进事业中作出突出贡献的单位和个人，给予表彰奖励。
明示公共机构与工作事项核对
-/
def check_d03b0556b916_8 : Rule :=
  ⟨"县级以上人民政府和有关部门", "按照国家和本省有关规定，对在医疗卫生与健康促进事业中作出突出贡献的单位和个人，给予表彰奖励", .responsible⟩
theorem rule_d03b0556b916_8 (e : Evidence) :
    review check_d03b0556b916_8 e = finding check_d03b0556b916_8.role true ↔ e.sameCase = true ∧
    e.identity check_d03b0556b916_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d03b0556b916_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d03b0556b916_8.office check_d03b0556b916_8.remit = .yes :=
  seen_iff check_d03b0556b916_8 e
example : tests check_d03b0556b916_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第六十八条（节选）　县级以上人民政府医疗保障、市场监督管理部门依据国家有关规定分别对基本医疗保险基金支付和医疗服务价格进行监管。
明示公共机构与工作事项核对
-/
def check_d03b0556b916_68 : Rule :=
  ⟨"县级以上人民政府医疗保障、市场监督管理部门", "依据国家有关规定分别对基本医疗保险基金支付和医疗服务价格进行监管", .responsible⟩
theorem rule_d03b0556b916_68 (e : Evidence) :
    review check_d03b0556b916_68 e = finding check_d03b0556b916_68.role true ↔ e.sameCase = true ∧
    e.identity check_d03b0556b916_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d03b0556b916_68.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d03b0556b916_68.office check_d03b0556b916_68.remit = .yes :=
  seen_iff check_d03b0556b916_68 e
example : tests check_d03b0556b916_68 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第三十一条（节选）　乡镇企业行政管理部门和人事、劳动主管部门依据或者参照国家有关规定，组织乡镇企业技术人员参加专业技术职称评定和职工技能鉴定，合格者应发给资格证书。
明示公共机构与工作事项核对
-/
def check_40d2b33f9872_31 : Rule :=
  ⟨"乡镇企业行政管理部门和人事、劳动主管部门", "依据或者参照国家有关规定，组织乡镇企业技术人员参加专业技术职称评定和职工技能鉴定，合格者应发给资格证书", .responsible⟩
theorem rule_40d2b33f9872_31 (e : Evidence) :
    review check_40d2b33f9872_31 e = finding check_40d2b33f9872_31.role true ↔ e.sameCase = true ∧
    e.identity check_40d2b33f9872_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_40d2b33f9872_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_40d2b33f9872_31.office check_40d2b33f9872_31.remit = .yes :=
  seen_iff check_40d2b33f9872_31 e
example : tests check_40d2b33f9872_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第五十三条（节选）　县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_e172c3ca7463_53 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_e172c3ca7463_53 (e : Evidence) :
    review check_e172c3ca7463_53 e = finding check_e172c3ca7463_53.role true ↔ e.sameCase = true ∧
    e.identity check_e172c3ca7463_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e172c3ca7463_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e172c3ca7463_53.office check_e172c3ca7463_53.remit = .yes :=
  seen_iff check_e172c3ca7463_53 e
example : tests check_e172c3ca7463_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第五十七条（节选）　省文物鉴定委员会依法接受司法机关的委托，对涉案文物进行鉴定。
明示公共机构与工作事项核对
-/
def check_25ba3f7da0ea_57 : Rule :=
  ⟨"省文物鉴定委员会", "依法接受司法机关的委托，对涉案文物进行鉴定", .responsible⟩
theorem rule_25ba3f7da0ea_57 (e : Evidence) :
    review check_25ba3f7da0ea_57 e = finding check_25ba3f7da0ea_57.role true ↔ e.sameCase = true ∧
    e.identity check_25ba3f7da0ea_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25ba3f7da0ea_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25ba3f7da0ea_57.office check_25ba3f7da0ea_57.remit = .yes :=
  seen_iff check_25ba3f7da0ea_57 e
example : tests check_25ba3f7da0ea_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第四十条（节选）　县级以上人民政府水行政主管部门对未落实水土保持方案的生产建设单位、个人，记入单位和个人信用信息系统。
明示公共机构与工作事项核对
-/
def check_2b68b592b27e_40 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "对未落实水土保持方案的生产建设单位、个人，记入单位和个人信用信息系统", .responsible⟩
theorem rule_2b68b592b27e_40 (e : Evidence) :
    review check_2b68b592b27e_40 e = finding check_2b68b592b27e_40.role true ↔ e.sameCase = true ∧
    e.identity check_2b68b592b27e_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b68b592b27e_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b68b592b27e_40.office check_2b68b592b27e_40.remit = .yes :=
  seen_iff check_2b68b592b27e_40 e
example : tests check_2b68b592b27e_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第八十一条（节选）　县级以上人民政府价格主管部门会同文化和旅游主管部门，坚持促进旅游业综合发展的原则，根据景区规模、景区等级、服务项目等条件，科学合理核定景区门票价格，严格控制价格上涨。
明示公共机构与工作事项核对
-/
def check_3a12a0ee0679_81 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "会同文化和旅游主管部门，坚持促进旅游业综合发展的原则，根据景区规模、景区等级、服务项目等条件，科学合理核定景区门票价格，严格控制价格上涨", .responsible⟩
theorem rule_3a12a0ee0679_81 (e : Evidence) :
    review check_3a12a0ee0679_81 e = finding check_3a12a0ee0679_81.role true ↔ e.sameCase = true ∧
    e.identity check_3a12a0ee0679_81.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a12a0ee0679_81.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a12a0ee0679_81.office check_3a12a0ee0679_81.remit = .yes :=
  seen_iff check_3a12a0ee0679_81 e
example : tests check_3a12a0ee0679_81 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第九十八条（节选）　业主大会及业主委员会指导细则、前期物业招投标制度、管理规约、物业服务合同示范文本、物业服务规范等由省人民政府物业管理行政主管部门自本条例施行之日起一年内制定并公布。
明示公共机构与工作事项核对
-/
def check_f97e84ca3def_98 : Rule :=
  ⟨"业主大会及业主委员会", "指导细则、前期物业招投标制度、管理规约、物业服务合同示范文本、物业服务规范等由省人民政府物业管理行政主管部门自本条例施行之日起一年内制定并公布", .responsible⟩
theorem rule_f97e84ca3def_98 (e : Evidence) :
    review check_f97e84ca3def_98 e = finding check_f97e84ca3def_98.role true ↔ e.sameCase = true ∧
    e.identity check_f97e84ca3def_98.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f97e84ca3def_98.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f97e84ca3def_98.office check_f97e84ca3def_98.remit = .yes :=
  seen_iff check_f97e84ca3def_98 e
example : tests check_f97e84ca3def_98 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二十七条（节选）　各级人民代表大会常务委员会对社会治安综合治理工作依法进行监督检查，促进社会治安综合治理工作的开展和落实。
明示公共机构与工作事项核对
-/
def check_e3c15382db1c_27 : Rule :=
  ⟨"各级人民代表大会常务委员会", "对社会治安综合治理工作依法进行监督检查，促进社会治安综合治理工作的开展和落实", .responsible⟩
theorem rule_e3c15382db1c_27 (e : Evidence) :
    review check_e3c15382db1c_27 e = finding check_e3c15382db1c_27.role true ↔ e.sameCase = true ∧
    e.identity check_e3c15382db1c_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e3c15382db1c_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e3c15382db1c_27.office check_e3c15382db1c_27.remit = .yes :=
  seen_iff check_e3c15382db1c_27 e
example : tests check_e3c15382db1c_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第四十九条（节选）　县级以上人民政府根据需要合理设置专门学校，建立不同类型学生之间的流转机制，依法开展专门教育和专门矫治教育。
明示公共机构与工作事项核对
-/
def check_414b8e932f98_49 : Rule :=
  ⟨"县级以上人民政府", "根据需要合理设置专门学校，建立不同类型学生之间的流转机制，依法开展专门教育和专门矫治教育", .responsible⟩
theorem rule_414b8e932f98_49 (e : Evidence) :
    review check_414b8e932f98_49 e = finding check_414b8e932f98_49.role true ↔ e.sameCase = true ∧
    e.identity check_414b8e932f98_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_414b8e932f98_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_414b8e932f98_49.office check_414b8e932f98_49.remit = .yes :=
  seen_iff check_414b8e932f98_49 e
example : tests check_414b8e932f98_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第十四条（节选）　省人民政府人力资源社会保障部门根据本省实际会同有关部门和行业协会，依据国家职业等级标准或者企业岗位技术规范，制定政府补贴职业培训服务的工作规范和指南，提高职业培训工作规范化水平。
明示公共机构与工作事项核对
-/
def check_04015588d653_14 : Rule :=
  ⟨"省人民政府人力资源社会保障部门", "根据本省实际会同有关部门和行业协会，依据国家职业等级标准或者企业岗位技术规范，制定政府补贴职业培训服务的工作规范和指南，提高职业培训工作规范化水平", .responsible⟩
theorem rule_04015588d653_14 (e : Evidence) :
    review check_04015588d653_14 e = finding check_04015588d653_14.role true ↔ e.sameCase = true ∧
    e.identity check_04015588d653_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_04015588d653_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_04015588d653_14.office check_04015588d653_14.remit = .yes :=
  seen_iff check_04015588d653_14 e
example : tests check_04015588d653_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第四条（节选）　县级以上人民政府所属工作部门指导、监督本系统的行政执法工作。
明示公共机构与工作事项核对
-/
def check_65b80b004d44_4 : Rule :=
  ⟨"县级以上人民政府所属工作部门", "指导、监督本系统的行政执法工作", .responsible⟩
theorem rule_65b80b004d44_4 (e : Evidence) :
    review check_65b80b004d44_4 e = finding check_65b80b004d44_4.role true ↔ e.sameCase = true ∧
    e.identity check_65b80b004d44_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65b80b004d44_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65b80b004d44_4.office check_65b80b004d44_4.remit = .yes :=
  seen_iff check_65b80b004d44_4 e
example : tests check_65b80b004d44_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第十条（节选）　县（市、区）人民政府依据有关规划组织制定本行政区域高标准粮田年度建设实施方案，有序推进规划实施。
明示公共机构与工作事项核对
-/
def check_5a858afb2679_10 : Rule :=
  ⟨"县（市、区）人民政府", "依据有关规划组织制定本行政区域高标准粮田年度建设实施方案，有序推进规划实施", .responsible⟩
theorem rule_5a858afb2679_10 (e : Evidence) :
    review check_5a858afb2679_10 e = finding check_5a858afb2679_10.role true ↔ e.sameCase = true ∧
    e.identity check_5a858afb2679_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a858afb2679_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a858afb2679_10.office check_5a858afb2679_10.remit = .yes :=
  seen_iff check_5a858afb2679_10 e
example : tests check_5a858afb2679_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
