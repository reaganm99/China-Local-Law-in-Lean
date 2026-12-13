import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第十五条（节选）　议案审查委员会和计划预算审查委员会在主席团领导下工作，向主席团提出议案处理意见的报告和计划预算审查结果的报告。
分句明示机构与承办事项
-/
def check_d51fe30272d4_15 : Rule :=
  ⟨"议案审查委员会和计划预算审查委员会在主席团", "领导下工作，向主席团提出议案处理意见的报告和计划预算审查结果的报告", .responsible⟩
theorem rule_d51fe30272d4_15 (e : Evidence) :
    review check_d51fe30272d4_15 e = finding check_d51fe30272d4_15.role true ↔ e.sameCase = true ∧
    e.identity check_d51fe30272d4_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d51fe30272d4_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d51fe30272d4_15.office check_d51fe30272d4_15.remit = .yes :=
  seen_iff check_d51fe30272d4_15 e
example : tests check_d51fe30272d4_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第八条（节选）　企业联合会、工商业联合会等行业协会依法指导、帮助用人单位规范用工，配合做好劳动保障监察工作。
分句明示机构与承办事项
-/
def check_4a656ddb1a62_8 : Rule :=
  ⟨"企业联合会、工商业联合会等行业协会", "依法指导、帮助用人单位规范用工，配合做好劳动保障监察工作", .responsible⟩
theorem rule_4a656ddb1a62_8 (e : Evidence) :
    review check_4a656ddb1a62_8 e = finding check_4a656ddb1a62_8.role true ↔ e.sameCase = true ∧
    e.identity check_4a656ddb1a62_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4a656ddb1a62_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4a656ddb1a62_8.office check_4a656ddb1a62_8.remit = .yes :=
  seen_iff check_4a656ddb1a62_8 e
example : tests check_4a656ddb1a62_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三十七条（节选）　市人民政府及有关部门会同国务院金融管理部门在渝机构支持金融机构、地方金融组织等加强对国家和本市重大战略、重点领域、重点区域、重点产业的金融服务，加大对建设现代化产业体系的金融支持，创新普惠金融、养老金融、绿色金融等特色金融产品，规范发展互联网消费金融；
分句明示机构与承办事项
-/
def check_c676c9272f7e_37 : Rule :=
  ⟨"市人民政府及有关部门", "会同国务院金融管理部门在渝机构支持金融机构、地方金融组织等加强对国家和本市重大战略、重点领域、重点区域、重点产业的金融服务，加大对建设现代化产业体系的金融支持，创新普惠金融、养老金融、绿色金融等特色金融产品，规范发展互联网消费金融", .responsible⟩
theorem rule_c676c9272f7e_37 (e : Evidence) :
    review check_c676c9272f7e_37 e = finding check_c676c9272f7e_37.role true ↔ e.sameCase = true ∧
    e.identity check_c676c9272f7e_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c676c9272f7e_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c676c9272f7e_37.office check_c676c9272f7e_37.remit = .yes :=
  seen_iff check_c676c9272f7e_37 e
example : tests check_c676c9272f7e_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七十七条（节选）　人大专门委员会、常委会工作机构在本级人民代表大会及其常务委员会领导下，按照本级人大常委会工作安排，听取本级人民政府工作部门和监察委员会、人民法院、人民检察院的专题汇报，提出建议。
分句明示机构与承办事项
-/
def check_5da8a2c44507_77 : Rule :=
  ⟨"人大专门委员会、常委会工作机构在本级人民代表大会及其常务委员会", "领导下，按照本级人大常委会工作安排，听取本级人民政府工作部门和监察委员会、人民法院、人民检察院的专题汇报，提出建议", .responsible⟩
theorem rule_5da8a2c44507_77 (e : Evidence) :
    review check_5da8a2c44507_77 e = finding check_5da8a2c44507_77.role true ↔ e.sameCase = true ∧
    e.identity check_5da8a2c44507_77.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5da8a2c44507_77.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5da8a2c44507_77.office check_5da8a2c44507_77.remit = .yes :=
  seen_iff check_5da8a2c44507_77 e
