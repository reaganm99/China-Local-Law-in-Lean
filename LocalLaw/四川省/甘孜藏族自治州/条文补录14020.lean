import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第四条（节选）　县（市）人民政府负责本行政区域内传统村落保护与利用工作的具体实施，制定规划和措施，统筹推进各项工作。
机构身份与职责记录
-/
def check_1a9fd1a0ccfc_4 : Rule :=
  ⟨"县（市）人民政府", "本行政区域内传统村落保护与利用工作的具体实施，制定规划和措施，统筹推进各项工作", .responsible⟩
theorem rule_1a9fd1a0ccfc_4 (e : Evidence) :
    review check_1a9fd1a0ccfc_4 e = finding check_1a9fd1a0ccfc_4.role true ↔ e.sameCase = true ∧
    e.identity check_1a9fd1a0ccfc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a9fd1a0ccfc_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a9fd1a0ccfc_4.office check_1a9fd1a0ccfc_4.remit = .yes :=
  seen_iff check_1a9fd1a0ccfc_4 e
example : tests check_1a9fd1a0ccfc_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第十三条（节选）　传统村落所在地县（市）人民政府应当自传统村落批准公布之日起一年内组织编制完成传统村落保护与利用规划。
机构身份与应办事项记录
-/
def check_1a9fd1a0ccfc_13 : Rule :=
  ⟨"传统村落所在地县（市）人民政府", "自传统村落批准公布之日起一年内组织编制完成传统村落保护与利用规划", .duty⟩
theorem rule_1a9fd1a0ccfc_13 (e : Evidence) :
    review check_1a9fd1a0ccfc_13 e = finding check_1a9fd1a0ccfc_13.role true ↔ e.sameCase = true ∧
    e.identity check_1a9fd1a0ccfc_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a9fd1a0ccfc_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a9fd1a0ccfc_13.office check_1a9fd1a0ccfc_13.remit = .yes :=
  seen_iff check_1a9fd1a0ccfc_13 e
example : tests check_1a9fd1a0ccfc_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第四条（节选）　其办事机构负责文明行为促进工作的规划实施、指导协调、督促检查等具体工作。
机构身份与职责记录
-/
def check_dbdef0fec394_4 : Rule :=
  ⟨"其办事机构", "文明行为促进工作的规划实施、指导协调、督促检查等具体工作", .responsible⟩
theorem rule_dbdef0fec394_4 (e : Evidence) :
    review check_dbdef0fec394_4 e = finding check_dbdef0fec394_4.role true ↔ e.sameCase = true ∧
    e.identity check_dbdef0fec394_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbdef0fec394_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbdef0fec394_4.office check_dbdef0fec394_4.remit = .yes :=
  seen_iff check_dbdef0fec394_4 e
example : tests check_dbdef0fec394_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照职责，做好文明行为促进工作。
机构身份与应办事项记录
-/
def check_dbdef0fec394_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "按照职责，做好文明行为促进工作", .duty⟩
theorem rule_dbdef0fec394_5 (e : Evidence) :
    review check_dbdef0fec394_5 e = finding check_dbdef0fec394_5.role true ↔ e.sameCase = true ∧
    e.identity check_dbdef0fec394_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbdef0fec394_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbdef0fec394_5.office check_dbdef0fec394_5.remit = .yes :=
  seen_iff check_dbdef0fec394_5 e
example : tests check_dbdef0fec394_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第六条（节选）　国家机关、人民团体、企事业单位、社会组织和基层群众性自治组织应当结合自身实际，积极支持、参与文明行为促进活动。
机构身份与应办事项记录
-/
def check_dbdef0fec394_6 : Rule :=
  ⟨"国家机关、人民团体、企事业单位、社会组织和基层群众性自治组织", "结合自身实际，积极支持、参与文明行为促进活动", .duty⟩
theorem rule_dbdef0fec394_6 (e : Evidence) :
    review check_dbdef0fec394_6 e = finding check_dbdef0fec394_6.role true ↔ e.sameCase = true ∧
    e.identity check_dbdef0fec394_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbdef0fec394_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbdef0fec394_6.office check_dbdef0fec394_6.remit = .yes :=
  seen_iff check_dbdef0fec394_6 e
