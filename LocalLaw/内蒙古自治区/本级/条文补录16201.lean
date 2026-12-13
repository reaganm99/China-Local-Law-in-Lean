import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第十四条（节选）　非营利性中医医疗机构按照国家和自治区有关规定，享受税收、财政补助、用地、用水、用电、用气、用热等政策，并依法接受监督管理。
分句明示机构与承办事项
-/
def check_ee63266b09b3_14 : Rule :=
  ⟨"非营利性中医医疗机构", "按照国家和自治区有关规定，享受税收、财政补助、用地、用水、用电、用气、用热等政策，并依法接受监督管理", .responsible⟩
theorem rule_ee63266b09b3_14 (e : Evidence) :
    review check_ee63266b09b3_14 e = finding check_ee63266b09b3_14.role true ↔ e.sameCase = true ∧
    e.identity check_ee63266b09b3_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee63266b09b3_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee63266b09b3_14.office check_ee63266b09b3_14.remit = .yes :=
  seen_iff check_ee63266b09b3_14 e
example : tests check_ee63266b09b3_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第十四条（节选）　常务委员会受理人民群众对自治区人民政府、监察委员会、高级人民法院、人民检察院及其国家工作人员的申诉和意见。
分句明示机构与承办事项
-/
def check_3f6593e7d9cb_14 : Rule :=
  ⟨"常务委员会", "受理人民群众对自治区人民政府、监察委员会、高级人民法院、人民检察院及其国家工作人员的申诉和意见", .responsible⟩
theorem rule_3f6593e7d9cb_14 (e : Evidence) :
    review check_3f6593e7d9cb_14 e = finding check_3f6593e7d9cb_14.role true ↔ e.sameCase = true ∧
    e.identity check_3f6593e7d9cb_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f6593e7d9cb_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f6593e7d9cb_14.office check_3f6593e7d9cb_14.remit = .yes :=
  seen_iff check_3f6593e7d9cb_14 e
example : tests check_3f6593e7d9cb_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第二十八条（节选）　旗县级以上人民政府财政部门、相关行业工程建设主管部门按照职责依法对政府投资项目建设单位按工程施工合同约定向农民工工资专用账户拨付资金情况进行监督。
分句明示机构与承办事项
-/
def check_fc13c1e6f29c_28 : Rule :=
  ⟨"旗县级以上人民政府财政部门、相关行业工程建设主管部门", "按照职责依法对政府投资项目建设单位按工程施工合同约定向农民工工资专用账户拨付资金情况进行监督", .responsible⟩
theorem rule_fc13c1e6f29c_28 (e : Evidence) :
    review check_fc13c1e6f29c_28 e = finding check_fc13c1e6f29c_28.role true ↔ e.sameCase = true ∧
    e.identity check_fc13c1e6f29c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc13c1e6f29c_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc13c1e6f29c_28.office check_fc13c1e6f29c_28.remit = .yes :=
  seen_iff check_fc13c1e6f29c_28 e
example : tests check_fc13c1e6f29c_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第六条（节选）　工会、共青团、妇联、科协、残联、红十字会、计划生育协会等社会组织协助做好出生缺陷防治相关工作。
分句明示机构与承办事项
-/
def check_196bc935b676_6 : Rule :=
  ⟨"工会、共青团、妇联、科协、残联、红十字会、计划生育协会等社会组织", "协助做好出生缺陷防治相关工作", .responsible⟩
theorem rule_196bc935b676_6 (e : Evidence) :
    review check_196bc935b676_6 e = finding check_196bc935b676_6.role true ↔ e.sameCase = true ∧
    e.identity check_196bc935b676_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_196bc935b676_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_196bc935b676_6.office check_196bc935b676_6.remit = .yes :=
  seen_iff check_196bc935b676_6 e
example : tests check_196bc935b676_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第四十四条（节选）　司法鉴定机构依法减收或者免收法律援助案件受援人的司法鉴定费用。
分句明示机构与承办事项
-/
def check_0db48b5bed72_44 : Rule :=
  ⟨"司法鉴定机构", "依法减收或者免收法律援助案件受援人的司法鉴定费用", .responsible⟩
