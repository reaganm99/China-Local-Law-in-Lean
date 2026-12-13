import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第六条（节选）　省人民代表大会常务委员会主任会议指导和协调各专门委员会的日常工作。
分句明示机构与承办事项
-/
def check_5030e1fb82bc_6 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议", "指导和协调各专门委员会的日常工作", .responsible⟩
theorem rule_5030e1fb82bc_6 (e : Evidence) :
    review check_5030e1fb82bc_6 e = finding check_5030e1fb82bc_6.role true ↔ e.sameCase = true ∧
    e.identity check_5030e1fb82bc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5030e1fb82bc_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5030e1fb82bc_6.office check_5030e1fb82bc_6.remit = .yes :=
  seen_iff check_5030e1fb82bc_6 e
example : tests check_5030e1fb82bc_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六十二条（节选）　省人民代表大会常务委员会根据实际需要设立基层立法联系点，推动基层立法联系点与代表之家、代表联络站等融合建设，深入听取人大代表、基层群众和有关方面对地方性法规草案的意见，发挥基层立法联系点在地方立法中的作用。
分句明示机构与承办事项
-/
def check_8f72b9c1c125_62 : Rule :=
  ⟨"省人民代表大会常务委员会", "根据实际需要设立基层立法联系点，推动基层立法联系点与代表之家、代表联络站等融合建设，深入听取人大代表、基层群众和有关方面对地方性法规草案的意见，发挥基层立法联系点在地方立法中的作用", .responsible⟩
theorem rule_8f72b9c1c125_62 (e : Evidence) :
    review check_8f72b9c1c125_62 e = finding check_8f72b9c1c125_62.role true ↔ e.sameCase = true ∧
    e.identity check_8f72b9c1c125_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8f72b9c1c125_62.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8f72b9c1c125_62.office check_8f72b9c1c125_62.remit = .yes :=
  seen_iff check_8f72b9c1c125_62 e
example : tests check_8f72b9c1c125_62 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第二十三条（节选）　地方铁路的旅客票价率和货物、行李运价率实行政府指导价或者政府定价，竞争性领域实行市场调节价。
分句明示机构与承办事项
-/
def check_0a94fb1f6351_23 : Rule :=
  ⟨"地方铁路的旅客票价率和货物、行李运价率实行政府", "指导价或者政府定价，竞争性领域实行市场调节价", .responsible⟩
theorem rule_0a94fb1f6351_23 (e : Evidence) :
    review check_0a94fb1f6351_23 e = finding check_0a94fb1f6351_23.role true ↔ e.sameCase = true ∧
    e.identity check_0a94fb1f6351_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a94fb1f6351_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a94fb1f6351_23.office check_0a94fb1f6351_23.remit = .yes :=
  seen_iff check_0a94fb1f6351_23 e
example : tests check_0a94fb1f6351_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第五条（节选）　村民委员会协助乡、民族乡、镇的人民政府开展工作；
分句明示机构与承办事项
-/
def check_d0c5150030bb_5 : Rule :=
  ⟨"村民委员会", "协助乡、民族乡、镇的人民政府开展工作", .responsible⟩
theorem rule_d0c5150030bb_5 (e : Evidence) :
    review check_d0c5150030bb_5 e = finding check_d0c5150030bb_5.role true ↔ e.sameCase = true ∧
    e.identity check_d0c5150030bb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0c5150030bb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0c5150030bb_5.office check_d0c5150030bb_5.remit = .yes :=
  seen_iff check_d0c5150030bb_5 e
example : tests check_d0c5150030bb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第六条（节选）　工会组织依法维护职工生产安全的合法权益，对矿山安全工作实行群众监督。
分句明示机构与承办事项
-/
def check_6ecc53321c72_6 : Rule :=
  ⟨"工会组织", "依法维护职工生产安全的合法权益，对矿山安全工作实行群众监督", .responsible⟩
theorem rule_6ecc53321c72_6 (e : Evidence) :
    review check_6ecc53321c72_6 e = finding check_6ecc53321c72_6.role true ↔ e.sameCase = true ∧
    e.identity check_6ecc53321c72_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ecc53321c72_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ecc53321c72_6.office check_6ecc53321c72_6.remit = .yes :=
  seen_iff check_6ecc53321c72_6 e
