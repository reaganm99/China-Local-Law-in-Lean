import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第十七条（节选）　收到报告的部门应当立即到现场调查处理，同时报告同级人民政府。
机构身份与应办事项记录
-/
def check_b94ffa642ef2_17 : Rule :=
  ⟨"收到报告的部门", "立即到现场调查处理，同时报告同级人民政府", .duty⟩
theorem rule_b94ffa642ef2_17 (e : Evidence) :
    review check_b94ffa642ef2_17 e = finding check_b94ffa642ef2_17.role true ↔ e.sameCase = true ∧
    e.identity check_b94ffa642ef2_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b94ffa642ef2_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b94ffa642ef2_17.office check_b94ffa642ef2_17.remit = .yes :=
  seen_iff check_b94ffa642ef2_17 e
example : tests check_b94ffa642ef2_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第七条（节选）　乡镇人民政府应当按照上级人民政府的水土保持规划做好本行政区域的水土保持工作。
机构身份与应办事项记录
-/
def check_2b68b592b27e_7 : Rule :=
  ⟨"乡镇人民政府", "按照上级人民政府的水土保持规划做好本行政区域的水土保持工作", .duty⟩
theorem rule_2b68b592b27e_7 (e : Evidence) :
    review check_2b68b592b27e_7 e = finding check_2b68b592b27e_7.role true ↔ e.sameCase = true ∧
    e.identity check_2b68b592b27e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b68b592b27e_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b68b592b27e_7.office check_2b68b592b27e_7.remit = .yes :=
  seen_iff check_2b68b592b27e_7 e
example : tests check_2b68b592b27e_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第三十九条（节选）　县级以上人民政府水行政主管部门负责对水土保持情况进行监督检查。
机构身份与职责记录
-/
def check_2b68b592b27e_39 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "对水土保持情况进行监督检查", .responsible⟩
theorem rule_2b68b592b27e_39 (e : Evidence) :
    review check_2b68b592b27e_39 e = finding check_2b68b592b27e_39.role true ↔ e.sameCase = true ∧
    e.identity check_2b68b592b27e_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b68b592b27e_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b68b592b27e_39.office check_2b68b592b27e_39.remit = .yes :=
  seen_iff check_2b68b592b27e_39 e
example : tests check_2b68b592b27e_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第三十八条（节选）　供水、供电、供气等公用事业单位应当对宾馆、饭店、景区等旅游企业执行与一般工业企业同等的用水、用电、用气价格标准。
机构身份与应办事项记录
-/
def check_3a12a0ee0679_38 : Rule :=
  ⟨"供水、供电、供气等公用事业单位", "对宾馆、饭店、景区等旅游企业执行与一般工业企业同等的用水、用电、用气价格标准", .duty⟩
theorem rule_3a12a0ee0679_38 (e : Evidence) :
    review check_3a12a0ee0679_38 e = finding check_3a12a0ee0679_38.role true ↔ e.sameCase = true ∧
    e.identity check_3a12a0ee0679_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a12a0ee0679_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a12a0ee0679_38.office check_3a12a0ee0679_38.remit = .yes :=
  seen_iff check_3a12a0ee0679_38 e
example : tests check_3a12a0ee0679_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第五十条（节选）　法律援助机构应当指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务。
机构身份与应办事项记录
-/
def check_fdb00678f43a_50 : Rule :=
  ⟨"法律援助机构", "指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务", .duty⟩
theorem rule_fdb00678f43a_50 (e : Evidence) :
    review check_fdb00678f43a_50 e = finding check_fdb00678f43a_50.role true ↔ e.sameCase = true ∧
    e.identity check_fdb00678f43a_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fdb00678f43a_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fdb00678f43a_50.office check_fdb00678f43a_50.remit = .yes :=
  seen_iff check_fdb00678f43a_50 e
example : tests check_fdb00678f43a_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二十六条（节选）　各级气象主管机构负责气象行业管理，通过规划、指导、监督、协调、服务，促进气象事业发展。
机构身份与职责记录
-/
def check_62eec632d8a4_26 : Rule :=
  ⟨"各级气象主管机构", "气象行业管理，通过规划、指导、监督、协调、服务，促进气象事业发展", .responsible⟩
theorem rule_62eec632d8a4_26 (e : Evidence) :
    review check_62eec632d8a4_26 e = finding check_62eec632d8a4_26.role true ↔ e.sameCase = true ∧
    e.identity check_62eec632d8a4_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62eec632d8a4_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62eec632d8a4_26.office check_62eec632d8a4_26.remit = .yes :=
  seen_iff check_62eec632d8a4_26 e
