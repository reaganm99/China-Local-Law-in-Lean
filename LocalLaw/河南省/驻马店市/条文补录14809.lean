import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第二十一条（节选）　市、县（区）人民政府教育部门应当会同发展改革、财政、住房和城乡建设等部门，根据入学需求，按照中小学校、幼儿园专项规划，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准。
机构身份与应办事项记录
-/
def check_2e9d104412a2_21 : Rule :=
  ⟨"市、县（区）人民政府教育部门", "会同发展改革、财政、住房和城乡建设等部门，根据入学需求，按照中小学校、幼儿园专项规划，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准", .duty⟩
theorem rule_2e9d104412a2_21 (e : Evidence) :
    review check_2e9d104412a2_21 e = finding check_2e9d104412a2_21.role true ↔ e.sameCase = true ∧
    e.identity check_2e9d104412a2_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e9d104412a2_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e9d104412a2_21.office check_2e9d104412a2_21.remit = .yes :=
  seen_iff check_2e9d104412a2_21 e
example : tests check_2e9d104412a2_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第六条（节选）　市、县（区）人民政府应当建立完善市政设施管理信息系统，实行信息化管理，实现信息资源共享。
机构身份与应办事项记录
-/
def check_6bfc63f50cca_6 : Rule :=
  ⟨"市、县（区）人民政府", "建立完善市政设施管理信息系统，实行信息化管理，实现信息资源共享", .duty⟩
theorem rule_6bfc63f50cca_6 (e : Evidence) :
    review check_6bfc63f50cca_6 e = finding check_6bfc63f50cca_6.role true ↔ e.sameCase = true ∧
    e.identity check_6bfc63f50cca_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bfc63f50cca_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bfc63f50cca_6.office check_6bfc63f50cca_6.remit = .yes :=
  seen_iff check_6bfc63f50cca_6 e
example : tests check_6bfc63f50cca_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第七条（节选）　市、县（区）人民政府应当将市政设施建设和管理纳入国民经济和社会发展规划，建立重大问题协调解决机制，保障财政投入。
机构身份与应办事项记录
-/
def check_6bfc63f50cca_7 : Rule :=
  ⟨"市、县（区）人民政府", "将市政设施建设和管理纳入国民经济和社会发展规划，建立重大问题协调解决机制，保障财政投入", .duty⟩
theorem rule_6bfc63f50cca_7 (e : Evidence) :
    review check_6bfc63f50cca_7 e = finding check_6bfc63f50cca_7.role true ↔ e.sameCase = true ∧
    e.identity check_6bfc63f50cca_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bfc63f50cca_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bfc63f50cca_7.office check_6bfc63f50cca_7.remit = .yes :=
  seen_iff check_6bfc63f50cca_7 e
example : tests check_6bfc63f50cca_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，制定相关措施，推动文明行为促进工作与经济社会协调发展。
机构身份与应办事项记录
-/
def check_106b3a7d4343_5 : Rule :=
  ⟨"市、县（区）人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，制定相关措施，推动文明行为促进工作与经济社会协调发展", .duty⟩
theorem rule_106b3a7d4343_5 (e : Evidence) :
    review check_106b3a7d4343_5 e = finding check_106b3a7d4343_5.role true ↔ e.sameCase = true ∧
    e.identity check_106b3a7d4343_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_106b3a7d4343_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_106b3a7d4343_5.office check_106b3a7d4343_5.remit = .yes :=
  seen_iff check_106b3a7d4343_5 e
example : tests check_106b3a7d4343_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照职责，做好本辖区内的文明行为促进工作。
机构身份与应办事项记录
-/
def check_106b3a7d4343_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "按照职责，做好本辖区内的文明行为促进工作", .duty⟩
theorem rule_106b3a7d4343_6 (e : Evidence) :
    review check_106b3a7d4343_6 e = finding check_106b3a7d4343_6.role true ↔ e.sameCase = true ∧
    e.identity check_106b3a7d4343_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_106b3a7d4343_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_106b3a7d4343_6.office check_106b3a7d4343_6.remit = .yes :=
  seen_iff check_106b3a7d4343_6 e
example : tests check_106b3a7d4343_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第十七条（节选）　市、县（区）人民政府应当加强社区图书室、小区文体广场、健身步道、心理咨询室、日间照料中心等公共服务设施建设，建立健全管理服务制度，提高服务水平。
机构身份与应办事项记录
-/
def check_106b3a7d4343_17 : Rule :=
  ⟨"市、县（区）人民政府", "加强社区图书室、小区文体广场、健身步道、心理咨询室、日间照料中心等公共服务设施建设，建立健全管理服务制度，提高服务水平", .duty⟩
theorem rule_106b3a7d4343_17 (e : Evidence) :
    review check_106b3a7d4343_17 e = finding check_106b3a7d4343_17.role true ↔ e.sameCase = true ∧
    e.identity check_106b3a7d4343_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_106b3a7d4343_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_106b3a7d4343_17.office check_106b3a7d4343_17.remit = .yes :=
  seen_iff check_106b3a7d4343_17 e
example : tests check_106b3a7d4343_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