example : tests check_dbdef0fec394_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二十条（节选）　县（市）、乡（镇）人民政府应当指导、推动本行政区域内村（居）民委员会、业主委员会、行业协会等在村规民约（居民公约）、业主公约、行业协会章程中纳入文明行为规范的内容。
机构身份与应办事项记录
-/
def check_dbdef0fec394_20 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "指导、推动本行政区域内村（居）民委员会、业主委员会、行业协会等在村规民约（居民公约）、业主公约、行业协会章程中纳入文明行为规范的内容", .duty⟩
theorem rule_dbdef0fec394_20 (e : Evidence) :
    review check_dbdef0fec394_20 e = finding check_dbdef0fec394_20.role true ↔ e.sameCase = true ∧
    e.identity check_dbdef0fec394_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbdef0fec394_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbdef0fec394_20.office check_dbdef0fec394_20.remit = .yes :=
  seen_iff check_dbdef0fec394_20 e
example : tests check_dbdef0fec394_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二十一条（节选）　有关行政执法部门应当完善信息共享和执法合作机制，及时发现、制止、查处相关领域不文明行为。
机构身份与应办事项记录
-/
def check_dbdef0fec394_21 : Rule :=
  ⟨"有关行政执法部门", "完善信息共享和执法合作机制，及时发现、制止、查处相关领域不文明行为", .duty⟩
theorem rule_dbdef0fec394_21 (e : Evidence) :
    review check_dbdef0fec394_21 e = finding check_dbdef0fec394_21.role true ↔ e.sameCase = true ∧
    e.identity check_dbdef0fec394_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbdef0fec394_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbdef0fec394_21.office check_dbdef0fec394_21.remit = .yes :=
  seen_iff check_dbdef0fec394_21 e
example : tests check_dbdef0fec394_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第三十条（节选）　中小学校应当在每年春季、秋季开学时对在校师生集中开展森林草原防火宣传教育。
机构身份与应办事项记录
-/
def check_e735523eaed2_30 : Rule :=
  ⟨"中小学校", "在每年春季、秋季开学时对在校师生集中开展森林草原防火宣传教育", .duty⟩
theorem rule_e735523eaed2_30 (e : Evidence) :
    review check_e735523eaed2_30 e = finding check_e735523eaed2_30.role true ↔ e.sameCase = true ∧
    e.identity check_e735523eaed2_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e735523eaed2_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e735523eaed2_30.office check_e735523eaed2_30.remit = .yes :=
  seen_iff check_e735523eaed2_30 e
example : tests check_e735523eaed2_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第三十二条（节选）　县（市）、乡（镇）人民政府应当聘用护林（草）员，加强管理和培训，明确巡护责任区，建立绩效考核相关制度，落实工资等待遇。
机构身份与应办事项记录
-/
def check_e735523eaed2_32 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "聘用护林（草）员，加强管理和培训，明确巡护责任区，建立绩效考核相关制度，落实工资等待遇", .duty⟩
theorem rule_e735523eaed2_32 (e : Evidence) :
    review check_e735523eaed2_32 e = finding check_e735523eaed2_32.role true ↔ e.sameCase = true ∧
    e.identity check_e735523eaed2_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e735523eaed2_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e735523eaed2_32.office check_e735523eaed2_32.remit = .yes :=
  seen_iff check_e735523eaed2_32 e
example : tests check_e735523eaed2_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二十三条（节选）　包虫病防控区域所在地县（市）、乡（镇）人民政府应当对地下水水源采取修建井房、设置网围栏等保护措施，防止对地表水、地下水水源污染。
机构身份与应办事项记录
-/
def check_723ccc214c44_23 : Rule :=
  ⟨"包虫病防控区域所在地县（市）、乡（镇）人民政府", "对地下水水源采取修建井房、设置网围栏等保护措施，防止对地表水、地下水水源污染", .duty⟩
theorem rule_723ccc214c44_23 (e : Evidence) :
    review check_723ccc214c44_23 e = finding check_723ccc214c44_23.role true ↔ e.sameCase = true ∧
    e.identity check_723ccc214c44_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_723ccc214c44_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_723ccc214c44_23.office check_723ccc214c44_23.remit = .yes :=
  seen_iff check_723ccc214c44_23 e
example : tests check_723ccc214c44_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