theorem rule_0db48b5bed72_44 (e : Evidence) :
    review check_0db48b5bed72_44 e = finding check_0db48b5bed72_44.role true ↔ e.sameCase = true ∧
    e.identity check_0db48b5bed72_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0db48b5bed72_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0db48b5bed72_44.office check_0db48b5bed72_44.remit = .yes :=
  seen_iff check_0db48b5bed72_44 e
example : tests check_0db48b5bed72_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第十三条（节选）　旗县级以上人民政府水行政、住房和城乡建设等主管部门按照职责分工在生活饮用水氟、砷超标地区组织实施水源置换、水质净化处理、城镇供水管网延伸等改换水源工程，并会同同级卫生健康主管部门检测氟、砷含量等指标，保证生活饮用水符合国家规定的标准。
分句明示机构与承办事项
-/
def check_d67b3554f5c8_13 : Rule :=
  ⟨"旗县级以上人民政府水行政、住房和城乡建设等主管部门", "按照职责分工在生活饮用水氟、砷超标地区组织实施水源置换、水质净化处理、城镇供水管网延伸等改换水源工程，并会同同级卫生健康主管部门检测氟、砷含量等指标，保证生活饮用水符合国家规定的标准", .responsible⟩
theorem rule_d67b3554f5c8_13 (e : Evidence) :
    review check_d67b3554f5c8_13 e = finding check_d67b3554f5c8_13.role true ↔ e.sameCase = true ∧
    e.identity check_d67b3554f5c8_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d67b3554f5c8_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d67b3554f5c8_13.office check_d67b3554f5c8_13.remit = .yes :=
  seen_iff check_d67b3554f5c8_13 e
example : tests check_d67b3554f5c8_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第六条（节选）　网信、医疗保障、政务服务与数据管理等有关部门和单位按照各自职责做好征兵相关工作。
分句明示机构与承办事项
-/
def check_d6f02c8458f9_6 : Rule :=
  ⟨"网信、医疗保障、政务服务与数据管理等有关部门和单位", "按照各自职责做好征兵相关工作", .responsible⟩
theorem rule_d6f02c8458f9_6 (e : Evidence) :
    review check_d6f02c8458f9_6 e = finding check_d6f02c8458f9_6.role true ↔ e.sameCase = true ∧
    e.identity check_d6f02c8458f9_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d6f02c8458f9_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d6f02c8458f9_6.office check_d6f02c8458f9_6.remit = .yes :=
  seen_iff check_d6f02c8458f9_6 e
example : tests check_d6f02c8458f9_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十七条（节选）　常务委员会受理人民群众对本级人民政府、监察委员会、人民法院、人民检察院及其国家工作人员的申诉和意见。
分句明示机构与承办事项
-/
def check_af4a7468d5b3_17 : Rule :=
  ⟨"常务委员会", "受理人民群众对本级人民政府、监察委员会、人民法院、人民检察院及其国家工作人员的申诉和意见", .responsible⟩
theorem rule_af4a7468d5b3_17 (e : Evidence) :
    review check_af4a7468d5b3_17 e = finding check_af4a7468d5b3_17.role true ↔ e.sameCase = true ∧
    e.identity check_af4a7468d5b3_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af4a7468d5b3_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af4a7468d5b3_17.office check_af4a7468d5b3_17.remit = .yes :=
  seen_iff check_af4a7468d5b3_17 e
example : tests check_af4a7468d5b3_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第八条（节选）　旗县级以上人民政府标准化行政主管部门统一管理本行政区域内的标准化工作，加强标准信息化建设，提升标准化公共服务水平，营造标准化良好社会环境；
分句明示机构与承办事项
-/
def check_b8d13eb8ca14_8 : Rule :=
  ⟨"旗县级以上人民政府标准化行政主管部门", "统一管理本行政区域内的标准化工作，加强标准信息化建设，提升标准化公共服务水平，营造标准化良好社会环境", .responsible⟩
theorem rule_b8d13eb8ca14_8 (e : Evidence) :
    review check_b8d13eb8ca14_8 e = finding check_b8d13eb8ca14_8.role true ↔ e.sameCase = true ∧
    e.identity check_b8d13eb8ca14_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b8d13eb8ca14_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b8d13eb8ca14_8.office check_b8d13eb8ca14_8.remit = .yes :=
  seen_iff check_b8d13eb8ca14_8 e
