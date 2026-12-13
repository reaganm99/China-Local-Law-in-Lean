import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二十一条（节选）　各级人民政府应当采取有效措施保障教师队伍的稳定。
机构身份与应办事项记录
-/
def check_dc5ccb12a94a_21 : Rule :=
  ⟨"各级人民政府", "采取有效措施保障教师队伍的稳定", .duty⟩
theorem rule_dc5ccb12a94a_21 (e : Evidence) :
    review check_dc5ccb12a94a_21 e = finding check_dc5ccb12a94a_21.role true ↔ e.sameCase = true ∧
    e.identity check_dc5ccb12a94a_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc5ccb12a94a_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc5ccb12a94a_21.office check_dc5ccb12a94a_21.remit = .yes :=
  seen_iff check_dc5ccb12a94a_21 e
example : tests check_dc5ccb12a94a_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二十三条（节选）　各级各类学校应当成立教师考核机构。
机构身份与应办事项记录
-/
def check_dc5ccb12a94a_23 : Rule :=
  ⟨"各级各类学校", "成立教师考核机构", .duty⟩
theorem rule_dc5ccb12a94a_23 (e : Evidence) :
    review check_dc5ccb12a94a_23 e = finding check_dc5ccb12a94a_23.role true ↔ e.sameCase = true ∧
    e.identity check_dc5ccb12a94a_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc5ccb12a94a_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc5ccb12a94a_23.office check_dc5ccb12a94a_23.remit = .yes :=
  seen_iff check_dc5ccb12a94a_23 e
example : tests check_dc5ccb12a94a_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二十四条（节选）　学校或者其他教育机构应当建立教师考核档案，考核结果作为受聘任教、晋级提薪、实施奖惩的依据。
机构身份与应办事项记录
-/
def check_dc5ccb12a94a_24 : Rule :=
  ⟨"学校或者其他教育机构", "建立教师考核档案，考核结果作为受聘任教、晋级提薪、实施奖惩的依据", .duty⟩
theorem rule_dc5ccb12a94a_24 (e : Evidence) :
    review check_dc5ccb12a94a_24 e = finding check_dc5ccb12a94a_24.role true ↔ e.sameCase = true ∧
    e.identity check_dc5ccb12a94a_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc5ccb12a94a_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc5ccb12a94a_24.office check_dc5ccb12a94a_24.remit = .yes :=
  seen_iff check_dc5ccb12a94a_24 e
example : tests check_dc5ccb12a94a_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二十九条（节选）　县级以上人民政府应当统筹安排农村中小学在职教职工周转宿舍建设。
机构身份与应办事项记录
-/
def check_dc5ccb12a94a_29 : Rule :=
  ⟨"县级以上人民政府", "统筹安排农村中小学在职教职工周转宿舍建设", .duty⟩
theorem rule_dc5ccb12a94a_29 (e : Evidence) :
    review check_dc5ccb12a94a_29 e = finding check_dc5ccb12a94a_29.role true ↔ e.sameCase = true ∧
    e.identity check_dc5ccb12a94a_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc5ccb12a94a_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc5ccb12a94a_29.office check_dc5ccb12a94a_29.remit = .yes :=
  seen_iff check_dc5ccb12a94a_29 e
example : tests check_dc5ccb12a94a_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第三十一条（节选）　县级以上人民政府可以适当提高长期从事教育教学工作的中小学退休教师的退休金比例。
机构身份与可选事项记录
-/
def check_dc5ccb12a94a_31 : Rule :=
  ⟨"县级以上人民政府", "适当提高长期从事教育教学工作的中小学退休教师的退休金比例", .permission⟩
theorem rule_dc5ccb12a94a_31 (e : Evidence) :
    review check_dc5ccb12a94a_31 e = finding check_dc5ccb12a94a_31.role true ↔ e.sameCase = true ∧
    e.identity check_dc5ccb12a94a_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc5ccb12a94a_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc5ccb12a94a_31.office check_dc5ccb12a94a_31.remit = .yes :=
  seen_iff check_dc5ccb12a94a_31 e
example : tests check_dc5ccb12a94a_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第十一条（节选）　乡镇人民政府或者其委托的组织应当对委托监护情况进行调查和评估，并将评估结果告知父母或者其他监护人。
机构身份与应办事项记录
-/
def check_8874921c0d76_11 : Rule :=
  ⟨"乡镇人民政府或者其委托的组织", "对委托监护情况进行调查和评估，并将评估结果告知父母或者其他监护人", .duty⟩
theorem rule_8874921c0d76_11 (e : Evidence) :
    review check_8874921c0d76_11 e = finding check_8874921c0d76_11.role true ↔ e.sameCase = true ∧
    e.identity check_8874921c0d76_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8874921c0d76_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8874921c0d76_11.office check_8874921c0d76_11.remit = .yes :=
  seen_iff check_8874921c0d76_11 e
example : tests check_8874921c0d76_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十四条（节选）　居民委员会、村民委员会应当督促家庭和协助学校防止义务教育阶段的学生失学、辍学，对未成年人的学习、生活给予必要的关心和帮助。
机构身份与应办事项记录
-/
def check_8874921c0d76_34 : Rule :=
  ⟨"居民委员会、村民委员会", "督促家庭和协助学校防止义务教育阶段的学生失学、辍学，对未成年人的学习、生活给予必要的关心和帮助", .duty⟩
theorem rule_8874921c0d76_34 (e : Evidence) :
    review check_8874921c0d76_34 e = finding check_8874921c0d76_34.role true ↔ e.sameCase = true ∧
    e.identity check_8874921c0d76_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8874921c0d76_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8874921c0d76_34.office check_8874921c0d76_34.remit = .yes :=
  seen_iff check_8874921c0d76_34 e
example : tests check_8874921c0d76_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十五条（节选）　县级以上人民政府可以通过未成年人保护的有关组织购买未成年人事务的社会工作专业服务，并对资金使用进行监督。
机构身份与可选事项记录
-/
def check_8874921c0d76_35 : Rule :=
  ⟨"县级以上人民政府", "通过未成年人保护的有关组织购买未成年人事务的社会工作专业服务，并对资金使用进行监督", .permission⟩
theorem rule_8874921c0d76_35 (e : Evidence) :
    review check_8874921c0d76_35 e = finding check_8874921c0d76_35.role true ↔ e.sameCase = true ∧
    e.identity check_8874921c0d76_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8874921c0d76_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8874921c0d76_35.office check_8874921c0d76_35.remit = .yes :=
  seen_iff check_8874921c0d76_35 e
example : tests check_8874921c0d76_35 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四十一条（节选）　有关部门应当将办理结果抄送未成年人保护委员会，并告知报告人和未成年人。
机构身份与应办事项记录
-/
def check_8874921c0d76_41 : Rule :=
  ⟨"有关部门", "将办理结果抄送未成年人保护委员会，并告知报告人和未成年人", .duty⟩
theorem rule_8874921c0d76_41 (e : Evidence) :
    review check_8874921c0d76_41 e = finding check_8874921c0d76_41.role true ↔ e.sameCase = true ∧
    e.identity check_8874921c0d76_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8874921c0d76_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8874921c0d76_41.office check_8874921c0d76_41.remit = .yes :=
  seen_iff check_8874921c0d76_41 e
example : tests check_8874921c0d76_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四十六条（节选）　县级以上人民政府应当根据需要，依法设置实施特殊教育的学校或者在普通学校附设特殊教育班。
机构身份与应办事项记录
-/
def check_8874921c0d76_46 : Rule :=
  ⟨"县级以上人民政府", "根据需要，依法设置实施特殊教育的学校或者在普通学校附设特殊教育班", .duty⟩
theorem rule_8874921c0d76_46 (e : Evidence) :
    review check_8874921c0d76_46 e = finding check_8874921c0d76_46.role true ↔ e.sameCase = true ∧
    e.identity check_8874921c0d76_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8874921c0d76_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8874921c0d76_46.office check_8874921c0d76_46.remit = .yes :=
  seen_iff check_8874921c0d76_46 e
example : tests check_8874921c0d76_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四十七条（节选）　各级人民政府应当组织做好留守未成年人的保护工作，改善学校寄宿条件，并对家庭经济困难的学生给予费用减免或者资助。
机构身份与应办事项记录
-/
def check_8874921c0d76_47 : Rule :=
  ⟨"各级人民政府", "组织做好留守未成年人的保护工作，改善学校寄宿条件，并对家庭经济困难的学生给予费用减免或者资助", .duty⟩
theorem rule_8874921c0d76_47 (e : Evidence) :
    review check_8874921c0d76_47 e = finding check_8874921c0d76_47.role true ↔ e.sameCase = true ∧
    e.identity check_8874921c0d76_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8874921c0d76_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8874921c0d76_47.office check_8874921c0d76_47.remit = .yes :=
  seen_iff check_8874921c0d76_47 e
example : tests check_8874921c0d76_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十九条（节选）　村民会议可以授权村民代表会议审议村民委员会的年度工作报告，评议村民委员会成员的工作，撤销或者变更村民委员会不适当的决定。
机构身份与可选事项记录
-/
def check_3eb5c590b56d_19 : Rule :=
  ⟨"村民会议", "授权村民代表会议审议村民委员会的年度工作报告，评议村民委员会成员的工作，撤销或者变更村民委员会不适当的决定", .permission⟩
theorem rule_3eb5c590b56d_19 (e : Evidence) :
    review check_3eb5c590b56d_19 e = finding check_3eb5c590b56d_19.role true ↔ e.sameCase = true ∧
    e.identity check_3eb5c590b56d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eb5c590b56d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eb5c590b56d_19.office check_3eb5c590b56d_19.remit = .yes :=
  seen_iff check_3eb5c590b56d_19 e