example : tests check_5da8a2c44507_77 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第四条（节选）　家庭教育遵循家庭尽责、学校指导、社会参与、政府推进的原则。
分句明示机构与承办事项
-/
def check_c88e19429304_4 : Rule :=
  ⟨"家庭教育遵循家庭尽责、学校", "指导、社会参与、政府推进的原则", .responsible⟩
theorem rule_c88e19429304_4 (e : Evidence) :
    review check_c88e19429304_4 e = finding check_c88e19429304_4.role true ↔ e.sameCase = true ∧
    e.identity check_c88e19429304_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c88e19429304_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c88e19429304_4.office check_c88e19429304_4.remit = .yes :=
  seen_iff check_c88e19429304_4 e
example : tests check_c88e19429304_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第二十七条（节选）　数据安全有关行业组织按照章程，依法制定行业数据安全行为规范和团体标准，加强数据安全培训与宣传，指导会员提高数据安全保护意识和能力，加强行业自律，提供必要的技术支持，促进行业健康发展。
分句明示机构与承办事项
-/
def check_6bd4072b5580_27 : Rule :=
  ⟨"数据安全有关行业组织", "按照章程，依法制定行业数据安全行为规范和团体标准，加强数据安全培训与宣传，指导会员提高数据安全保护意识和能力，加强行业自律，提供必要的技术支持，促进行业健康发展", .responsible⟩
theorem rule_6bd4072b5580_27 (e : Evidence) :
    review check_6bd4072b5580_27 e = finding check_6bd4072b5580_27.role true ↔ e.sameCase = true ∧
    e.identity check_6bd4072b5580_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bd4072b5580_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bd4072b5580_27.office check_6bd4072b5580_27.remit = .yes :=
  seen_iff check_6bd4072b5580_27 e
example : tests check_6bd4072b5580_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第十条（节选）　市、区县（自治县）人民政府林业主管部门负责本行政区域森林防火监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作。
分句明示机构与承办事项
-/
def check_d4537728a74d_10 : Rule :=
  ⟨"市、区县（自治县）人民政府林业主管部门", "负责本行政区域森林防火监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作", .responsible⟩
theorem rule_d4537728a74d_10 (e : Evidence) :
    review check_d4537728a74d_10 e = finding check_d4537728a74d_10.role true ↔ e.sameCase = true ∧
    e.identity check_d4537728a74d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4537728a74d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4537728a74d_10.office check_d4537728a74d_10.remit = .yes :=
  seen_iff check_d4537728a74d_10 e
example : tests check_d4537728a74d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第十八条（节选）　交通、水利等部门负责监督管理本系统建设工程消防设计、施工等活动，督促设计、建设、施工、监理等单位履行有关消防安全责任，协助住房城乡建设部门开展消防设计审查、消防验收、备案和抽查等工作。
分句明示机构与承办事项
-/
def check_e044c29a15fc_18 : Rule :=
  ⟨"交通、水利等部门", "负责监督管理本系统建设工程消防设计、施工等活动，督促设计、建设、施工、监理等单位履行有关消防安全责任，协助住房城乡建设部门开展消防设计审查、消防验收、备案和抽查等工作", .responsible⟩
theorem rule_e044c29a15fc_18 (e : Evidence) :
    review check_e044c29a15fc_18 e = finding check_e044c29a15fc_18.role true ↔ e.sameCase = true ∧
    e.identity check_e044c29a15fc_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e044c29a15fc_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e044c29a15fc_18.office check_e044c29a15fc_18.remit = .yes :=
  seen_iff check_e044c29a15fc_18 e