example : tests check_6ecc53321c72_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三十四条（节选）　管理矿山企业的主管部门依法履行安全管理职责，检查矿山企业贯彻执行矿山安全法律、法规的情况；
分句明示机构与承办事项
-/
def check_6ecc53321c72_34 : Rule :=
  ⟨"管理矿山企业的主管部门", "依法履行安全管理职责，检查矿山企业贯彻执行矿山安全法律、法规的情况", .responsible⟩
theorem rule_6ecc53321c72_34 (e : Evidence) :
    review check_6ecc53321c72_34 e = finding check_6ecc53321c72_34.role true ↔ e.sameCase = true ∧
    e.identity check_6ecc53321c72_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ecc53321c72_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ecc53321c72_34.office check_6ecc53321c72_34.remit = .yes :=
  seen_iff check_6ecc53321c72_34 e
example : tests check_6ecc53321c72_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第八条（节选）　省野生动物主管部门对本省内野生动物资源每五年调查一次，每十年普查一次，并建立健全资源档案，为制定野生动物资源保护发展方案、制定和调整本省内野生动物名录提供依据。
分句明示机构与承办事项
-/
def check_e509b97f3bfb_8 : Rule :=
  ⟨"省野生动物主管部门", "对本省内野生动物资源每五年调查一次，每十年普查一次，并建立健全资源档案，为制定野生动物资源保护发展方案、制定和调整本省内野生动物名录提供依据", .responsible⟩
theorem rule_e509b97f3bfb_8 (e : Evidence) :
    review check_e509b97f3bfb_8 e = finding check_e509b97f3bfb_8.role true ↔ e.sameCase = true ∧
    e.identity check_e509b97f3bfb_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e509b97f3bfb_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e509b97f3bfb_8.office check_e509b97f3bfb_8.remit = .yes :=
  seen_iff check_e509b97f3bfb_8 e
example : tests check_e509b97f3bfb_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二十条（节选）　县级以上人民政府教育、公安、人力资源社会保障、卫生健康、医疗保障等部门按照职责分工，对应征公民的思想政治、健康状况、文化程度和专业技能等信息进行初步核查。
分句明示机构与承办事项
-/
def check_84b20201eed3_20 : Rule :=
  ⟨"县级以上人民政府教育、公安、人力资源社会保障、卫生健康、医疗保障等部门", "按照职责分工，对应征公民的思想政治、健康状况、文化程度和专业技能等信息进行初步核查", .responsible⟩
theorem rule_84b20201eed3_20 (e : Evidence) :
    review check_84b20201eed3_20 e = finding check_84b20201eed3_20.role true ↔ e.sameCase = true ∧
    e.identity check_84b20201eed3_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84b20201eed3_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84b20201eed3_20.office check_84b20201eed3_20.remit = .yes :=
  seen_iff check_84b20201eed3_20 e
example : tests check_84b20201eed3_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第四十一条（节选）　县级以上人民政府标准化行政主管部门、有关行政主管部门依据法定职责，对地方标准、团体标准、企业标准的制定进行指导和监督，对标准的实施进行监督检查。
分句明示机构与承办事项
-/
def check_e1751eec006a_41 : Rule :=
  ⟨"县级以上人民政府标准化行政主管部门、有关行政主管部门", "依据法定职责，对地方标准、团体标准、企业标准的制定进行指导和监督，对标准的实施进行监督检查", .responsible⟩
theorem rule_e1751eec006a_41 (e : Evidence) :
    review check_e1751eec006a_41 e = finding check_e1751eec006a_41.role true ↔ e.sameCase = true ∧
    e.identity check_e1751eec006a_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1751eec006a_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1751eec006a_41.office check_e1751eec006a_41.remit = .yes :=
  seen_iff check_e1751eec006a_41 e
example : tests check_e1751eec006a_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第十一条（节选）　医疗保健机构按照当地卫生行政部门划定的服务区域，对育龄妇女提供母婴保健指导，并对孕产妇提供医疗保健服务。
分句明示机构与承办事项
-/
def check_e2026acef7d8_11 : Rule :=
  ⟨"医疗保健机构", "按照当地卫生行政部门划定的服务区域，对育龄妇女提供母婴保健指导，并对孕产妇提供医疗保健服务", .responsible⟩
theorem rule_e2026acef7d8_11 (e : Evidence) :
    review check_e2026acef7d8_11 e = finding check_e2026acef7d8_11.role true ↔ e.sameCase = true ∧
    e.identity check_e2026acef7d8_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2026acef7d8_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2026acef7d8_11.office check_e2026acef7d8_11.remit = .yes :=
  seen_iff check_e2026acef7d8_11 e