example : tests check_3eb5c590b56d_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第二十七条（节选）　村民委员会应当发扬民主，依法办事，实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度。
机构身份与应办事项记录
-/
def check_3eb5c590b56d_27 : Rule :=
  ⟨"村民委员会", "发扬民主，依法办事，实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度", .duty⟩
theorem rule_3eb5c590b56d_27 (e : Evidence) :
    review check_3eb5c590b56d_27 e = finding check_3eb5c590b56d_27.role true ↔ e.sameCase = true ∧
    e.identity check_3eb5c590b56d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eb5c590b56d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eb5c590b56d_27.office check_3eb5c590b56d_27.remit = .yes :=
  seen_iff check_3eb5c590b56d_27 e
example : tests check_3eb5c590b56d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第二十八条（节选）　村民委员会必须执行国家有关财务管理的规定，建立健全村级财务管理规章制度，加强村财务管理工作。
机构身份与应办事项记录
-/
def check_3eb5c590b56d_28 : Rule :=
  ⟨"村民委员会", "执行国家有关财务管理的规定，建立健全村级财务管理规章制度，加强村财务管理工作", .duty⟩
theorem rule_3eb5c590b56d_28 (e : Evidence) :
    review check_3eb5c590b56d_28 e = finding check_3eb5c590b56d_28.role true ↔ e.sameCase = true ∧
    e.identity check_3eb5c590b56d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eb5c590b56d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eb5c590b56d_28.office check_3eb5c590b56d_28.remit = .yes :=
  seen_iff check_3eb5c590b56d_28 e
example : tests check_3eb5c590b56d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三十三条（节选）　村民委员会和村务监督委员会应当建立村务档案。
机构身份与应办事项记录
-/
def check_3eb5c590b56d_33 : Rule :=
  ⟨"村民委员会和村务监督委员会", "建立村务档案", .duty⟩
theorem rule_3eb5c590b56d_33 (e : Evidence) :
    review check_3eb5c590b56d_33 e = finding check_3eb5c590b56d_33.role true ↔ e.sameCase = true ∧
    e.identity check_3eb5c590b56d_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eb5c590b56d_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eb5c590b56d_33.office check_3eb5c590b56d_33.remit = .yes :=
  seen_iff check_3eb5c590b56d_33 e
example : tests check_3eb5c590b56d_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第五条（节选）　县级以上人民政府林业主管部门主管本行政区域内的林业工作。
机构身份与职责记录
-/
def check_62b6d113b4d1_5 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "本行政区域内的林业工作", .responsible⟩
theorem rule_62b6d113b4d1_5 (e : Evidence) :
    review check_62b6d113b4d1_5 e = finding check_62b6d113b4d1_5.role true ↔ e.sameCase = true ∧
    e.identity check_62b6d113b4d1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62b6d113b4d1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62b6d113b4d1_5.office check_62b6d113b4d1_5.remit = .yes :=
  seen_iff check_62b6d113b4d1_5 e
example : tests check_62b6d113b4d1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第七条（节选）　各级人民政府林业主管部门应当建立森林资源档案，及时、全面地掌握森林资源消长和森林生态环境变化情况，及时更新森林资源数据，建立森林资源统计年报制度。
机构身份与应办事项记录
-/
def check_62b6d113b4d1_7 : Rule :=
  ⟨"各级人民政府林业主管部门", "建立森林资源档案，及时、全面地掌握森林资源消长和森林生态环境变化情况，及时更新森林资源数据，建立森林资源统计年报制度", .duty⟩
theorem rule_62b6d113b4d1_7 (e : Evidence) :
    review check_62b6d113b4d1_7 e = finding check_62b6d113b4d1_7.role true ↔ e.sameCase = true ∧
    e.identity check_62b6d113b4d1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62b6d113b4d1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62b6d113b4d1_7.office check_62b6d113b4d1_7.remit = .yes :=
  seen_iff check_62b6d113b4d1_7 e
example : tests check_62b6d113b4d1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第八条（节选）　各级人民政府应当对林地实行总量控制，稳定和扩大林地面积。
机构身份与应办事项记录
-/
def check_62b6d113b4d1_8 : Rule :=
  ⟨"各级人民政府", "对林地实行总量控制，稳定和扩大林地面积", .duty⟩
theorem rule_62b6d113b4d1_8 (e : Evidence) :
    review check_62b6d113b4d1_8 e = finding check_62b6d113b4d1_8.role true ↔ e.sameCase = true ∧
    e.identity check_62b6d113b4d1_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62b6d113b4d1_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62b6d113b4d1_8.office check_62b6d113b4d1_8.remit = .yes :=
  seen_iff check_62b6d113b4d1_8 e
example : tests check_62b6d113b4d1_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十五条（节选）　县级以上人民政府应当建立珍贵、稀有、古老或者特大树木档案，设立保护标志。
机构身份与应办事项记录
-/
def check_62b6d113b4d1_15 : Rule :=
  ⟨"县级以上人民政府", "建立珍贵、稀有、古老或者特大树木档案，设立保护标志", .duty⟩
theorem rule_62b6d113b4d1_15 (e : Evidence) :
    review check_62b6d113b4d1_15 e = finding check_62b6d113b4d1_15.role true ↔ e.sameCase = true ∧
    e.identity check_62b6d113b4d1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62b6d113b4d1_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62b6d113b4d1_15.office check_62b6d113b4d1_15.remit = .yes :=
  seen_iff check_62b6d113b4d1_15 e
example : tests check_62b6d113b4d1_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二十一条（节选）　各级人民政府应当有计划地组织有关单位进行林区森林防火基础设施的建设。
机构身份与应办事项记录
-/
def check_62b6d113b4d1_21 : Rule :=
  ⟨"各级人民政府", "有计划地组织有关单位进行林区森林防火基础设施的建设", .duty⟩
theorem rule_62b6d113b4d1_21 (e : Evidence) :
    review check_62b6d113b4d1_21 e = finding check_62b6d113b4d1_21.role true ↔ e.sameCase = true ∧
    e.identity check_62b6d113b4d1_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62b6d113b4d1_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62b6d113b4d1_21.office check_62b6d113b4d1_21.remit = .yes :=
  seen_iff check_62b6d113b4d1_21 e
example : tests check_62b6d113b4d1_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二十二条（节选）　各级人民政府和林业主管部门应当推广改燃节材、改灶节柴等节省燃能技术或者材料，减少森林资源的消耗。
机构身份与应办事项记录
-/
def check_62b6d113b4d1_22 : Rule :=
  ⟨"各级人民政府和林业主管部门", "推广改燃节材、改灶节柴等节省燃能技术或者材料，减少森林资源的消耗", .duty⟩
theorem rule_62b6d113b4d1_22 (e : Evidence) :
    review check_62b6d113b4d1_22 e = finding check_62b6d113b4d1_22.role true ↔ e.sameCase = true ∧
    e.identity check_62b6d113b4d1_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62b6d113b4d1_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62b6d113b4d1_22.office check_62b6d113b4d1_22.remit = .yes :=
  seen_iff check_62b6d113b4d1_22 e
example : tests check_62b6d113b4d1_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十一条（节选）　林业、工商、税务等行政主管部门应当密切配合，做好木材市场的监督管理工作。
机构身份与应办事项记录
-/
def check_62b6d113b4d1_31 : Rule :=
  ⟨"林业、工商、税务等行政主管部门", "密切配合，做好木材市场的监督管理工作", .duty⟩
theorem rule_62b6d113b4d1_31 (e : Evidence) :
    review check_62b6d113b4d1_31 e = finding check_62b6d113b4d1_31.role true ↔ e.sameCase = true ∧
    e.identity check_62b6d113b4d1_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62b6d113b4d1_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62b6d113b4d1_31.office check_62b6d113b4d1_31.remit = .yes :=
  seen_iff check_62b6d113b4d1_31 e
example : tests check_62b6d113b4d1_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十二条（节选）　县级以上人民政府林业主管部门应当自收到申请之日起15日内作出是否许可的决定。
机构身份与应办事项记录
-/
def check_62b6d113b4d1_32 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "自收到申请之日起15日内作出是否许可的决定", .duty⟩
theorem rule_62b6d113b4d1_32 (e : Evidence) :
    review check_62b6d113b4d1_32 e = finding check_62b6d113b4d1_32.role true ↔ e.sameCase = true ∧
    e.identity check_62b6d113b4d1_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62b6d113b4d1_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62b6d113b4d1_32.office check_62b6d113b4d1_32.remit = .yes :=
  seen_iff check_62b6d113b4d1_32 e
example : tests check_62b6d113b4d1_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第二条（节选）　各级人民政府应当加强对残疾人事业工作的领导。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_2 : Rule :=
  ⟨"各级人民政府", "加强对残疾人事业工作的领导", .duty⟩
theorem rule_aabcd80cb4c1_2 (e : Evidence) :
    review check_aabcd80cb4c1_2 e = finding check_aabcd80cb4c1_2.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_2.office check_aabcd80cb4c1_2.remit = .yes :=
  seen_iff check_aabcd80cb4c1_2 e
example : tests check_aabcd80cb4c1_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三条（节选）　县级以上人民政府负责残疾人工作的机构，负责组织、协调、指导、督促有关部门做好残疾人事业的工作。
机构身份与职责记录
-/
def check_aabcd80cb4c1_3 : Rule :=
  ⟨"县级以上人民政府", "残疾人工作的机构，负责组织、协调、指导、督促有关部门做好残疾人事业的工作", .responsible⟩
theorem rule_aabcd80cb4c1_3 (e : Evidence) :
    review check_aabcd80cb4c1_3 e = finding check_aabcd80cb4c1_3.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_3.office check_aabcd80cb4c1_3.remit = .yes :=
  seen_iff check_aabcd80cb4c1_3 e
