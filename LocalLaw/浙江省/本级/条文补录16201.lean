import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文节选
第五条（节选）　市场监督管理部门负责查处涉嫌无合法来源证明进口货物经营行为；
分句明示机构与承办事项
-/
def check_c5e39e511937_5 : Rule :=
  ⟨"市场监督管理部门", "负责查处涉嫌无合法来源证明进口货物经营行为", .responsible⟩
theorem rule_c5e39e511937_5 (e : Evidence) :
    review check_c5e39e511937_5 e = finding check_c5e39e511937_5.role true ↔ e.sameCase = true ∧
    e.identity check_c5e39e511937_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c5e39e511937_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c5e39e511937_5.office check_c5e39e511937_5.remit = .yes :=
  seen_iff check_c5e39e511937_5 e
example : tests check_c5e39e511937_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第十四条（节选）　县级以上人民政府住房城乡建设主管部门依法履行可再生能源建筑利用的指导和监督管理职责。
分句明示机构与承办事项
-/
def check_b1a3141355f3_14 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "依法履行可再生能源建筑利用的指导和监督管理职责", .responsible⟩
theorem rule_b1a3141355f3_14 (e : Evidence) :
    review check_b1a3141355f3_14 e = finding check_b1a3141355f3_14.role true ↔ e.sameCase = true ∧
    e.identity check_b1a3141355f3_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b1a3141355f3_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b1a3141355f3_14.office check_b1a3141355f3_14.remit = .yes :=
  seen_iff check_b1a3141355f3_14 e
example : tests check_b1a3141355f3_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第十五条（节选）　各级人民政府应积极支持并监督土地管理部门依法查处土地违法案件。
分句明示机构与承办事项
-/
def check_148161758c79_15 : Rule :=
  ⟨"各级人民政府应积极支持并监督土地管理部门", "依法查处土地违法案件", .responsible⟩
theorem rule_148161758c79_15 (e : Evidence) :
    review check_148161758c79_15 e = finding check_148161758c79_15.role true ↔ e.sameCase = true ∧
    e.identity check_148161758c79_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_148161758c79_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_148161758c79_15.office check_148161758c79_15.remit = .yes :=
  seen_iff check_148161758c79_15 e
example : tests check_148161758c79_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第五条（节选）　村民委员会协助乡、镇人民政府开展工作。
分句明示机构与承办事项
-/
def check_d911870738d1_5 : Rule :=
  ⟨"村民委员会", "协助乡、镇人民政府开展工作", .responsible⟩
theorem rule_d911870738d1_5 (e : Evidence) :
    review check_d911870738d1_5 e = finding check_d911870738d1_5.role true ↔ e.sameCase = true ∧
    e.identity check_d911870738d1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d911870738d1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d911870738d1_5.office check_d911870738d1_5.remit = .yes :=
  seen_iff check_d911870738d1_5 e
example : tests check_d911870738d1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第三十二条（节选）　县级以上人民政府安全生产监督管理部门根据需要设置矿山安全监督机构，配备矿山安全监督员，负责监督《矿山安全法》和本办法的实施。
分句明示机构与承办事项
-/
def check_faaa796157c7_32 : Rule :=
  ⟨"县级以上人民政府安全生产监督管理部门", "根据需要设置矿山安全监督机构，配备矿山安全监督员，负责监督《矿山安全法》和本办法的实施", .responsible⟩
theorem rule_faaa796157c7_32 (e : Evidence) :
    review check_faaa796157c7_32 e = finding check_faaa796157c7_32.role true ↔ e.sameCase = true ∧
    e.identity check_faaa796157c7_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_faaa796157c7_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_faaa796157c7_32.office check_faaa796157c7_32.remit = .yes :=
  seen_iff check_faaa796157c7_32 e
example : tests check_faaa796157c7_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第四条（节选）　县级以上人民政府教育督导机构在本级人民政府领导下独立行使教育督导职能，负责本行政区域的教育督导工作。
分句明示机构与承办事项
-/
def check_2c00c8acf75e_4 : Rule :=
  ⟨"县级以上人民政府教育督导机构在本级人民政府", "领导下独立行使教育督导职能，负责本行政区域的教育督导工作", .responsible⟩