example : tests check_e2026acef7d8_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第五条（节选）　县级以上人民政府发展改革、教育、科技、公安、民政、财政、人力资源社会保障、自然资源、住房城乡建设、交通运输、文化和旅游、市场监管、新闻出版、广播电视等部门按照各自职责做好献血相关工作。
分句明示机构与承办事项
-/
def check_0b11df94ac09_5 : Rule :=
  ⟨"县级以上人民政府发展改革、教育、科技、公安、民政、财政、人力资源社会保障、自然资源、住房城乡建设、交通运输、文化和旅游、市场监管、新闻出版、广播电视等部门", "按照各自职责做好献血相关工作", .responsible⟩
theorem rule_0b11df94ac09_5 (e : Evidence) :
    review check_0b11df94ac09_5 e = finding check_0b11df94ac09_5.role true ↔ e.sameCase = true ∧
    e.identity check_0b11df94ac09_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b11df94ac09_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b11df94ac09_5.office check_0b11df94ac09_5.remit = .yes :=
  seen_iff check_0b11df94ac09_5 e
example : tests check_0b11df94ac09_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第六条（节选）　工会、共青团、妇联等群团组织根据章程，动员和组织有关群体参与献血工作。
分句明示机构与承办事项
-/
def check_0b11df94ac09_6 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", "根据章程，动员和组织有关群体参与献血工作", .responsible⟩
theorem rule_0b11df94ac09_6 (e : Evidence) :
    review check_0b11df94ac09_6 e = finding check_0b11df94ac09_6.role true ↔ e.sameCase = true ∧
    e.identity check_0b11df94ac09_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b11df94ac09_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b11df94ac09_6.office check_0b11df94ac09_6.remit = .yes :=
  seen_iff check_0b11df94ac09_6 e
example : tests check_0b11df94ac09_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第二十二条（节选）　全面建立和运用乡镇人民政府、街道办事处履行职责事项清单，健全村（居）民委员会工作事项准入制度和动态调整机制，防止形式主义，切实为基层减负。
分句明示机构与承办事项
-/
def check_414b8e932f98_22 : Rule :=
  ⟨"全面建立和运用乡镇人民政府、街道办事处", "履行职责事项清单，健全村（居）民委员会工作事项准入制度和动态调整机制，防止形式主义，切实为基层减负", .responsible⟩
theorem rule_414b8e932f98_22 (e : Evidence) :
    review check_414b8e932f98_22 e = finding check_414b8e932f98_22.role true ↔ e.sameCase = true ∧
    e.identity check_414b8e932f98_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_414b8e932f98_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_414b8e932f98_22.office check_414b8e932f98_22.remit = .yes :=
  seen_iff check_414b8e932f98_22 e
example : tests check_414b8e932f98_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第三条（节选）　县级以上卫生健康行政部门在同级人民政府领导下具体负责组织、协调和管理工作。
分句明示机构与承办事项
-/
def check_009fc2d4fca4_3 : Rule :=
  ⟨"县级以上卫生健康行政部门在同级人民政府", "领导下具体负责组织、协调和管理工作", .responsible⟩
theorem rule_009fc2d4fca4_3 (e : Evidence) :
    review check_009fc2d4fca4_3 e = finding check_009fc2d4fca4_3.role true ↔ e.sameCase = true ∧
    e.identity check_009fc2d4fca4_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_009fc2d4fca4_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_009fc2d4fca4_3.office check_009fc2d4fca4_3.remit = .yes :=
  seen_iff check_009fc2d4fca4_3 e
example : tests check_009fc2d4fca4_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第七条（节选）　县级以上人民政府民政部门负责养老机构的指导、监督和管理，公安、生态环境、住房城乡建设、卫生健康、应急管理、市场监督管理等部门依照职责分工对养老机构实施监督。
分句明示机构与承办事项
-/
def check_74d5716a033c_7 : Rule :=
  ⟨"县级以上人民政府民政部门", "负责养老机构的指导、监督和管理，公安、生态环境、住房城乡建设、卫生健康、应急管理、市场监督管理等部门依照职责分工对养老机构实施监督", .responsible⟩
theorem rule_74d5716a033c_7 (e : Evidence) :
    review check_74d5716a033c_7 e = finding check_74d5716a033c_7.role true ↔ e.sameCase = true ∧
    e.identity check_74d5716a033c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_74d5716a033c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_74d5716a033c_7.office check_74d5716a033c_7.remit = .yes :=
  seen_iff check_74d5716a033c_7 e