example : tests check_aabcd80cb4c1_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第五条（节选）　县级残疾人联合会应当按照国家规定的残疾标准和评定程序核发《中华人民共和国残疾人证》。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_5 : Rule :=
  ⟨"县级残疾人联合会", "按照国家规定的残疾标准和评定程序核发《中华人民共和国残疾人证》", .duty⟩
theorem rule_aabcd80cb4c1_5 (e : Evidence) :
    review check_aabcd80cb4c1_5 e = finding check_aabcd80cb4c1_5.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_5.office check_aabcd80cb4c1_5.remit = .yes :=
  seen_iff check_aabcd80cb4c1_5 e
example : tests check_aabcd80cb4c1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第七条（节选）　各级人民政府应当根据国家确定的康复重点项目和自治区规定的康复任务，制定本行政区域的实施计划，并采取相应措施，保证计划的实施。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_7 : Rule :=
  ⟨"各级人民政府", "根据国家确定的康复重点项目和自治区规定的康复任务，制定本行政区域的实施计划，并采取相应措施，保证计划的实施", .duty⟩
theorem rule_aabcd80cb4c1_7 (e : Evidence) :
    review check_aabcd80cb4c1_7 e = finding check_aabcd80cb4c1_7.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_7.office check_aabcd80cb4c1_7.remit = .yes :=
  seen_iff check_aabcd80cb4c1_7 e
example : tests check_aabcd80cb4c1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十二条（节选）　普通小学、初级中等学校不得以任何理由拒绝接收具有接受普通教育能力的残疾适龄儿童、少年入学。
机构身份与禁止事项记录
-/
def check_aabcd80cb4c1_12 : Rule :=
  ⟨"普通小学、初级中等学校", "以任何理由拒绝接收具有接受普通教育能力的残疾适龄儿童、少年入学", .prohibition⟩
theorem rule_aabcd80cb4c1_12 (e : Evidence) :
    review check_aabcd80cb4c1_12 e = finding check_aabcd80cb4c1_12.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_12.office check_aabcd80cb4c1_12.remit = .yes :=
  seen_iff check_aabcd80cb4c1_12 e
example : tests check_aabcd80cb4c1_12 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十四条（节选）　县级以上人民政府教育、人力资源和社会保障、工业和信息化、农业、商务等部门应当组织职业学校、职业教育培训机构，有计划地开展残疾人职业技术教育。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_14 : Rule :=
  ⟨"县级以上人民政府教育、人力资源和社会保障、工业和信息化、农业、商务等部门", "组织职业学校、职业教育培训机构，有计划地开展残疾人职业技术教育", .duty⟩
theorem rule_aabcd80cb4c1_14 (e : Evidence) :
    review check_aabcd80cb4c1_14 e = finding check_aabcd80cb4c1_14.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_14.office check_aabcd80cb4c1_14.remit = .yes :=
  seen_iff check_aabcd80cb4c1_14 e
example : tests check_aabcd80cb4c1_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十六条（节选）　县级以上人民政府应当设立特殊教育专项补助费，统筹安排教育费附加和地方教育附加，改善特殊教育学校和特殊教育班的办学条件，保障特殊教育学校和特殊教育班的正常运转和发展需要。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_16 : Rule :=
  ⟨"县级以上人民政府", "设立特殊教育专项补助费，统筹安排教育费附加和地方教育附加，改善特殊教育学校和特殊教育班的办学条件，保障特殊教育学校和特殊教育班的正常运转和发展需要", .duty⟩
theorem rule_aabcd80cb4c1_16 (e : Evidence) :
    review check_aabcd80cb4c1_16 e = finding check_aabcd80cb4c1_16.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_16.office check_aabcd80cb4c1_16.remit = .yes :=
  seen_iff check_aabcd80cb4c1_16 e
example : tests check_aabcd80cb4c1_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十八条（节选）　各级人民政府应当保障残疾人劳动就业的权利，为残疾人就业创造条件，对具有一定劳动能力的残疾人给予集中安排就业或者分散安排就业。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_18 : Rule :=
  ⟨"各级人民政府", "保障残疾人劳动就业的权利，为残疾人就业创造条件，对具有一定劳动能力的残疾人给予集中安排就业或者分散安排就业", .duty⟩
theorem rule_aabcd80cb4c1_18 (e : Evidence) :
    review check_aabcd80cb4c1_18 e = finding check_aabcd80cb4c1_18.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_18.office check_aabcd80cb4c1_18.remit = .yes :=
  seen_iff check_aabcd80cb4c1_18 e
example : tests check_aabcd80cb4c1_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十九条（节选）　各级人民政府和有关部门应当开发适合残疾人特点的公益性岗位，按照合理、就近、便利的原则安置残疾人就业。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_19 : Rule :=
  ⟨"各级人民政府和有关部门", "开发适合残疾人特点的公益性岗位，按照合理、就近、便利的原则安置残疾人就业", .duty⟩
theorem rule_aabcd80cb4c1_19 (e : Evidence) :
    review check_aabcd80cb4c1_19 e = finding check_aabcd80cb4c1_19.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_19.office check_aabcd80cb4c1_19.remit = .yes :=
  seen_iff check_aabcd80cb4c1_19 e
example : tests check_aabcd80cb4c1_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第二十二条（节选）　各级人民政府和有关部门应当创造条件丰富残疾人精神文化生活，鼓励和帮助残疾人参加各种文化、体育、娱乐活动。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_22 : Rule :=
  ⟨"各级人民政府和有关部门", "创造条件丰富残疾人精神文化生活，鼓励和帮助残疾人参加各种文化、体育、娱乐活动", .duty⟩
theorem rule_aabcd80cb4c1_22 (e : Evidence) :
    review check_aabcd80cb4c1_22 e = finding check_aabcd80cb4c1_22.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_22.office check_aabcd80cb4c1_22.remit = .yes :=
  seen_iff check_aabcd80cb4c1_22 e
example : tests check_aabcd80cb4c1_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第二十五条（节选）　各级人民政府和有关部门应当将贫困残疾人列为重点扶贫对象，在扶贫资金和物资上给予优先安排和照顾。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_25 : Rule :=
  ⟨"各级人民政府和有关部门", "将贫困残疾人列为重点扶贫对象，在扶贫资金和物资上给予优先安排和照顾", .duty⟩
theorem rule_aabcd80cb4c1_25 (e : Evidence) :
    review check_aabcd80cb4c1_25 e = finding check_aabcd80cb4c1_25.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_25.office check_aabcd80cb4c1_25.remit = .yes :=
  seen_iff check_aabcd80cb4c1_25 e
example : tests check_aabcd80cb4c1_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十二条（节选）　各级人民政府应当对建立残疾人康复机构、特殊教育学校、残疾人活动场所、福利院、敬老院和兴办福利性企业事业单位以及其他发展残疾人事业所需用地给予优先安排，在立项、规划、建设经费等方面给予扶持，并按公益性用地减免配套管理费。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_32 : Rule :=
  ⟨"各级人民政府", "对建立残疾人康复机构、特殊教育学校、残疾人活动场所、福利院、敬老院和兴办福利性企业事业单位以及其他发展残疾人事业所需用地给予优先安排，在立项、规划、建设经费等方面给予扶持，并按公益性用地减免配套管理费", .duty⟩
theorem rule_aabcd80cb4c1_32 (e : Evidence) :
    review check_aabcd80cb4c1_32 e = finding check_aabcd80cb4c1_32.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_32.office check_aabcd80cb4c1_32.remit = .yes :=
  seen_iff check_aabcd80cb4c1_32 e
example : tests check_aabcd80cb4c1_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十四条（节选）　各级人民政府和有关部门应当为残疾人平等参与社会生活创造无障碍环境，对无障碍环境建设进行统筹规划，采取措施逐步完善无障碍设施，加强无障碍设施的日常维护和管理。
机构身份与应办事项记录
-/
def check_aabcd80cb4c1_34 : Rule :=
  ⟨"各级人民政府和有关部门", "为残疾人平等参与社会生活创造无障碍环境，对无障碍环境建设进行统筹规划，采取措施逐步完善无障碍设施，加强无障碍设施的日常维护和管理", .duty⟩
theorem rule_aabcd80cb4c1_34 (e : Evidence) :
    review check_aabcd80cb4c1_34 e = finding check_aabcd80cb4c1_34.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_34.office check_aabcd80cb4c1_34.remit = .yes :=
  seen_iff check_aabcd80cb4c1_34 e
example : tests check_aabcd80cb4c1_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第二条（节选）　县级以上人民政府应当加强对水土保持工作的统一领导，建立和完善水土保持协调机制。
机构身份与应办事项记录
-/
def check_02fabbaf05f7_2 : Rule :=
  ⟨"县级以上人民政府", "加强对水土保持工作的统一领导，建立和完善水土保持协调机制", .duty⟩
theorem rule_02fabbaf05f7_2 (e : Evidence) :
    review check_02fabbaf05f7_2 e = finding check_02fabbaf05f7_2.role true ↔ e.sameCase = true ∧
    e.identity check_02fabbaf05f7_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_02fabbaf05f7_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_02fabbaf05f7_2.office check_02fabbaf05f7_2.remit = .yes :=
  seen_iff check_02fabbaf05f7_2 e
example : tests check_02fabbaf05f7_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第三条（节选）　县级以上人民政府水行政主管部门主管本行政区域的水土保持工作。
机构身份与职责记录
-/
def check_02fabbaf05f7_3 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "本行政区域的水土保持工作", .responsible⟩
theorem rule_02fabbaf05f7_3 (e : Evidence) :
    review check_02fabbaf05f7_3 e = finding check_02fabbaf05f7_3.role true ↔ e.sameCase = true ∧
    e.identity check_02fabbaf05f7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_02fabbaf05f7_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_02fabbaf05f7_3.office check_02fabbaf05f7_3.remit = .yes :=
  seen_iff check_02fabbaf05f7_3 e