example : tests check_62eec632d8a4_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第十七条（节选）　居民住宅区的建设管理单位或者物业服务企业应当统一设置电动自行车、电动三轮车存放和充电场所，并加强管理。
机构身份与应办事项记录
-/
def check_c61207ddad50_17 : Rule :=
  ⟨"居民住宅区的建设管理单位或者物业服务企业", "统一设置电动自行车、电动三轮车存放和充电场所，并加强管理", .duty⟩
theorem rule_c61207ddad50_17 (e : Evidence) :
    review check_c61207ddad50_17 e = finding check_c61207ddad50_17.role true ↔ e.sameCase = true ∧
    e.identity check_c61207ddad50_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c61207ddad50_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c61207ddad50_17.office check_c61207ddad50_17.remit = .yes :=
  seen_iff check_c61207ddad50_17 e
example : tests check_c61207ddad50_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第六十八条（节选）　收到检举、控告的机关应当按照职责及时查处，并将处理结果告知举报人。
机构身份与应办事项记录
-/
def check_c61207ddad50_68 : Rule :=
  ⟨"收到检举、控告的机关", "按照职责及时查处，并将处理结果告知举报人", .duty⟩
theorem rule_c61207ddad50_68 (e : Evidence) :
    review check_c61207ddad50_68 e = finding check_c61207ddad50_68.role true ↔ e.sameCase = true ∧
    e.identity check_c61207ddad50_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c61207ddad50_68.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c61207ddad50_68.office check_c61207ddad50_68.remit = .yes :=
  seen_iff check_c61207ddad50_68 e
example : tests check_c61207ddad50_68 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第三十六条（节选）　各级人民政府、社会科学界联合会和有关单位应当对繁荣发展社会科学普及事业做出突出贡献的单位和个人，予以表彰和奖励。
机构身份与应办事项记录
-/
def check_6dc7fcfb8e83_36 : Rule :=
  ⟨"各级人民政府、社会科学界联合会和有关单位", "对繁荣发展社会科学普及事业做出突出贡献的单位和个人，予以表彰和奖励", .duty⟩
theorem rule_6dc7fcfb8e83_36 (e : Evidence) :
    review check_6dc7fcfb8e83_36 e = finding check_6dc7fcfb8e83_36.role true ↔ e.sameCase = true ∧
    e.identity check_6dc7fcfb8e83_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6dc7fcfb8e83_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6dc7fcfb8e83_36.office check_6dc7fcfb8e83_36.remit = .yes :=
  seen_iff check_6dc7fcfb8e83_36 e
example : tests check_6dc7fcfb8e83_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第四条（节选）　科学技术协会应当加强对科技工作者的思想政治引领，坚持为科技工作者服务、为创新驱动发展服务、为提高全民科学素质服务、为党和政府科学决策服务的职责定位，推动开放型、枢纽型、平台型科学技术协会组织建设，营造一流创新生态，团结引领广大科技工作者面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，从事科学技术研究，促进科学技术繁荣发展、科学技术与经济建设有效结合，为建设现代化河南服务。
机构身份与应办事项记录
-/
def check_4fce27b38f0f_4 : Rule :=
  ⟨"科学技术协会", "加强对科技工作者的思想政治引领，坚持为科技工作者服务、为创新驱动发展服务、为提高全民科学素质服务、为党和政府科学决策服务的职责定位，推动开放型、枢纽型、平台型科学技术协会组织建设，营造一流创新生态，团结引领广大科技工作者面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，从事科学技术研究，促进科学技术繁荣发展、科学技术与经济建设有效结合，为建设现代化河南服务", .duty⟩
theorem rule_4fce27b38f0f_4 (e : Evidence) :
    review check_4fce27b38f0f_4 e = finding check_4fce27b38f0f_4.role true ↔ e.sameCase = true ∧
    e.identity check_4fce27b38f0f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fce27b38f0f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fce27b38f0f_4.office check_4fce27b38f0f_4.remit = .yes :=
  seen_iff check_4fce27b38f0f_4 e
example : tests check_4fce27b38f0f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第十条（节选）　学会和基层组织应当承认科学技术协会章程，以团体会员身份申请加入同级科学技术协会。
机构身份与应办事项记录
-/
def check_4fce27b38f0f_10 : Rule :=
  ⟨"学会和基层组织", "承认科学技术协会章程，以团体会员身份申请加入同级科学技术协会", .duty⟩
