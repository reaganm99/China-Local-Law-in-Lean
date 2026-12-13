import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第十五条（节选）　市、县级人民政府应当加快推进陶瓷产业振兴发展，完善相关政策措施，巩固提升卫生陶瓷、日用陶瓷、艺术陶瓷、特种陶瓷等产业发展优势，加快发展结构陶瓷、功能陶瓷等陶瓷新材料产业，构建形成布局合理、各具特色、高端高质、集约集聚、低碳环保、展销一体的新发展格局，推动陶瓷产业高端化、智能化、绿色化、品牌化、融合化发展，打造世界优质卫生陶瓷产销基地、中国骨质瓷质量标准化示范基地、中国北方综合性陶瓷集散中心。
机构身份与应办事项记录
-/
def check_138f7bc1137a_15 : Rule :=
  ⟨"市、县级人民政府", "加快推进陶瓷产业振兴发展，完善相关政策措施，巩固提升卫生陶瓷、日用陶瓷、艺术陶瓷、特种陶瓷等产业发展优势，加快发展结构陶瓷、功能陶瓷等陶瓷新材料产业，构建形成布局合理、各具特色、高端高质、集约集聚、低碳环保、展销一体的新发展格局，推动陶瓷产业高端化、智能化、绿色化、品牌化、融合化发展，打造世界优质卫生陶瓷产销基地、中国骨质瓷质量标准化示范基地、中国北方综合性陶瓷集散中心", .duty⟩
theorem rule_138f7bc1137a_15 (e : Evidence) :
    review check_138f7bc1137a_15 e = finding check_138f7bc1137a_15.role true ↔ e.sameCase = true ∧
    e.identity check_138f7bc1137a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_138f7bc1137a_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_138f7bc1137a_15.office check_138f7bc1137a_15.remit = .yes :=
  seen_iff check_138f7bc1137a_15 e
example : tests check_138f7bc1137a_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第十五条（节选）　市、县级人民政府民政部门负责汇集出版本行政区域的有关行政区划、道、路、街、巷、桥梁名称等标准地名出版物，其他有关主管部门负责汇集出版本行政区域相关领域的标准地名出版物。
机构身份与职责记录
-/
def check_314aa3062457_15 : Rule :=
  ⟨"市、县级人民政府民政部门", "汇集出版本行政区域的有关行政区划、道、路、街、巷、桥梁名称等标准地名出版物，其他有关主管部门负责汇集出版本行政区域相关领域的标准地名出版物", .responsible⟩
theorem rule_314aa3062457_15 (e : Evidence) :
    review check_314aa3062457_15 e = finding check_314aa3062457_15.role true ↔ e.sameCase = true ∧
    e.identity check_314aa3062457_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_314aa3062457_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_314aa3062457_15.office check_314aa3062457_15.remit = .yes :=
  seen_iff check_314aa3062457_15 e
example : tests check_314aa3062457_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第三十二条（节选）　城市绿地的养护管理单位应当对责任区内违反本条例的行为及时予以制止，并向城市绿化行政主管部门报告，保护城市绿地不受侵害。
机构身份与应办事项记录
-/
def check_5a6112abb562_32 : Rule :=
  ⟨"城市绿地的养护管理单位", "对责任区内违反本条例的行为及时予以制止，并向城市绿化行政主管部门报告，保护城市绿地不受侵害", .duty⟩
theorem rule_5a6112abb562_32 (e : Evidence) :
    review check_5a6112abb562_32 e = finding check_5a6112abb562_32.role true ↔ e.sameCase = true ∧
    e.identity check_5a6112abb562_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a6112abb562_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a6112abb562_32.office check_5a6112abb562_32.remit = .yes :=
  seen_iff check_5a6112abb562_32 e
example : tests check_5a6112abb562_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第十七条（节选）　市场监督管理、发展与改革（价格）、商务等部门应当各负其责，加强协调配合，开展合法、诚信经营宣传，制止不文明经营行为，依法高效处理各类纠纷，严肃查处欺诈消费者等违法经营行为。
机构身份与应办事项记录
-/
def check_0630051f09c8_17 : Rule :=
  ⟨"市场监督管理、发展与改革（价格）、商务等部门", "各负其责，加强协调配合，开展合法、诚信经营宣传，制止不文明经营行为，依法高效处理各类纠纷，严肃查处欺诈消费者等违法经营行为", .duty⟩
theorem rule_0630051f09c8_17 (e : Evidence) :
    review check_0630051f09c8_17 e = finding check_0630051f09c8_17.role true ↔ e.sameCase = true ∧
    e.identity check_0630051f09c8_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0630051f09c8_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0630051f09c8_17.office check_0630051f09c8_17.remit = .yes :=
  seen_iff check_0630051f09c8_17 e
example : tests check_0630051f09c8_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