example : tests check_02fabbaf05f7_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第八条（节选）　各级人民政府应当加强对取土、挖砂、采石等活动的管理，统筹规划取土、挖砂、采石地点，规范取土、挖砂、采石等行为，预防和减轻水土流失。
机构身份与应办事项记录
-/
def check_02fabbaf05f7_8 : Rule :=
  ⟨"各级人民政府", "加强对取土、挖砂、采石等活动的管理，统筹规划取土、挖砂、采石地点，规范取土、挖砂、采石等行为，预防和减轻水土流失", .duty⟩
theorem rule_02fabbaf05f7_8 (e : Evidence) :
    review check_02fabbaf05f7_8 e = finding check_02fabbaf05f7_8.role true ↔ e.sameCase = true ∧
    e.identity check_02fabbaf05f7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_02fabbaf05f7_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_02fabbaf05f7_8.office check_02fabbaf05f7_8.remit = .yes :=
  seen_iff check_02fabbaf05f7_8 e
example : tests check_02fabbaf05f7_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十五条（节选）　各级人民政府及其有关部门和单位应当加强污水处理设施建设。
机构身份与应办事项记录
-/
def check_1082d7ebd9a5_15 : Rule :=
  ⟨"各级人民政府及其有关部门和单位", "加强污水处理设施建设", .duty⟩
theorem rule_1082d7ebd9a5_15 (e : Evidence) :
    review check_1082d7ebd9a5_15 e = finding check_1082d7ebd9a5_15.role true ↔ e.sameCase = true ∧
    e.identity check_1082d7ebd9a5_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1082d7ebd9a5_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1082d7ebd9a5_15.office check_1082d7ebd9a5_15.remit = .yes :=
  seen_iff check_1082d7ebd9a5_15 e
example : tests check_1082d7ebd9a5_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第二十九条（节选）　县级以上人民政府应当加强节约用水工作，建立健全节约用水管理制度，全面推进节水措施。
机构身份与应办事项记录
-/
def check_1082d7ebd9a5_29 : Rule :=
  ⟨"县级以上人民政府", "加强节约用水工作，建立健全节约用水管理制度，全面推进节水措施", .duty⟩
theorem rule_1082d7ebd9a5_29 (e : Evidence) :
    review check_1082d7ebd9a5_29 e = finding check_1082d7ebd9a5_29.role true ↔ e.sameCase = true ∧
    e.identity check_1082d7ebd9a5_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1082d7ebd9a5_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1082d7ebd9a5_29.office check_1082d7ebd9a5_29.remit = .yes :=
  seen_iff check_1082d7ebd9a5_29 e
example : tests check_1082d7ebd9a5_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三条（节选）　县级以上人民政府应当把渔业生产纳入国民经济和社会发展规划，加强水域、滩涂的统一规划和综合利用，增加投入，加强渔业科学技术研究，提高渔业科技水平，保护渔业生态环境，促进渔业生产的可持续发展。
机构身份与应办事项记录
-/
def check_c58b2087891c_3 : Rule :=
  ⟨"县级以上人民政府", "把渔业生产纳入国民经济和社会发展规划，加强水域、滩涂的统一规划和综合利用，增加投入，加强渔业科学技术研究，提高渔业科技水平，保护渔业生态环境，促进渔业生产的可持续发展", .duty⟩
theorem rule_c58b2087891c_3 (e : Evidence) :
    review check_c58b2087891c_3 e = finding check_c58b2087891c_3.role true ↔ e.sameCase = true ∧
    e.identity check_c58b2087891c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c58b2087891c_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c58b2087891c_3.office check_c58b2087891c_3.remit = .yes :=
  seen_iff check_c58b2087891c_3 e
example : tests check_c58b2087891c_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第四条（节选）　县级以上人民政府渔业行政主管部门主管本行政区域内的渔业工作。
机构身份与职责记录
-/
def check_c58b2087891c_4 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门", "本行政区域内的渔业工作", .responsible⟩
theorem rule_c58b2087891c_4 (e : Evidence) :
    review check_c58b2087891c_4 e = finding check_c58b2087891c_4.role true ↔ e.sameCase = true ∧
    e.identity check_c58b2087891c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c58b2087891c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c58b2087891c_4.office check_c58b2087891c_4.remit = .yes :=
  seen_iff check_c58b2087891c_4 e
example : tests check_c58b2087891c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第八条（节选）　县级以上人民政府渔业行政主管部门应当会同发展改革、交通运输、环境保护、水利、国土资源、海事、住房和城乡建设、旅游、林业等有关部门，根据生态环境状况和自然承载能力，编制本行政区域内水域、滩涂养殖规划，合理确定养殖种类、容量、方式等，报同级人民政府批准后公布实施。
机构身份与应办事项记录
-/
def check_c58b2087891c_8 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门", "会同发展改革、交通运输、环境保护、水利、国土资源、海事、住房和城乡建设、旅游、林业等有关部门，根据生态环境状况和自然承载能力，编制本行政区域内水域、滩涂养殖规划，合理确定养殖种类、容量、方式等，报同级人民政府批准后公布实施", .duty⟩
theorem rule_c58b2087891c_8 (e : Evidence) :
    review check_c58b2087891c_8 e = finding check_c58b2087891c_8.role true ↔ e.sameCase = true ∧
    e.identity check_c58b2087891c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c58b2087891c_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c58b2087891c_8.office check_c58b2087891c_8.remit = .yes :=
  seen_iff check_c58b2087891c_8 e
example : tests check_c58b2087891c_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十三条（节选）　渔业行政主管部门和交通运输部门航道管理机构应当为明显标志的设立提供服务。
机构身份与应办事项记录
-/
def check_c58b2087891c_13 : Rule :=
  ⟨"渔业行政主管部门和交通运输部门航道管理机构", "为明显标志的设立提供服务", .duty⟩
theorem rule_c58b2087891c_13 (e : Evidence) :
    review check_c58b2087891c_13 e = finding check_c58b2087891c_13.role true ↔ e.sameCase = true ∧
    e.identity check_c58b2087891c_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c58b2087891c_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c58b2087891c_13.office check_c58b2087891c_13.remit = .yes :=
  seen_iff check_c58b2087891c_13 e
example : tests check_c58b2087891c_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十九条（节选）　各级人民政府应当鼓励外海和远洋捕捞业的发展，在资金、物资、技术等方面给予扶持。
机构身份与应办事项记录
-/
def check_c58b2087891c_19 : Rule :=
  ⟨"各级人民政府", "鼓励外海和远洋捕捞业的发展，在资金、物资、技术等方面给予扶持", .duty⟩
theorem rule_c58b2087891c_19 (e : Evidence) :
    review check_c58b2087891c_19 e = finding check_c58b2087891c_19.role true ↔ e.sameCase = true ∧
    e.identity check_c58b2087891c_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c58b2087891c_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c58b2087891c_19.office check_c58b2087891c_19.remit = .yes :=
  seen_iff check_c58b2087891c_19 e
example : tests check_c58b2087891c_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二十条（节选）　县级以上人民政府渔业行政主管部门应当组织渔政、科研、生产单位进行经常性的渔业资源调查和资源变动评估，做好主要渔场的渔汛、渔情预报，提出管理和保护资源的措施，实行科学捕捞。
机构身份与应办事项记录
-/
def check_c58b2087891c_20 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门", "组织渔政、科研、生产单位进行经常性的渔业资源调查和资源变动评估，做好主要渔场的渔汛、渔情预报，提出管理和保护资源的措施，实行科学捕捞", .duty⟩
theorem rule_c58b2087891c_20 (e : Evidence) :
    review check_c58b2087891c_20 e = finding check_c58b2087891c_20.role true ↔ e.sameCase = true ∧
    e.identity check_c58b2087891c_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c58b2087891c_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c58b2087891c_20.office check_c58b2087891c_20.remit = .yes :=
  seen_iff check_c58b2087891c_20 e
example : tests check_c58b2087891c_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当将红十字志愿服务纳入当地志愿服务工作整体规划，为红十字志愿服务活动提供必要保障，支持各类组织和个人参与红十字志愿服务活动。
机构身份与应办事项记录
-/
def check_bedbd3cbe742_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "将红十字志愿服务纳入当地志愿服务工作整体规划，为红十字志愿服务活动提供必要保障，支持各类组织和个人参与红十字志愿服务活动", .duty⟩
theorem rule_bedbd3cbe742_11 (e : Evidence) :
    review check_bedbd3cbe742_11 e = finding check_bedbd3cbe742_11.role true ↔ e.sameCase = true ∧
    e.identity check_bedbd3cbe742_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bedbd3cbe742_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bedbd3cbe742_11.office check_bedbd3cbe742_11.remit = .yes :=
  seen_iff check_bedbd3cbe742_11 e
example : tests check_bedbd3cbe742_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十八条（节选）　县级以上人民政府应当将红十字会的信息化建设工作纳入本级政务信息化建设规划，推动数字红十字会建设。
机构身份与应办事项记录
-/
def check_bedbd3cbe742_18 : Rule :=
  ⟨"县级以上人民政府", "将红十字会的信息化建设工作纳入本级政务信息化建设规划，推动数字红十字会建设", .duty⟩
theorem rule_bedbd3cbe742_18 (e : Evidence) :
    review check_bedbd3cbe742_18 e = finding check_bedbd3cbe742_18.role true ↔ e.sameCase = true ∧
    e.identity check_bedbd3cbe742_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bedbd3cbe742_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bedbd3cbe742_18.office check_bedbd3cbe742_18.remit = .yes :=
  seen_iff check_bedbd3cbe742_18 e
example : tests check_bedbd3cbe742_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第二十三条（节选）　机关、企业事业单位应当支持红十字会开展公益宣传活动。
机构身份与应办事项记录
-/
def check_bedbd3cbe742_23 : Rule :=
  ⟨"机关、企业事业单位", "支持红十字会开展公益宣传活动", .duty⟩