theorem rule_2c00c8acf75e_4 (e : Evidence) :
    review check_2c00c8acf75e_4 e = finding check_2c00c8acf75e_4.role true ↔ e.sameCase = true ∧
    e.identity check_2c00c8acf75e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2c00c8acf75e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2c00c8acf75e_4.office check_2c00c8acf75e_4.remit = .yes :=
  seen_iff check_2c00c8acf75e_4 e
example : tests check_2c00c8acf75e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第六条（节选）　省市场监督管理部门依法负责本省行政区域内检验机构计量认证工作。
分句明示机构与承办事项
-/
def check_07db8d648960_6 : Rule :=
  ⟨"省市场监督管理部门", "依法负责本省行政区域内检验机构计量认证工作", .responsible⟩
theorem rule_07db8d648960_6 (e : Evidence) :
    review check_07db8d648960_6 e = finding check_07db8d648960_6.role true ↔ e.sameCase = true ∧
    e.identity check_07db8d648960_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07db8d648960_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07db8d648960_6.office check_07db8d648960_6.remit = .yes :=
  seen_iff check_07db8d648960_6 e
example : tests check_07db8d648960_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第六条（节选）　公安、安全生产监督管理、发展改革、财政、监察、科技、农业、民政、建设、交通、教育、卫生、广电、质量技术监督、旅游、铁路、民航、气象、电力、通信等部门和单位依照各自职责做好森林消防相关工作。
分句明示机构与承办事项
-/
def check_d5c92af4539d_6 : Rule :=
  ⟨"公安、安全生产监督管理、发展改革、财政、监察、科技、农业、民政、建设、交通、教育、卫生、广电、质量技术监督、旅游、铁路、民航、气象、电力、通信等部门和单位", "依照各自职责做好森林消防相关工作", .responsible⟩
theorem rule_d5c92af4539d_6 (e : Evidence) :
    review check_d5c92af4539d_6 e = finding check_d5c92af4539d_6.role true ↔ e.sameCase = true ∧
    e.identity check_d5c92af4539d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5c92af4539d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5c92af4539d_6.office check_d5c92af4539d_6.remit = .yes :=
  seen_iff check_d5c92af4539d_6 e
example : tests check_d5c92af4539d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第三十三条（节选）　海事管理机构、交通运输主管部门按照各自职责负责发布航行通告、航行警告。
分句明示机构与承办事项
-/
def check_b99909327e05_33 : Rule :=
  ⟨"海事管理机构、交通运输主管部门", "按照各自职责负责发布航行通告、航行警告", .responsible⟩
theorem rule_b99909327e05_33 (e : Evidence) :
    review check_b99909327e05_33 e = finding check_b99909327e05_33.role true ↔ e.sameCase = true ∧
    e.identity check_b99909327e05_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b99909327e05_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b99909327e05_33.office check_b99909327e05_33.remit = .yes :=
  seen_iff check_b99909327e05_33 e
example : tests check_b99909327e05_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第三条（节选）　各级人民政府负责本行政区域内的消防工作，并将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应。
分句明示机构与承办事项
-/
def check_3c86310b273e_3 : Rule :=
  ⟨"各级人民政府", "负责本行政区域内的消防工作，并将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应", .responsible⟩
theorem rule_3c86310b273e_3 (e : Evidence) :
    review check_3c86310b273e_3 e = finding check_3c86310b273e_3.role true ↔ e.sameCase = true ∧
    e.identity check_3c86310b273e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c86310b273e_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c86310b273e_3.office check_3c86310b273e_3.remit = .yes :=
  seen_iff check_3c86310b273e_3 e
