import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第四条（节选）　市和区（市）县人民政府应当将提高产品质量纳人国民经济和社会发展规划，加强对产品质量工作的统筹规划和组织领导，引导、督促生产者、销售者加强产品质量管理，提高产品质量，组织各有关部门依法采取措施，制止产品生产、销售中违反本条例规定的行为，保障本条例的施行。
机构身份与应办事项记录
-/
def check_6c9af649edd1_4 : Rule :=
  ⟨"市和区（市）县人民政府", "将提高产品质量纳人国民经济和社会发展规划，加强对产品质量工作的统筹规划和组织领导，引导、督促生产者、销售者加强产品质量管理，提高产品质量，组织各有关部门依法采取措施，制止产品生产、销售中违反本条例规定的行为，保障本条例的施行", .duty⟩
theorem rule_6c9af649edd1_4 (e : Evidence) :
    review check_6c9af649edd1_4 e = finding check_6c9af649edd1_4.role true ↔ e.sameCase = true ∧
    e.identity check_6c9af649edd1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c9af649edd1_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c9af649edd1_4.office check_6c9af649edd1_4.remit = .yes :=
  seen_iff check_6c9af649edd1_4 e
example : tests check_6c9af649edd1_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第六十条（节选）　市和区（市）县民政部门应当设立并向社会公布养老服务监督举报电话和投诉信箱，受理对违反本条例有关规定行为的投诉与举报。
机构身份与应办事项记录
-/
def check_f429f881d0e9_60 : Rule :=
  ⟨"市和区（市）县民政部门", "设立并向社会公布养老服务监督举报电话和投诉信箱，受理对违反本条例有关规定行为的投诉与举报", .duty⟩
theorem rule_f429f881d0e9_60 (e : Evidence) :
    review check_f429f881d0e9_60 e = finding check_f429f881d0e9_60.role true ↔ e.sameCase = true ∧
    e.identity check_f429f881d0e9_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f429f881d0e9_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f429f881d0e9_60.office check_f429f881d0e9_60.remit = .yes :=
  seen_iff check_f429f881d0e9_60 e
example : tests check_f429f881d0e9_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第二十一条（节选）　提案人、起草责任单位应当根据年度立法计划的安排，及时组织相关负责人、相关领域专家学者等人员，必要时邀请相关领域的市人民代表大会代表、基层工作人员，组成法规案起草小组，作出起草进度安排。
机构身份与应办事项记录
-/
def check_13842227fe27_21 : Rule :=
  ⟨"提案人、起草责任单位", "根据年度立法计划的安排，及时组织相关负责人、相关领域专家学者等人员，必要时邀请相关领域的市人民代表大会代表、基层工作人员，组成法规案起草小组，作出起草进度安排", .duty⟩
theorem rule_13842227fe27_21 (e : Evidence) :
    review check_13842227fe27_21 e = finding check_13842227fe27_21.role true ↔ e.sameCase = true ∧
    e.identity check_13842227fe27_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_13842227fe27_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_13842227fe27_21.office check_13842227fe27_21.remit = .yes :=
  seen_iff check_13842227fe27_21 e
example : tests check_13842227fe27_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第九条（节选）　科技、人社、农业、科协等部门和组织负责提供创新创业、就业再就业、职业技能提升、农村实用技术培训等社区教育资源和教育培训服务。
机构身份与职责记录
-/
def check_946588ca726c_9 : Rule :=
  ⟨"科技、人社、农业、科协等部门和组织", "提供创新创业、就业再就业、职业技能提升、农村实用技术培训等社区教育资源和教育培训服务", .responsible⟩
theorem rule_946588ca726c_9 (e : Evidence) :
    review check_946588ca726c_9 e = finding check_946588ca726c_9.role true ↔ e.sameCase = true ∧
    e.identity check_946588ca726c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_946588ca726c_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_946588ca726c_9.office check_946588ca726c_9.remit = .yes :=
  seen_iff check_946588ca726c_9 e
example : tests check_946588ca726c_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第十条（节选）　教育、妇联、共青团等部门和组织负责提供青少年校外教育、妇女儿童权益保障、家庭教育等社区教育资源及教育培训服务。
机构身份与职责记录
-/
def check_946588ca726c_10 : Rule :=
  ⟨"教育、妇联、共青团等部门和组织", "提供青少年校外教育、妇女儿童权益保障、家庭教育等社区教育资源及教育培训服务", .responsible⟩
theorem rule_946588ca726c_10 (e : Evidence) :
    review check_946588ca726c_10 e = finding check_946588ca726c_10.role true ↔ e.sameCase = true ∧
    e.identity check_946588ca726c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_946588ca726c_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_946588ca726c_10.office check_946588ca726c_10.remit = .yes :=
  seen_iff check_946588ca726c_10 e
example : tests check_946588ca726c_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第十一条（节选）　民政、文广新、老龄等部门和组织负责提供知识型、休闲型和保健型老年社区教育资源及教育培训服务。
机构身份与职责记录
-/
def check_946588ca726c_11 : Rule :=
  ⟨"民政、文广新、老龄等部门和组织", "提供知识型、休闲型和保健型老年社区教育资源及教育培训服务", .responsible⟩
theorem rule_946588ca726c_11 (e : Evidence) :
    review check_946588ca726c_11 e = finding check_946588ca726c_11.role true ↔ e.sameCase = true ∧
    e.identity check_946588ca726c_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_946588ca726c_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_946588ca726c_11.office check_946588ca726c_11.remit = .yes :=
  seen_iff check_946588ca726c_11 e
example : tests check_946588ca726c_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第十二条（节选）　人社、残联等部门和组织负责提供残疾人职业技能培训、残疾预防及康复等社区教育资源及教育培训服务。
机构身份与职责记录
-/
def check_946588ca726c_12 : Rule :=
  ⟨"人社、残联等部门和组织", "提供残疾人职业技能培训、残疾预防及康复等社区教育资源及教育培训服务", .responsible⟩
theorem rule_946588ca726c_12 (e : Evidence) :
    review check_946588ca726c_12 e = finding check_946588ca726c_12.role true ↔ e.sameCase = true ∧
    e.identity check_946588ca726c_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_946588ca726c_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_946588ca726c_12.office check_946588ca726c_12.remit = .yes :=
  seen_iff check_946588ca726c_12 e
example : tests check_946588ca726c_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