theorem rule_bedbd3cbe742_23 (e : Evidence) :
    review check_bedbd3cbe742_23 e = finding check_bedbd3cbe742_23.role true ↔ e.sameCase = true ∧
    e.identity check_bedbd3cbe742_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bedbd3cbe742_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bedbd3cbe742_23.office check_bedbd3cbe742_23.remit = .yes :=
  seen_iff check_bedbd3cbe742_23 e
example : tests check_bedbd3cbe742_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五条（节选）　县级以上人民政府及其有关部门应当在全社会开展人口老龄化国情、区情教育，老龄政策和法律法规教育，引导全社会增强尊重、关心、帮助老年人的关爱意识，引导老年人树立自尊、自立、自强的自爱意识。
机构身份与应办事项记录
-/
def check_d3d3cafba063_5 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "在全社会开展人口老龄化国情、区情教育，老龄政策和法律法规教育，引导全社会增强尊重、关心、帮助老年人的关爱意识，引导老年人树立自尊、自立、自强的自爱意识", .duty⟩
theorem rule_d3d3cafba063_5 (e : Evidence) :
    review check_d3d3cafba063_5 e = finding check_d3d3cafba063_5.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_5.office check_d3d3cafba063_5.remit = .yes :=
  seen_iff check_d3d3cafba063_5 e
example : tests check_d3d3cafba063_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第七条（节选）　各级人民政府应当依法保障老年人享有的人身、财产等权益，从国家和社会获得物质帮助的权利，享受社会服务和社会优待的权利，参与社会发展和共享发展成果的权利。
机构身份与应办事项记录
-/
def check_d3d3cafba063_7 : Rule :=
  ⟨"各级人民政府", "依法保障老年人享有的人身、财产等权益，从国家和社会获得物质帮助的权利，享受社会服务和社会优待的权利，参与社会发展和共享发展成果的权利", .duty⟩
theorem rule_d3d3cafba063_7 (e : Evidence) :
    review check_d3d3cafba063_7 e = finding check_d3d3cafba063_7.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_7.office check_d3d3cafba063_7.remit = .yes :=
  seen_iff check_d3d3cafba063_7 e
example : tests check_d3d3cafba063_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十六条（节选）　县级以上人民政府应当按照国家规定，逐步完善公平、统一、规范的老年人社会保险、社会福利、社会救助等社会保障制度，并根据经济社会发展、职工平均工资增长、物价上涨以及老年人生活需求等情况适时调整，逐步提高老年人社会保障水平。
机构身份与应办事项记录
-/
def check_d3d3cafba063_16 : Rule :=
  ⟨"县级以上人民政府", "按照国家规定，逐步完善公平、统一、规范的老年人社会保险、社会福利、社会救助等社会保障制度，并根据经济社会发展、职工平均工资增长、物价上涨以及老年人生活需求等情况适时调整，逐步提高老年人社会保障水平", .duty⟩
theorem rule_d3d3cafba063_16 (e : Evidence) :
    review check_d3d3cafba063_16 e = finding check_d3d3cafba063_16.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_16.office check_d3d3cafba063_16.remit = .yes :=
  seen_iff check_d3d3cafba063_16 e
example : tests check_d3d3cafba063_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十九条（节选）　县级以上人民政府应当逐步建立老年人长期护理保障制度，对生活长期不能自理、经济困难的老年人，根据其失能程度等情况给予不同标准的护理补贴，或者为其购买护理服务。
机构身份与应办事项记录
-/
def check_d3d3cafba063_19 : Rule :=
  ⟨"县级以上人民政府", "逐步建立老年人长期护理保障制度，对生活长期不能自理、经济困难的老年人，根据其失能程度等情况给予不同标准的护理补贴，或者为其购买护理服务", .duty⟩
theorem rule_d3d3cafba063_19 (e : Evidence) :
    review check_d3d3cafba063_19 e = finding check_d3d3cafba063_19.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_19.office check_d3d3cafba063_19.remit = .yes :=
  seen_iff check_d3d3cafba063_19 e
example : tests check_d3d3cafba063_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二十一条（节选）　县级以上人民政府应当采取措施改善老年人住房条件。
机构身份与应办事项记录
-/
def check_d3d3cafba063_21 : Rule :=
  ⟨"县级以上人民政府", "采取措施改善老年人住房条件", .duty⟩
theorem rule_d3d3cafba063_21 (e : Evidence) :
    review check_d3d3cafba063_21 e = finding check_d3d3cafba063_21.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_21.office check_d3d3cafba063_21.remit = .yes :=
  seen_iff check_d3d3cafba063_21 e
example : tests check_d3d3cafba063_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二十五条（节选）　县级以上人民政府应当在制定城市总体规划、控制性详细规划时，统筹规划发展城市养老服务设施，按照国家和自治区有关规定标准，分区分级规划设置养老服务设施。
机构身份与应办事项记录
-/
def check_d3d3cafba063_25 : Rule :=
  ⟨"县级以上人民政府", "在制定城市总体规划、控制性详细规划时，统筹规划发展城市养老服务设施，按照国家和自治区有关规定标准，分区分级规划设置养老服务设施", .duty⟩
theorem rule_d3d3cafba063_25 (e : Evidence) :
    review check_d3d3cafba063_25 e = finding check_d3d3cafba063_25.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_25.office check_d3d3cafba063_25.remit = .yes :=
  seen_iff check_d3d3cafba063_25 e
example : tests check_d3d3cafba063_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二十六条（节选）　公共养老服务设施管理机构应当按照国家规定的标准，配置和更新必需的服务内容和设施，加强公共养老服务设施经常性维护管理工作，保障公共养老服务设施的正常使用和运转。
机构身份与应办事项记录
-/
def check_d3d3cafba063_26 : Rule :=
  ⟨"公共养老服务设施管理机构", "按照国家规定的标准，配置和更新必需的服务内容和设施，加强公共养老服务设施经常性维护管理工作，保障公共养老服务设施的正常使用和运转", .duty⟩
theorem rule_d3d3cafba063_26 (e : Evidence) :
    review check_d3d3cafba063_26 e = finding check_d3d3cafba063_26.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_26.office check_d3d3cafba063_26.remit = .yes :=
  seen_iff check_d3d3cafba063_26 e
example : tests check_d3d3cafba063_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二十七条（节选）　县级以上人民政府民政部门应当建立养老机构分类管理和养老服务评估制度。
机构身份与应办事项记录
-/
def check_d3d3cafba063_27 : Rule :=
  ⟨"县级以上人民政府民政部门", "建立养老机构分类管理和养老服务评估制度", .duty⟩
theorem rule_d3d3cafba063_27 (e : Evidence) :
    review check_d3d3cafba063_27 e = finding check_d3d3cafba063_27.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_27.office check_d3d3cafba063_27.remit = .yes :=
  seen_iff check_d3d3cafba063_27 e
example : tests check_d3d3cafba063_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二十八条（节选）　县级以上人民政府民政、财政等有关部门应当加强对政府养老设施、养老服务投入资金的监督管理。
机构身份与应办事项记录
-/
def check_d3d3cafba063_28 : Rule :=
  ⟨"县级以上人民政府民政、财政等有关部门", "加强对政府养老设施、养老服务投入资金的监督管理", .duty⟩
theorem rule_d3d3cafba063_28 (e : Evidence) :
    review check_d3d3cafba063_28 e = finding check_d3d3cafba063_28.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_28.office check_d3d3cafba063_28.remit = .yes :=
  seen_iff check_d3d3cafba063_28 e
example : tests check_d3d3cafba063_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二十九条（节选）　县级以上人民政府应当对符合条件的农村和社区养老服务设施给予运营补贴，并根据经济社会状况适时调整。
机构身份与应办事项记录
-/
def check_d3d3cafba063_29 : Rule :=
  ⟨"县级以上人民政府", "对符合条件的农村和社区养老服务设施给予运营补贴，并根据经济社会状况适时调整", .duty⟩
theorem rule_d3d3cafba063_29 (e : Evidence) :
    review check_d3d3cafba063_29 e = finding check_d3d3cafba063_29.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_29.office check_d3d3cafba063_29.remit = .yes :=
  seen_iff check_d3d3cafba063_29 e
example : tests check_d3d3cafba063_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十四条（节选）　县级以上人民政府应当鼓励和支持农村、社区养老机构对孤寡、失能等特殊老年人提供托养、助餐等日间照料服务。
机构身份与应办事项记录
-/
def check_d3d3cafba063_34 : Rule :=
  ⟨"县级以上人民政府", "鼓励和支持农村、社区养老机构对孤寡、失能等特殊老年人提供托养、助餐等日间照料服务", .duty⟩
theorem rule_d3d3cafba063_34 (e : Evidence) :
    review check_d3d3cafba063_34 e = finding check_d3d3cafba063_34.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_34.office check_d3d3cafba063_34.remit = .yes :=
  seen_iff check_d3d3cafba063_34 e
example : tests check_d3d3cafba063_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十五条（节选）　县级以上人民政府民政等有关部门应当加强对社区养老服务机构以及其他相关组织的管理和服务。
机构身份与应办事项记录
-/
def check_d3d3cafba063_35 : Rule :=
  ⟨"县级以上人民政府民政等有关部门", "加强对社区养老服务机构以及其他相关组织的管理和服务", .duty⟩
theorem rule_d3d3cafba063_35 (e : Evidence) :
    review check_d3d3cafba063_35 e = finding check_d3d3cafba063_35.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_35.office check_d3d3cafba063_35.remit = .yes :=
  seen_iff check_d3d3cafba063_35 e