example : tests check_3c86310b273e_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第二十六条（节选）　能源、水利、交通运输、电力等部门负责对本系统建设工程设计、建设等活动的监督管理，督促设计、建设、施工、监理等单位履行有关消防安全责任，协助住房城乡建设主管部门做好消防设计审查、消防验收、备案抽查等工作。
分句明示机构与承办事项
-/
def check_3c86310b273e_26 : Rule :=
  ⟨"能源、水利、交通运输、电力等部门", "负责对本系统建设工程设计、建设等活动的监督管理，督促设计、建设、施工、监理等单位履行有关消防安全责任，协助住房城乡建设主管部门做好消防设计审查、消防验收、备案抽查等工作", .responsible⟩
theorem rule_3c86310b273e_26 (e : Evidence) :
    review check_3c86310b273e_26 e = finding check_3c86310b273e_26.role true ↔ e.sameCase = true ∧
    e.identity check_3c86310b273e_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c86310b273e_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c86310b273e_26.office check_3c86310b273e_26.remit = .yes :=
  seen_iff check_3c86310b273e_26 e
example : tests check_3c86310b273e_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第三条（节选）　县级以上人民政府领导和统筹本行政区域内电子商务监督管理工作，将电子商务发展纳入国民经济和社会发展规划，制定和实施促进电子商务持续健康发展的政策措施，督促有关主管部门依法履行电子商务监督管理职责。
分句明示机构与承办事项
-/
def check_c1d8ab18291e_3 : Rule :=
  ⟨"县级以上人民政府", "领导和统筹本行政区域内电子商务监督管理工作，将电子商务发展纳入国民经济和社会发展规划，制定和实施促进电子商务持续健康发展的政策措施，督促有关主管部门依法履行电子商务监督管理职责", .responsible⟩
theorem rule_c1d8ab18291e_3 (e : Evidence) :
    review check_c1d8ab18291e_3 e = finding check_c1d8ab18291e_3.role true ↔ e.sameCase = true ∧
    e.identity check_c1d8ab18291e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c1d8ab18291e_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c1d8ab18291e_3.office check_c1d8ab18291e_3.remit = .yes :=
  seen_iff check_c1d8ab18291e_3 e
example : tests check_c1d8ab18291e_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二十三条（节选）　社会保险经办机构按照公民身份号码，为参加基本养老保险的职工、城镇个体劳动者（以下简称参保人员）建立基本养老保险个人账户，发给参保人员手册，记载缴费情况。
分句明示机构与承办事项
-/
def check_e81b1a594a42_23 : Rule :=
  ⟨"社会保险经办机构", "按照公民身份号码，为参加基本养老保险的职工、城镇个体劳动者（以下简称参保人员）建立基本养老保险个人账户，发给参保人员手册，记载缴费情况", .responsible⟩
theorem rule_e81b1a594a42_23 (e : Evidence) :
    review check_e81b1a594a42_23 e = finding check_e81b1a594a42_23.role true ↔ e.sameCase = true ∧
    e.identity check_e81b1a594a42_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e81b1a594a42_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e81b1a594a42_23.office check_e81b1a594a42_23.remit = .yes :=
  seen_iff check_e81b1a594a42_23 e
example : tests check_e81b1a594a42_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第三条（节选）　县级以上人民政府统一领导、组织协调本行政区域内的食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理工作，加强监督管理能力建设，提供与监督管理工作相适应的经费、人员等保障。
分句明示机构与承办事项
-/
def check_e8f2963ffbec_3 : Rule :=
  ⟨"县级以上人民政府", "统一领导、组织协调本行政区域内的食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理工作，加强监督管理能力建设，提供与监督管理工作相适应的经费、人员等保障", .responsible⟩
theorem rule_e8f2963ffbec_3 (e : Evidence) :
    review check_e8f2963ffbec_3 e = finding check_e8f2963ffbec_3.role true ↔ e.sameCase = true ∧
    e.identity check_e8f2963ffbec_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8f2963ffbec_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8f2963ffbec_3.office check_e8f2963ffbec_3.remit = .yes :=
  seen_iff check_e8f2963ffbec_3 e
example : tests check_e8f2963ffbec_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