example : tests check_e044c29a15fc_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五条（节选）　发展改革、经济信息、住房城乡建设、城市管理、交通运输、农业农村、商务、公安、规划自然资源、水利、文化旅游、卫生健康、审计、市场监督管理、林业等有关部门依法在各自职责范围内对自然资源保护和污染防治等生态环境保护工作实施监督管理。
分句明示机构与承办事项
-/
def check_35b3ceb95a12_5 : Rule :=
  ⟨"发展改革、经济信息、住房城乡建设、城市管理、交通运输、农业农村、商务、公安、规划自然资源、水利、文化旅游、卫生健康、审计、市场监督管理、林业等有关部门", "依法在各自职责范围内对自然资源保护和污染防治等生态环境保护工作实施监督管理", .responsible⟩
theorem rule_35b3ceb95a12_5 (e : Evidence) :
    review check_35b3ceb95a12_5 e = finding check_35b3ceb95a12_5.role true ↔ e.sameCase = true ∧
    e.identity check_35b3ceb95a12_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35b3ceb95a12_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35b3ceb95a12_5.office check_35b3ceb95a12_5.remit = .yes :=
  seen_iff check_35b3ceb95a12_5 e
example : tests check_35b3ceb95a12_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第二十四条（节选）　精神卫生医疗机构协助做好未成年人心理健康的监测、评估，为教师、未成年人的父母或者其他监护人的教育培训提供支持。
分句明示机构与承办事项
-/
def check_a2c7177e9fd0_24 : Rule :=
  ⟨"精神卫生医疗机构", "协助做好未成年人心理健康的监测、评估，为教师、未成年人的父母或者其他监护人的教育培训提供支持", .responsible⟩
theorem rule_a2c7177e9fd0_24 (e : Evidence) :
    review check_a2c7177e9fd0_24 e = finding check_a2c7177e9fd0_24.role true ↔ e.sameCase = true ∧
    e.identity check_a2c7177e9fd0_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2c7177e9fd0_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2c7177e9fd0_24.office check_a2c7177e9fd0_24.remit = .yes :=
  seen_iff check_a2c7177e9fd0_24 e
example : tests check_a2c7177e9fd0_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第五条（节选）　市和区县（自治县）行政监察机关依法对本级及下级行政执法主体及其工作人员的行政执法活动行使行政监察权，定期开展对行政执法责任制的监督检查，及时查处违法行政的行为。
分句明示机构与承办事项
-/
def check_a1cf67ed8b99_5 : Rule :=
  ⟨"市和区县（自治县）行政监察机关", "依法对本级及下级行政执法主体及其工作人员的行政执法活动行使行政监察权，定期开展对行政执法责任制的监督检查，及时查处违法行政的行为", .responsible⟩
theorem rule_a1cf67ed8b99_5 (e : Evidence) :
    review check_a1cf67ed8b99_5 e = finding check_a1cf67ed8b99_5.role true ↔ e.sameCase = true ∧
    e.identity check_a1cf67ed8b99_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1cf67ed8b99_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1cf67ed8b99_5.office check_a1cf67ed8b99_5.remit = .yes :=
  seen_iff check_a1cf67ed8b99_5 e
example : tests check_a1cf67ed8b99_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第二十八条（节选）　运营单位承担运营安全主体责任，建立安全生产责任制，设立安全生产管理机构，配备专职运营安全管理人员，保证运营安全所必需的资金投入，完善风险分级管控和隐患排查治理双重预防制度，依照法律、法规履行安全生产义务。
分句明示机构与承办事项
-/
def check_ffbbccced29c_28 : Rule :=
  ⟨"运营单位", "承担运营安全主体责任，建立安全生产责任制，设立安全生产管理机构，配备专职运营安全管理人员，保证运营安全所必需的资金投入，完善风险分级管控和隐患排查治理双重预防制度，依照法律、法规履行安全生产义务", .responsible⟩