example : tests check_d3d3cafba063_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十七条（节选）　县级以上人民政府民政、教育等有关部门应当建立健全为老年人志愿服务工作机制。
机构身份与应办事项记录
-/
def check_d3d3cafba063_37 : Rule :=
  ⟨"县级以上人民政府民政、教育等有关部门", "建立健全为老年人志愿服务工作机制", .duty⟩
theorem rule_d3d3cafba063_37 (e : Evidence) :
    review check_d3d3cafba063_37 e = finding check_d3d3cafba063_37.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_37.office check_d3d3cafba063_37.remit = .yes :=
  seen_iff check_d3d3cafba063_37 e
example : tests check_d3d3cafba063_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十九条（节选）　县级以上人民政府应当根据当地经济社会发展情况和老年人的特殊需要，不断完善老年优待政策，逐步提高优待水平。
机构身份与应办事项记录
-/
def check_d3d3cafba063_39 : Rule :=
  ⟨"县级以上人民政府", "根据当地经济社会发展情况和老年人的特殊需要，不断完善老年优待政策，逐步提高优待水平", .duty⟩
theorem rule_d3d3cafba063_39 (e : Evidence) :
    review check_d3d3cafba063_39 e = finding check_d3d3cafba063_39.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_39.office check_d3d3cafba063_39.remit = .yes :=
  seen_iff check_d3d3cafba063_39 e
example : tests check_d3d3cafba063_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四十二条（节选）　县级以上人民政府应当根据实际情况制定具体的优惠办法，对实行老年优待的公交企业给予相应经济补偿。
机构身份与应办事项记录
-/
def check_d3d3cafba063_42 : Rule :=
  ⟨"县级以上人民政府", "根据实际情况制定具体的优惠办法，对实行老年优待的公交企业给予相应经济补偿", .duty⟩
theorem rule_d3d3cafba063_42 (e : Evidence) :
    review check_d3d3cafba063_42 e = finding check_d3d3cafba063_42.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_42.office check_d3d3cafba063_42.remit = .yes :=
  seen_iff check_d3d3cafba063_42 e
example : tests check_d3d3cafba063_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四十五条（节选）　县级以上人民政府司法行政部门应当健全完善法律服务和法律援助体系，鼓励律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构为经济困难的老年人提供免费或者优惠服务，为重病、重残造成行动不便的老年人提供上门服务。
机构身份与应办事项记录
-/
def check_d3d3cafba063_45 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "健全完善法律服务和法律援助体系，鼓励律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构为经济困难的老年人提供免费或者优惠服务，为重病、重残造成行动不便的老年人提供上门服务", .duty⟩
theorem rule_d3d3cafba063_45 (e : Evidence) :
    review check_d3d3cafba063_45 e = finding check_d3d3cafba063_45.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_45.office check_d3d3cafba063_45.remit = .yes :=
  seen_iff check_d3d3cafba063_45 e
example : tests check_d3d3cafba063_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四十八条（节选）　县级以上人民政府应当适应老龄化社会的需求，为老年人提供安全、便利和舒适的宜居环境，按照国家和自治区相关标准，推进宜居社区建设。
机构身份与应办事项记录
-/
def check_d3d3cafba063_48 : Rule :=
  ⟨"县级以上人民政府", "适应老龄化社会的需求，为老年人提供安全、便利和舒适的宜居环境，按照国家和自治区相关标准，推进宜居社区建设", .duty⟩
theorem rule_d3d3cafba063_48 (e : Evidence) :
    review check_d3d3cafba063_48 e = finding check_d3d3cafba063_48.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_48.office check_d3d3cafba063_48.remit = .yes :=
  seen_iff check_d3d3cafba063_48 e
example : tests check_d3d3cafba063_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十二条（节选）　县级以上人民政府及其发展改革等有关部门应当完善老年人参与社会发展的政策，鼓励和引导老年人和老年人组织在化解社会矛盾、维护社会稳定、促进社会发展等方面发挥作用，为老年人参与社会发展创造条件。
机构身份与应办事项记录
-/
def check_d3d3cafba063_52 : Rule :=
  ⟨"县级以上人民政府及其发展改革等有关部门", "完善老年人参与社会发展的政策，鼓励和引导老年人和老年人组织在化解社会矛盾、维护社会稳定、促进社会发展等方面发挥作用，为老年人参与社会发展创造条件", .duty⟩
theorem rule_d3d3cafba063_52 (e : Evidence) :
    review check_d3d3cafba063_52 e = finding check_d3d3cafba063_52.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_52.office check_d3d3cafba063_52.remit = .yes :=
  seen_iff check_d3d3cafba063_52 e
example : tests check_d3d3cafba063_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十三条（节选）　县级以上人民政府及其人力资源社会保障等有关部门应当加强老年人力资源开发，建立老年人专业人才库，鼓励老年人发挥专业知识技能，从事力所能及的社会活动。
机构身份与应办事项记录
-/
def check_d3d3cafba063_53 : Rule :=
  ⟨"县级以上人民政府及其人力资源社会保障等有关部门", "加强老年人力资源开发，建立老年人专业人才库，鼓励老年人发挥专业知识技能，从事力所能及的社会活动", .duty⟩
theorem rule_d3d3cafba063_53 (e : Evidence) :
    review check_d3d3cafba063_53 e = finding check_d3d3cafba063_53.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_53.office check_d3d3cafba063_53.remit = .yes :=
  seen_iff check_d3d3cafba063_53 e
example : tests check_d3d3cafba063_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十五条（节选）　县级以上人民政府应当加大对老年教育的投入，发展老年教育。
机构身份与应办事项记录
-/
def check_d3d3cafba063_55 : Rule :=
  ⟨"县级以上人民政府", "加大对老年教育的投入，发展老年教育", .duty⟩
theorem rule_d3d3cafba063_55 (e : Evidence) :
    review check_d3d3cafba063_55 e = finding check_d3d3cafba063_55.role true ↔ e.sameCase = true ∧
    e.identity check_d3d3cafba063_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d3cafba063_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d3cafba063_55.office check_d3d3cafba063_55.remit = .yes :=
  seen_iff check_d3d3cafba063_55 e
example : tests check_d3d3cafba063_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第四条（节选）　县级以上人民政府应当每年向上一级人民政府报告节能目标完成情况和节能措施落实情况，并向本级人民代表大会或者其常务委员会报告节能工作。
机构身份与应办事项记录
-/
def check_42a2ead5104d_4 : Rule :=
  ⟨"县级以上人民政府", "每年向上一级人民政府报告节能目标完成情况和节能措施落实情况，并向本级人民代表大会或者其常务委员会报告节能工作", .duty⟩
theorem rule_42a2ead5104d_4 (e : Evidence) :
    review check_42a2ead5104d_4 e = finding check_42a2ead5104d_4.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_4.office check_42a2ead5104d_4.remit = .yes :=
  seen_iff check_42a2ead5104d_4 e
example : tests check_42a2ead5104d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第五条（节选）　县级以上人民政府应当将节能工作纳入国民经济和社会发展规划，加强对节能工作的领导，部署、协调、监督、检查、推动节能工作。
机构身份与应办事项记录
-/
def check_42a2ead5104d_5 : Rule :=
  ⟨"县级以上人民政府", "将节能工作纳入国民经济和社会发展规划，加强对节能工作的领导，部署、协调、监督、检查、推动节能工作", .duty⟩
theorem rule_42a2ead5104d_5 (e : Evidence) :
    review check_42a2ead5104d_5 e = finding check_42a2ead5104d_5.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_5.office check_42a2ead5104d_5.remit = .yes :=
  seen_iff check_42a2ead5104d_5 e
example : tests check_42a2ead5104d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当加强节能宣传教育，将节能知识纳入国民教育和培训体系，普及节能科学知识，增强全民节能意识。
机构身份与应办事项记录
-/
def check_42a2ead5104d_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强节能宣传教育，将节能知识纳入国民教育和培训体系，普及节能科学知识，增强全民节能意识", .duty⟩
theorem rule_42a2ead5104d_6 (e : Evidence) :
    review check_42a2ead5104d_6 e = finding check_42a2ead5104d_6.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_6.office check_42a2ead5104d_6.remit = .yes :=
  seen_iff check_42a2ead5104d_6 e
example : tests check_42a2ead5104d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第十三条（节选）　重点用能单位应当按照国家和自治区的规定，每年分别向发展和改革部门、本行业节能监督管理部门报送上年度的能源利用状况报告。
机构身份与应办事项记录
-/
def check_42a2ead5104d_13 : Rule :=
  ⟨"重点用能单位", "按照国家和自治区的规定，每年分别向发展和改革部门、本行业节能监督管理部门报送上年度的能源利用状况报告", .duty⟩
theorem rule_42a2ead5104d_13 (e : Evidence) :
    review check_42a2ead5104d_13 e = finding check_42a2ead5104d_13.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_13.office check_42a2ead5104d_13.remit = .yes :=
  seen_iff check_42a2ead5104d_13 e
example : tests check_42a2ead5104d_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第十四条（节选）　县级以上人民政府各节能监督管理部门应当对重点用能单位报送的能源利用状况报告进行审查。
机构身份与应办事项记录
-/
def check_42a2ead5104d_14 : Rule :=
  ⟨"县级以上人民政府各节能监督管理部门", "对重点用能单位报送的能源利用状况报告进行审查", .duty⟩
theorem rule_42a2ead5104d_14 (e : Evidence) :
    review check_42a2ead5104d_14 e = finding check_42a2ead5104d_14.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_14.office check_42a2ead5104d_14.remit = .yes :=
  seen_iff check_42a2ead5104d_14 e
example : tests check_42a2ead5104d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第十六条（节选）　重点用能单位应当每年安排一定的资金，用于节能技术开发与改造。
机构身份与应办事项记录
-/
def check_42a2ead5104d_16 : Rule :=
  ⟨"重点用能单位", "每年安排一定的资金，用于节能技术开发与改造", .duty⟩