example : tests check_74d5716a033c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第七条（节选）　有害作业单位对本单位的职业病防治负有直接责任，合理安排职业病防治经费，专款专用；
分句明示机构与承办事项
-/
def check_4b98b7353f48_7 : Rule :=
  ⟨"有害作业单位", "对本单位的职业病防治负有直接责任，合理安排职业病防治经费，专款专用", .responsible⟩
theorem rule_4b98b7353f48_7 (e : Evidence) :
    review check_4b98b7353f48_7 e = finding check_4b98b7353f48_7.role true ↔ e.sameCase = true ∧
    e.identity check_4b98b7353f48_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b98b7353f48_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b98b7353f48_7.office check_4b98b7353f48_7.remit = .yes :=
  seen_iff check_4b98b7353f48_7 e
example : tests check_4b98b7353f48_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第八条（节选）　省人民政府公安机关会同同级人力资源和社会保障、财政等部门，研究制定公安机关辅警用人额度管理办法，报省人民政府批准后实施。
分句明示机构与承办事项
-/
def check_7a31d4aad759_8 : Rule :=
  ⟨"省人民政府公安机关", "会同同级人力资源和社会保障、财政等部门，研究制定公安机关辅警用人额度管理办法，报省人民政府批准后实施", .responsible⟩
theorem rule_7a31d4aad759_8 (e : Evidence) :
    review check_7a31d4aad759_8 e = finding check_7a31d4aad759_8.role true ↔ e.sameCase = true ∧
    e.identity check_7a31d4aad759_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a31d4aad759_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a31d4aad759_8.office check_7a31d4aad759_8.remit = .yes :=
  seen_iff check_7a31d4aad759_8 e
example : tests check_7a31d4aad759_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第五条（节选）　县级以上人民政府统一领导、协调本行政区域内的小作坊、小经营店和小摊点的食品安全监督管理工作，建立健全生产经营者自律、行政监管、社会监督有机结合的全程监督管理工作机制，完善落实食品安全监督管理责任制；
分句明示机构与承办事项
-/
def check_a3d89c95c867_5 : Rule :=
  ⟨"县级以上人民政府", "统一领导、协调本行政区域内的小作坊、小经营店和小摊点的食品安全监督管理工作，建立健全生产经营者自律、行政监管、社会监督有机结合的全程监督管理工作机制，完善落实食品安全监督管理责任制", .responsible⟩
theorem rule_a3d89c95c867_5 (e : Evidence) :
    review check_a3d89c95c867_5 e = finding check_a3d89c95c867_5.role true ↔ e.sameCase = true ∧
    e.identity check_a3d89c95c867_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a3d89c95c867_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a3d89c95c867_5.office check_a3d89c95c867_5.remit = .yes :=
  seen_iff check_a3d89c95c867_5 e
example : tests check_a3d89c95c867_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018050640b4028ea
原文节选
第五条（节选）　县级以上人民政府市场监管部门负责本规定的监督检查和执法工作。
分句明示机构与承办事项
-/
def check_ff0cf9089b30_5 : Rule :=
  ⟨"县级以上人民政府市场监管部门", "负责本规定的监督检查和执法工作", .responsible⟩
theorem rule_ff0cf9089b30_5 (e : Evidence) :
    review check_ff0cf9089b30_5 e = finding check_ff0cf9089b30_5.role true ↔ e.sameCase = true ∧
    e.identity check_ff0cf9089b30_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff0cf9089b30_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff0cf9089b30_5.office check_ff0cf9089b30_5.remit = .yes :=
  seen_iff check_ff0cf9089b30_5 e
example : tests check_ff0cf9089b30_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第七条（节选）　黄河防汛办事机构在本级人民政府领导下负责本行政区域黄河防汛的日常工作。
分句明示机构与承办事项
-/
def check_ae42efeacc0d_7 : Rule :=
  ⟨"黄河防汛办事机构在本级人民政府", "领导下负责本行政区域黄河防汛的日常工作", .responsible⟩
theorem rule_ae42efeacc0d_7 (e : Evidence) :
    review check_ae42efeacc0d_7 e = finding check_ae42efeacc0d_7.role true ↔ e.sameCase = true ∧
    e.identity check_ae42efeacc0d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ae42efeacc0d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ae42efeacc0d_7.office check_ae42efeacc0d_7.remit = .yes :=
  seen_iff check_ae42efeacc0d_7 e
example : tests check_ae42efeacc0d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