example : tests check_b8d13eb8ca14_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第二十条（节选）　旗县级以上气象主管机构负责本行政区域内雷电灾害防御工作的组织管理。
分句明示机构与承办事项
-/
def check_eb56db333575_20 : Rule :=
  ⟨"旗县级以上气象主管机构", "负责本行政区域内雷电灾害防御工作的组织管理", .responsible⟩
theorem rule_eb56db333575_20 (e : Evidence) :
    review check_eb56db333575_20 e = finding check_eb56db333575_20.role true ↔ e.sameCase = true ∧
    e.identity check_eb56db333575_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb56db333575_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb56db333575_20.office check_eb56db333575_20.remit = .yes :=
  seen_iff check_eb56db333575_20 e
example : tests check_eb56db333575_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四十一条（节选）　旗县级以上人民政府特种设备安全监督管理部门依照本条例的规定，对特种设备生产、使用单位和检验检测机构实施安全监察和节能监管，建立健全特种设备安全监管网络。
分句明示机构与承办事项
-/
def check_9e1afc177b30_41 : Rule :=
  ⟨"旗县级以上人民政府特种设备安全监督管理部门", "依照本条例的规定，对特种设备生产、使用单位和检验检测机构实施安全监察和节能监管，建立健全特种设备安全监管网络", .responsible⟩
theorem rule_9e1afc177b30_41 (e : Evidence) :
    review check_9e1afc177b30_41 e = finding check_9e1afc177b30_41.role true ↔ e.sameCase = true ∧
    e.identity check_9e1afc177b30_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e1afc177b30_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e1afc177b30_41.office check_9e1afc177b30_41.remit = .yes :=
  seen_iff check_9e1afc177b30_41 e
example : tests check_9e1afc177b30_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第五条（节选）　旗县级以上人民政府自然资源、水行政、林业草原、农牧、发展改革、教育、工业和信息化、公安机关、财政、住房城乡建设、交通运输、文化和旅游、卫生健康、市场监督管理等有关部门按照各自职责做好生态环境保护相关工作。
分句明示机构与承办事项
-/
def check_9dc84a2dd00b_5 : Rule :=
  ⟨"旗县级以上人民政府自然资源、水行政、林业草原、农牧、发展改革、教育、工业和信息化、公安机关、财政、住房城乡建设、交通运输、文化和旅游、卫生健康、市场监督管理等有关部门", "按照各自职责做好生态环境保护相关工作", .responsible⟩
theorem rule_9dc84a2dd00b_5 (e : Evidence) :
    review check_9dc84a2dd00b_5 e = finding check_9dc84a2dd00b_5.role true ↔ e.sameCase = true ∧
    e.identity check_9dc84a2dd00b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9dc84a2dd00b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9dc84a2dd00b_5.office check_9dc84a2dd00b_5.remit = .yes :=
  seen_iff check_9dc84a2dd00b_5 e
example : tests check_9dc84a2dd00b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第十四条（节选）　各级工会、共青团、妇联等社会团体根据本行政区域内的科普工作规划并结合各自的特点和优势开展多种形式的科普活动。
分句明示机构与承办事项
-/
def check_f6e0eb5eba3b_14 : Rule :=
  ⟨"各级工会、共青团、妇联等社会团体", "根据本行政区域内的科普工作规划并结合各自的特点和优势开展多种形式的科普活动", .responsible⟩
theorem rule_f6e0eb5eba3b_14 (e : Evidence) :
    review check_f6e0eb5eba3b_14 e = finding check_f6e0eb5eba3b_14.role true ↔ e.sameCase = true ∧
    e.identity check_f6e0eb5eba3b_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6e0eb5eba3b_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6e0eb5eba3b_14.office check_f6e0eb5eba3b_14.remit = .yes :=
  seen_iff check_f6e0eb5eba3b_14 e