theorem rule_42a2ead5104d_16 (e : Evidence) :
    review check_42a2ead5104d_16 e = finding check_42a2ead5104d_16.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_16.office check_42a2ead5104d_16.remit = .yes :=
  seen_iff check_42a2ead5104d_16 e
example : tests check_42a2ead5104d_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第十七条（节选）　县级以上人民政府工业和信息化主管部门应当推动工业节能技术改造，特别是制糖、造纸、电力、石油加工、化工、建材、冶金、有色金属等主要耗能行业的节能技术改造，提升行业能源利用效率，降低能耗，推进有利于节能的行业结构调整，优化用能结构。
机构身份与应办事项记录
-/
def check_42a2ead5104d_17 : Rule :=
  ⟨"县级以上人民政府工业和信息化主管部门", "推动工业节能技术改造，特别是制糖、造纸、电力、石油加工、化工、建材、冶金、有色金属等主要耗能行业的节能技术改造，提升行业能源利用效率，降低能耗，推进有利于节能的行业结构调整，优化用能结构", .duty⟩
theorem rule_42a2ead5104d_17 (e : Evidence) :
    review check_42a2ead5104d_17 e = finding check_42a2ead5104d_17.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_17.office check_42a2ead5104d_17.remit = .yes :=
  seen_iff check_42a2ead5104d_17 e
example : tests check_42a2ead5104d_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第十八条（节选）　建筑工程的建设、设计、施工和监理单位应当遵守建筑节能标准。
机构身份与应办事项记录
-/
def check_42a2ead5104d_18 : Rule :=
  ⟨"建筑工程的建设、设计、施工和监理单位", "遵守建筑节能标准", .duty⟩
theorem rule_42a2ead5104d_18 (e : Evidence) :
    review check_42a2ead5104d_18 e = finding check_42a2ead5104d_18.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_18.office check_42a2ead5104d_18.remit = .yes :=
  seen_iff check_42a2ead5104d_18 e
example : tests check_42a2ead5104d_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第十九条（节选）　县级以上人民政府应当加大对公共交通的投入，优先发展城市公共交通，降低公共交通出行费用，鼓励城市居民选乘公共交通工具出行，减少交通能源消耗。
机构身份与应办事项记录
-/
def check_42a2ead5104d_19 : Rule :=
  ⟨"县级以上人民政府", "加大对公共交通的投入，优先发展城市公共交通，降低公共交通出行费用，鼓励城市居民选乘公共交通工具出行，减少交通能源消耗", .duty⟩
theorem rule_42a2ead5104d_19 (e : Evidence) :
    review check_42a2ead5104d_19 e = finding check_42a2ead5104d_19.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_19.office check_42a2ead5104d_19.remit = .yes :=
  seen_iff check_42a2ead5104d_19 e
example : tests check_42a2ead5104d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十条（节选）　县级以上人民政府管理机关事务的机构应当会同有关部门对本级公共机构实行能源消耗定额管理，加强公共机构节能监督检查。
机构身份与应办事项记录
-/
def check_42a2ead5104d_20 : Rule :=
  ⟨"县级以上人民政府管理机关事务的机构", "会同有关部门对本级公共机构实行能源消耗定额管理，加强公共机构节能监督检查", .duty⟩
theorem rule_42a2ead5104d_20 (e : Evidence) :
    review check_42a2ead5104d_20 e = finding check_42a2ead5104d_20.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_20.office check_42a2ead5104d_20.remit = .yes :=
  seen_iff check_42a2ead5104d_20 e
example : tests check_42a2ead5104d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门应当加强城市节约用电管理，推广使用节能照明产品和节能控制技术，严格控制道路、广场、公园、公共绿地等公用设施、公共场所和大型建筑物的装饰性景观照明能耗。
机构身份与应办事项记录
-/
def check_42a2ead5104d_21 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强城市节约用电管理，推广使用节能照明产品和节能控制技术，严格控制道路、广场、公园、公共绿地等公用设施、公共场所和大型建筑物的装饰性景观照明能耗", .duty⟩
theorem rule_42a2ead5104d_21 (e : Evidence) :
    review check_42a2ead5104d_21 e = finding check_42a2ead5104d_21.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_21.office check_42a2ead5104d_21.remit = .yes :=
  seen_iff check_42a2ead5104d_21 e
example : tests check_42a2ead5104d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十三条（节选）　发电企业应当加强设备节能改造，降低厂用电量。
机构身份与应办事项记录
-/
def check_42a2ead5104d_23 : Rule :=
  ⟨"发电企业", "加强设备节能改造，降低厂用电量", .duty⟩
theorem rule_42a2ead5104d_23 (e : Evidence) :
    review check_42a2ead5104d_23 e = finding check_42a2ead5104d_23.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_23.office check_42a2ead5104d_23.remit = .yes :=
  seen_iff check_42a2ead5104d_23 e
example : tests check_42a2ead5104d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十四条（节选）　各级人民政府应当加强生活节能监督管理，提倡文明节约的用能消费方式，引导和鼓励城乡居民采用节能效率等级较高和取得节能产品认证标志的用能产品，加强对耗能设备的维修管理，降低能源消耗。
机构身份与应办事项记录
-/
def check_42a2ead5104d_24 : Rule :=
  ⟨"各级人民政府", "加强生活节能监督管理，提倡文明节约的用能消费方式，引导和鼓励城乡居民采用节能效率等级较高和取得节能产品认证标志的用能产品，加强对耗能设备的维修管理，降低能源消耗", .duty⟩
theorem rule_42a2ead5104d_24 (e : Evidence) :
    review check_42a2ead5104d_24 e = finding check_42a2ead5104d_24.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_24.office check_42a2ead5104d_24.remit = .yes :=
  seen_iff check_42a2ead5104d_24 e
example : tests check_42a2ead5104d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十五条（节选）　县级以上人民政府应当根据本地区节能工作的重点和方向，将节能科学技术的研究、开发、引进和消化、吸收、创新，纳入政府的科学技术和高新技术产业化发展规划。
机构身份与应办事项记录
-/
def check_42a2ead5104d_25 : Rule :=
  ⟨"县级以上人民政府", "根据本地区节能工作的重点和方向，将节能科学技术的研究、开发、引进和消化、吸收、创新，纳入政府的科学技术和高新技术产业化发展规划", .duty⟩
theorem rule_42a2ead5104d_25 (e : Evidence) :
    review check_42a2ead5104d_25 e = finding check_42a2ead5104d_25.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_25.office check_42a2ead5104d_25.remit = .yes :=
  seen_iff check_42a2ead5104d_25 e
example : tests check_42a2ead5104d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十六条（节选）　县级以上人民政府应当把节能技术研究开发作为政府科技投入的重点领域，支持科研单位和企业开展节能技术应用研究，开发节能共性和关键技术，促进节能技术创新与成果转化，鼓励和支持科研机构、大专院校、企业事业单位和个人研究开发新能源和可再生能源以及节能新技术、新材料。
机构身份与应办事项记录
-/
def check_42a2ead5104d_26 : Rule :=
  ⟨"县级以上人民政府", "把节能技术研究开发作为政府科技投入的重点领域，支持科研单位和企业开展节能技术应用研究，开发节能共性和关键技术，促进节能技术创新与成果转化，鼓励和支持科研机构、大专院校、企业事业单位和个人研究开发新能源和可再生能源以及节能新技术、新材料", .duty⟩
theorem rule_42a2ead5104d_26 (e : Evidence) :
    review check_42a2ead5104d_26 e = finding check_42a2ead5104d_26.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_26.office check_42a2ead5104d_26.remit = .yes :=
  seen_iff check_42a2ead5104d_26 e
example : tests check_42a2ead5104d_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第三十条（节选）　县级以上人民政府应当推动和引导社会有关方面加大对节能的资金投入，加快节能技术改造和节能产品的推广应用。
机构身份与应办事项记录
-/
def check_42a2ead5104d_30 : Rule :=
  ⟨"县级以上人民政府", "推动和引导社会有关方面加大对节能的资金投入，加快节能技术改造和节能产品的推广应用", .duty⟩
theorem rule_42a2ead5104d_30 (e : Evidence) :
    review check_42a2ead5104d_30 e = finding check_42a2ead5104d_30.role true ↔ e.sameCase = true ∧
    e.identity check_42a2ead5104d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42a2ead5104d_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42a2ead5104d_30.office check_42a2ead5104d_30.remit = .yes :=
  seen_iff check_42a2ead5104d_30 e
example : tests check_42a2ead5104d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四条（节选）　河池市人民政府应当根据本条例确定的巴马盘阳河流域生态环境保护范围和界线，设置保护区域标志。
机构身份与应办事项记录
-/
def check_43f787d9297f_4 : Rule :=
  ⟨"河池市人民政府", "根据本条例确定的巴马盘阳河流域生态环境保护范围和界线，设置保护区域标志", .duty⟩
theorem rule_43f787d9297f_4 (e : Evidence) :
    review check_43f787d9297f_4 e = finding check_43f787d9297f_4.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_4.office check_43f787d9297f_4.remit = .yes :=
  seen_iff check_43f787d9297f_4 e
example : tests check_43f787d9297f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六条（节选）　巴马盘阳河流域有关乡镇人民政府、村（居）民委员会应当配合上级人民政府及其有关主管部门，做好巴马盘阳河流域生态环境保护相关工作。
机构身份与应办事项记录
-/
def check_43f787d9297f_6 : Rule :=
  ⟨"巴马盘阳河流域有关乡镇人民政府、村（居）民委员会", "配合上级人民政府及其有关主管部门，做好巴马盘阳河流域生态环境保护相关工作", .duty⟩
theorem rule_43f787d9297f_6 (e : Evidence) :
    review check_43f787d9297f_6 e = finding check_43f787d9297f_6.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_6.office check_43f787d9297f_6.remit = .yes :=
  seen_iff check_43f787d9297f_6 e