theorem rule_ffbbccced29c_28 (e : Evidence) :
    review check_ffbbccced29c_28 e = finding check_ffbbccced29c_28.role true ↔ e.sameCase = true ∧
    e.identity check_ffbbccced29c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffbbccced29c_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffbbccced29c_28.office check_ffbbccced29c_28.remit = .yes :=
  seen_iff check_ffbbccced29c_28 e
example : tests check_ffbbccced29c_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第五十九条（节选）　市和区县（自治县）人民政府组建的交通协管组织协助交通警察维护车辆、行人交通秩序，劝阻和制止非机动车和行人的道路交通安全违法行为。
分句明示机构与承办事项
-/
def check_01e10a361e8c_59 : Rule :=
  ⟨"市和区县（自治县）人民政府组建的交通协管组织", "协助交通警察维护车辆、行人交通秩序，劝阻和制止非机动车和行人的道路交通安全违法行为", .responsible⟩
theorem rule_01e10a361e8c_59 (e : Evidence) :
    review check_01e10a361e8c_59 e = finding check_01e10a361e8c_59.role true ↔ e.sameCase = true ∧
    e.identity check_01e10a361e8c_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01e10a361e8c_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01e10a361e8c_59.office check_01e10a361e8c_59.remit = .yes :=
  seen_iff check_01e10a361e8c_59 e
example : tests check_01e10a361e8c_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第四条（节选）　市、区县（自治县）人民政府负责本行政区域内的野生动物保护工作，制定野生动物及其栖息地相关保护规划和措施，并将野生动物保护经费纳入本级财政预算。
分句明示机构与承办事项
-/
def check_697194218e5e_4 : Rule :=
  ⟨"市、区县（自治县）人民政府", "负责本行政区域内的野生动物保护工作，制定野生动物及其栖息地相关保护规划和措施，并将野生动物保护经费纳入本级财政预算", .responsible⟩
theorem rule_697194218e5e_4 (e : Evidence) :
    review check_697194218e5e_4 e = finding check_697194218e5e_4.role true ↔ e.sameCase = true ∧
    e.identity check_697194218e5e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_697194218e5e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_697194218e5e_4.office check_697194218e5e_4.remit = .yes :=
  seen_iff check_697194218e5e_4 e
example : tests check_697194218e5e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第五条（节选）　发展改革、公安、财政、规划自然资源、生态环境、城市管理、交通运输、水利、文化旅游、卫生健康、市场监管、海关、海事等部门依据各自职责，做好野生动物保护相关工作。
分句明示机构与承办事项
-/
def check_697194218e5e_5 : Rule :=
  ⟨"发展改革、公安、财政、规划自然资源、生态环境、城市管理、交通运输、水利、文化旅游、卫生健康、市场监管、海关、海事等部门", "依据各自职责，做好野生动物保护相关工作", .responsible⟩
theorem rule_697194218e5e_5 (e : Evidence) :
    review check_697194218e5e_5 e = finding check_697194218e5e_5.role true ↔ e.sameCase = true ∧
    e.identity check_697194218e5e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_697194218e5e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_697194218e5e_5.office check_697194218e5e_5.remit = .yes :=
  seen_iff check_697194218e5e_5 e
example : tests check_697194218e5e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第四条（节选）　市、区县（自治县）人民代表大会审查本级总预算草案和本级总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_cba3fcc5f6a4_4 : Rule :=
  ⟨"市、区县（自治县）人民代表大会", "审查本级总预算草案和本级总预算执行情况的报告", .responsible⟩
theorem rule_cba3fcc5f6a4_4 (e : Evidence) :
    review check_cba3fcc5f6a4_4 e = finding check_cba3fcc5f6a4_4.role true ↔ e.sameCase = true ∧
    e.identity check_cba3fcc5f6a4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cba3fcc5f6a4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cba3fcc5f6a4_4.office check_cba3fcc5f6a4_4.remit = .yes :=
  seen_iff check_cba3fcc5f6a4_4 e
example : tests check_cba3fcc5f6a4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