example : tests check_f6e0eb5eba3b_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第二十四条（节选）　旗县级以上人民政府对本行政区域内食品药品安全监督管理工作负责，实行食品药品安全监督管理责任制，统一领导、组织、协调本行政区域内食品药品安全监督管理工作以及食品药品安全突发事件应对工作，建立健全食品药品安全全程监督管理工作机制和信息共享机制。
分句明示机构与承办事项
-/
def check_18b607b76238_24 : Rule :=
  ⟨"旗县级以上人民政府", "对本行政区域内食品药品安全监督管理工作负责，实行食品药品安全监督管理责任制，统一领导、组织、协调本行政区域内食品药品安全监督管理工作以及食品药品安全突发事件应对工作，建立健全食品药品安全全程监督管理工作机制和信息共享机制", .responsible⟩
theorem rule_18b607b76238_24 (e : Evidence) :
    review check_18b607b76238_24 e = finding check_18b607b76238_24.role true ↔ e.sameCase = true ∧
    e.identity check_18b607b76238_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18b607b76238_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18b607b76238_24.office check_18b607b76238_24.remit = .yes :=
  seen_iff check_18b607b76238_24 e
example : tests check_18b607b76238_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第十三条（节选）　旗县级以上人民政府水行政主管部门会同有关部门，根据用水定额、经济技术条件以及水量分配方案、地下水控制指标等确定的可供本行政区域使用的水量，制定本行政区域年度用水计划，对年度用水实行总量控制。
分句明示机构与承办事项
-/
def check_ca4ab8dafed7_13 : Rule :=
  ⟨"旗县级以上人民政府水行政主管部门", "会同有关部门，根据用水定额、经济技术条件以及水量分配方案、地下水控制指标等确定的可供本行政区域使用的水量，制定本行政区域年度用水计划，对年度用水实行总量控制", .responsible⟩
theorem rule_ca4ab8dafed7_13 (e : Evidence) :
    review check_ca4ab8dafed7_13 e = finding check_ca4ab8dafed7_13.role true ↔ e.sameCase = true ∧
    e.identity check_ca4ab8dafed7_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ca4ab8dafed7_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ca4ab8dafed7_13.office check_ca4ab8dafed7_13.remit = .yes :=
  seen_iff check_ca4ab8dafed7_13 e
example : tests check_ca4ab8dafed7_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第三条（节选）　旗县级以上人民政府领导并组织实施本行政区域内的行政执法监督工作。
分句明示机构与承办事项
-/
def check_b978bc9677f3_3 : Rule :=
  ⟨"旗县级以上人民政府", "领导并组织实施本行政区域内的行政执法监督工作", .responsible⟩
theorem rule_b978bc9677f3_3 (e : Evidence) :
    review check_b978bc9677f3_3 e = finding check_b978bc9677f3_3.role true ↔ e.sameCase = true ∧
    e.identity check_b978bc9677f3_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b978bc9677f3_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b978bc9677f3_3.office check_b978bc9677f3_3.remit = .yes :=
  seen_iff check_b978bc9677f3_3 e
example : tests check_b978bc9677f3_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第五条（节选）　外事部门负责陆地国界联合检查和边界日常维护管理，做好涉及边境事务处置工作。
分句明示机构与承办事项
-/
def check_bb974b80623e_5 : Rule :=
  ⟨"外事部门", "负责陆地国界联合检查和边界日常维护管理，做好涉及边境事务处置工作", .responsible⟩
theorem rule_bb974b80623e_5 (e : Evidence) :
    review check_bb974b80623e_5 e = finding check_bb974b80623e_5.role true ↔ e.sameCase = true ∧
    e.identity check_bb974b80623e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb974b80623e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb974b80623e_5.office check_bb974b80623e_5.remit = .yes :=
  seen_iff check_bb974b80623e_5 e
example : tests check_bb974b80623e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第六条（节选）　各级边防工作议事协调机构统筹、指导、协调、督促本行政区域内边境管理工作，合力推进强边固防。
分句明示机构与承办事项
-/
def check_bb974b80623e_6 : Rule :=
  ⟨"各级边防工作议事协调机构", "统筹、指导、协调、督促本行政区域内边境管理工作，合力推进强边固防", .responsible⟩
theorem rule_bb974b80623e_6 (e : Evidence) :
    review check_bb974b80623e_6 e = finding check_bb974b80623e_6.role true ↔ e.sameCase = true ∧
    e.identity check_bb974b80623e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb974b80623e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb974b80623e_6.office check_bb974b80623e_6.remit = .yes :=
  seen_iff check_bb974b80623e_6 e
example : tests check_bb974b80623e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