example : tests check_43f787d9297f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第九条（节选）　河池市人民政府、巴马盘阳河流域县级人民政府应当落实巴马盘阳河流域生态环境保护资金，重点安排生态建设、环境保护以及长寿养生、旅游等公共基础设施建设所需的资金和项目。
机构身份与应办事项记录
-/
def check_43f787d9297f_9 : Rule :=
  ⟨"河池市人民政府、巴马盘阳河流域县级人民政府", "落实巴马盘阳河流域生态环境保护资金，重点安排生态建设、环境保护以及长寿养生、旅游等公共基础设施建设所需的资金和项目", .duty⟩
theorem rule_43f787d9297f_9 (e : Evidence) :
    review check_43f787d9297f_9 e = finding check_43f787d9297f_9.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_9.office check_43f787d9297f_9.remit = .yes :=
  seen_iff check_43f787d9297f_9 e
example : tests check_43f787d9297f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十三条（节选）　河池市人民政府、巴马盘阳河流域县级人民政府及其有关主管部门应当加强巴马盘阳河流域生态环境保护的宣传教育，普及生态环境保护知识，增强公众生态环境保护意识。
机构身份与应办事项记录
-/
def check_43f787d9297f_13 : Rule :=
  ⟨"河池市人民政府、巴马盘阳河流域县级人民政府及其有关主管部门", "加强巴马盘阳河流域生态环境保护的宣传教育，普及生态环境保护知识，增强公众生态环境保护意识", .duty⟩
theorem rule_43f787d9297f_13 (e : Evidence) :
    review check_43f787d9297f_13 e = finding check_43f787d9297f_13.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_13.office check_43f787d9297f_13.remit = .yes :=
  seen_iff check_43f787d9297f_13 e
example : tests check_43f787d9297f_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十七条（节选）　巴马盘阳河流域县级人民政府应当依据巴马盘阳河流域生态环境保护总体规划，结合本地实际，编制本行政区域内巴马盘阳河流域生态环境保护规划。
机构身份与应办事项记录
-/
def check_43f787d9297f_17 : Rule :=
  ⟨"巴马盘阳河流域县级人民政府", "依据巴马盘阳河流域生态环境保护总体规划，结合本地实际，编制本行政区域内巴马盘阳河流域生态环境保护规划", .duty⟩
theorem rule_43f787d9297f_17 (e : Evidence) :
    review check_43f787d9297f_17 e = finding check_43f787d9297f_17.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_17.office check_43f787d9297f_17.remit = .yes :=
  seen_iff check_43f787d9297f_17 e
example : tests check_43f787d9297f_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十八条（节选）　河池市人民政府应当根据巴马盘阳河流域生态环境保护和巴马长寿养生国际旅游区发展的需要，制定巴马盘阳河流域河流水质控制目标，并向社会公布。
机构身份与应办事项记录
-/
def check_43f787d9297f_18 : Rule :=
  ⟨"河池市人民政府", "根据巴马盘阳河流域生态环境保护和巴马长寿养生国际旅游区发展的需要，制定巴马盘阳河流域河流水质控制目标，并向社会公布", .duty⟩
theorem rule_43f787d9297f_18 (e : Evidence) :
    review check_43f787d9297f_18 e = finding check_43f787d9297f_18.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_18.office check_43f787d9297f_18.remit = .yes :=
  seen_iff check_43f787d9297f_18 e
example : tests check_43f787d9297f_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第二十四条（节选）　巴马盘阳河流域县级人民政府应当根据河池市人民政府下达的总量控制指标，将主要水污染物排放总量控制指标分解落实到排污单位，并向社会公布，接受社会监督。
机构身份与应办事项记录
-/
def check_43f787d9297f_24 : Rule :=
  ⟨"巴马盘阳河流域县级人民政府", "根据河池市人民政府下达的总量控制指标，将主要水污染物排放总量控制指标分解落实到排污单位，并向社会公布，接受社会监督", .duty⟩
theorem rule_43f787d9297f_24 (e : Evidence) :
    review check_43f787d9297f_24 e = finding check_43f787d9297f_24.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_24.office check_43f787d9297f_24.remit = .yes :=
  seen_iff check_43f787d9297f_24 e
example : tests check_43f787d9297f_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第二十五条（节选）　巴马盘阳河流域县级人民政府应当支持巴马盘阳河干流、主要支流沿岸的乡镇、村庄、居民集中区建设污水处理设施，实现污水达标排放。
机构身份与应办事项记录
-/
def check_43f787d9297f_25 : Rule :=
  ⟨"巴马盘阳河流域县级人民政府", "支持巴马盘阳河干流、主要支流沿岸的乡镇、村庄、居民集中区建设污水处理设施，实现污水达标排放", .duty⟩
theorem rule_43f787d9297f_25 (e : Evidence) :
    review check_43f787d9297f_25 e = finding check_43f787d9297f_25.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_25.office check_43f787d9297f_25.remit = .yes :=
  seen_iff check_43f787d9297f_25 e
example : tests check_43f787d9297f_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十六条（节选）　巴马盘阳河流域各级人民政府应当采取封山育林、退耕还林、植树造林、种竹种草等措施，增加林草植被，涵养水源，改善巴马盘阳河流域生态环境。
机构身份与应办事项记录
-/
def check_43f787d9297f_36 : Rule :=
  ⟨"巴马盘阳河流域各级人民政府", "采取封山育林、退耕还林、植树造林、种竹种草等措施，增加林草植被，涵养水源，改善巴马盘阳河流域生态环境", .duty⟩
theorem rule_43f787d9297f_36 (e : Evidence) :
    review check_43f787d9297f_36 e = finding check_43f787d9297f_36.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_36.office check_43f787d9297f_36.remit = .yes :=
  seen_iff check_43f787d9297f_36 e
example : tests check_43f787d9297f_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十一条（节选）　巴马盘阳河流域县级人民政府应当根据生态保护的要求，划定封山育林区域，确定封山育林区域四至、期限，设置界桩、标志牌，并向社会公布。
机构身份与应办事项记录
-/
def check_43f787d9297f_41 : Rule :=
  ⟨"巴马盘阳河流域县级人民政府", "根据生态保护的要求，划定封山育林区域，确定封山育林区域四至、期限，设置界桩、标志牌，并向社会公布", .duty⟩
theorem rule_43f787d9297f_41 (e : Evidence) :
    review check_43f787d9297f_41 e = finding check_43f787d9297f_41.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_41.office check_43f787d9297f_41.remit = .yes :=
  seen_iff check_43f787d9297f_41 e
example : tests check_43f787d9297f_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十三条（节选）　巴马盘阳河流域县级人民政府应当根据旅游发展规划以及巴马长寿养生国际旅游区发展规划，在主要旅游通道沿线划定景观禁建区和景观控制区进行保护。
机构身份与应办事项记录
-/
def check_43f787d9297f_43 : Rule :=
  ⟨"巴马盘阳河流域县级人民政府", "根据旅游发展规划以及巴马长寿养生国际旅游区发展规划，在主要旅游通道沿线划定景观禁建区和景观控制区进行保护", .duty⟩
theorem rule_43f787d9297f_43 (e : Evidence) :
    review check_43f787d9297f_43 e = finding check_43f787d9297f_43.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_43.office check_43f787d9297f_43.remit = .yes :=
  seen_iff check_43f787d9297f_43 e
example : tests check_43f787d9297f_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十四条（节选）　巴马盘阳河流域县级人民政府及其有关主管部门应当加强对巴马长寿养生国际旅游区规划范围内房地产建设项目的管理，严格控制房地产开发项目和规模。
机构身份与应办事项记录
-/
def check_43f787d9297f_44 : Rule :=
  ⟨"巴马盘阳河流域县级人民政府及其有关主管部门", "加强对巴马长寿养生国际旅游区规划范围内房地产建设项目的管理，严格控制房地产开发项目和规模", .duty⟩
theorem rule_43f787d9297f_44 (e : Evidence) :
    review check_43f787d9297f_44 e = finding check_43f787d9297f_44.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_44.office check_43f787d9297f_44.remit = .yes :=
  seen_iff check_43f787d9297f_44 e
example : tests check_43f787d9297f_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十条（节选）　河池市人民政府、巴马盘阳河流域县级人民政府应当将长寿村落民居列入保护范围，统一规划、分类保护、妥善修缮。
机构身份与应办事项记录
-/
def check_43f787d9297f_50 : Rule :=
  ⟨"河池市人民政府、巴马盘阳河流域县级人民政府", "将长寿村落民居列入保护范围，统一规划、分类保护、妥善修缮", .duty⟩
theorem rule_43f787d9297f_50 (e : Evidence) :
    review check_43f787d9297f_50 e = finding check_43f787d9297f_50.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_50.office check_43f787d9297f_50.remit = .yes :=
  seen_iff check_43f787d9297f_50 e
example : tests check_43f787d9297f_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十七条（节选）　巴马盘阳河流域各级人民政府应当根据当地农业资源和农业环境状况，鼓励、引导本地区种植业、养殖业、林业等产业的生产者发展循环经济，合理安排和调整农业产业结构，保护和改善农业生态环境。
机构身份与应办事项记录
-/
def check_43f787d9297f_57 : Rule :=
  ⟨"巴马盘阳河流域各级人民政府", "根据当地农业资源和农业环境状况，鼓励、引导本地区种植业、养殖业、林业等产业的生产者发展循环经济，合理安排和调整农业产业结构，保护和改善农业生态环境", .duty⟩
theorem rule_43f787d9297f_57 (e : Evidence) :
    review check_43f787d9297f_57 e = finding check_43f787d9297f_57.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_57.office check_43f787d9297f_57.remit = .yes :=
  seen_iff check_43f787d9297f_57 e
example : tests check_43f787d9297f_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