theorem rule_4fce27b38f0f_10 (e : Evidence) :
    review check_4fce27b38f0f_10 e = finding check_4fce27b38f0f_10.role true ↔ e.sameCase = true ∧
    e.identity check_4fce27b38f0f_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fce27b38f0f_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fce27b38f0f_10.office check_4fce27b38f0f_10.remit = .yes :=
  seen_iff check_4fce27b38f0f_10 e
example : tests check_4fce27b38f0f_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第二十四条（节选）　科学技术协会可以在章程规定范围内，兴办符合其宗旨的社会公益性事业。
机构身份与可选事项记录
-/
def check_4fce27b38f0f_24 : Rule :=
  ⟨"科学技术协会", "在章程规定范围内，兴办符合其宗旨的社会公益性事业", .permission⟩
theorem rule_4fce27b38f0f_24 (e : Evidence) :
    review check_4fce27b38f0f_24 e = finding check_4fce27b38f0f_24.role true ↔ e.sameCase = true ∧
    e.identity check_4fce27b38f0f_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fce27b38f0f_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fce27b38f0f_24.office check_4fce27b38f0f_24.remit = .yes :=
  seen_iff check_4fce27b38f0f_24 e
example : tests check_4fce27b38f0f_24 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第三十一条（节选）　国家机关、企业事业单位应当支持科学技术协会工作，在人员、经费和活动场所等方面给予支持和保障。
机构身份与应办事项记录
-/
def check_4fce27b38f0f_31 : Rule :=
  ⟨"国家机关、企业事业单位", "支持科学技术协会工作，在人员、经费和活动场所等方面给予支持和保障", .duty⟩
theorem rule_4fce27b38f0f_31 (e : Evidence) :
    review check_4fce27b38f0f_31 e = finding check_4fce27b38f0f_31.role true ↔ e.sameCase = true ∧
    e.identity check_4fce27b38f0f_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fce27b38f0f_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fce27b38f0f_31.office check_4fce27b38f0f_31.remit = .yes :=
  seen_iff check_4fce27b38f0f_31 e
example : tests check_4fce27b38f0f_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第五条（节选）　县级以上人民政府交通运输主管部门负责本行政区域的道路运输管理工作，其所属的道路运输机构承担道路运输管理的具体工作。
机构身份与职责记录
-/
def check_aaf8dcfed04b_5 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "本行政区域的道路运输管理工作，其所属的道路运输机构承担道路运输管理的具体工作", .responsible⟩
theorem rule_aaf8dcfed04b_5 (e : Evidence) :
    review check_aaf8dcfed04b_5 e = finding check_aaf8dcfed04b_5.role true ↔ e.sameCase = true ∧
    e.identity check_aaf8dcfed04b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aaf8dcfed04b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aaf8dcfed04b_5.office check_aaf8dcfed04b_5.remit = .yes :=
  seen_iff check_aaf8dcfed04b_5 e
example : tests check_aaf8dcfed04b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第四十三条（节选）　县级以上人民政府市场监管部门负责道路运输经营主体登记管理，按照国家规定履行告知职责。
机构身份与职责记录
-/
def check_aaf8dcfed04b_43 : Rule :=
  ⟨"县级以上人民政府市场监管部门", "道路运输经营主体登记管理，按照国家规定履行告知职责", .responsible⟩
theorem rule_aaf8dcfed04b_43 (e : Evidence) :
    review check_aaf8dcfed04b_43 e = finding check_aaf8dcfed04b_43.role true ↔ e.sameCase = true ∧
    e.identity check_aaf8dcfed04b_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aaf8dcfed04b_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aaf8dcfed04b_43.office check_aaf8dcfed04b_43.remit = .yes :=
  seen_iff check_aaf8dcfed04b_43 e
example : tests check_aaf8dcfed04b_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第二十四条（节选）　县级以上人民政府农业部门负责对高标准粮田设施管护工作进行监督管理，协调解决管护中的问题。
机构身份与职责记录
-/
def check_5a858afb2679_24 : Rule :=
  ⟨"县级以上人民政府农业部门", "对高标准粮田设施管护工作进行监督管理，协调解决管护中的问题", .responsible⟩
theorem rule_5a858afb2679_24 (e : Evidence) :
    review check_5a858afb2679_24 e = finding check_5a858afb2679_24.role true ↔ e.sameCase = true ∧
    e.identity check_5a858afb2679_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a858afb2679_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a858afb2679_24.office check_5a858afb2679_24.remit = .yes :=
  seen_iff check_5a858afb2679_24 e
example : tests check_5a858afb2679_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
