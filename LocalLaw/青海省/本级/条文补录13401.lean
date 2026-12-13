import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第三条（节选）　省人大常委会人事代表选举工作委员会负责有关任免事项的具体工作。
机构身份与职责记录
-/
def check_68dd06430c95_3 : Rule :=
  ⟨"省人大常委会人事代表选举工作委员会", "有关任免事项的具体工作", .responsible⟩
theorem rule_68dd06430c95_3 (e : Evidence) :
    review check_68dd06430c95_3 e = finding check_68dd06430c95_3.role true ↔ e.sameCase = true ∧
    e.identity check_68dd06430c95_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_68dd06430c95_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_68dd06430c95_3.office check_68dd06430c95_3.remit = .yes :=
  seen_iff check_68dd06430c95_3 e
example : tests check_68dd06430c95_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十七条（节选）　居民委员会、村民委员会可以依托城乡社区公共服务设施、文明实践所（站）、妇女儿童之家等，设立社区（村）家长学校等家庭教育指导服务站点，配合家庭教育指导机构，面向居民、村民开展家庭教育知识宣传，组织家庭教育实践活动，提供家庭教育指导服务。
机构身份与可选事项记录
-/
def check_640598eb8fb8_37 : Rule :=
  ⟨"居民委员会、村民委员会", "依托城乡社区公共服务设施、文明实践所（站）、妇女儿童之家等，设立社区（村）家长学校等家庭教育指导服务站点，配合家庭教育指导机构，面向居民、村民开展家庭教育知识宣传，组织家庭教育实践活动，提供家庭教育指导服务", .permission⟩
theorem rule_640598eb8fb8_37 (e : Evidence) :
    review check_640598eb8fb8_37 e = finding check_640598eb8fb8_37.role true ↔ e.sameCase = true ∧
    e.identity check_640598eb8fb8_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_640598eb8fb8_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_640598eb8fb8_37.office check_640598eb8fb8_37.remit = .yes :=
  seen_iff check_640598eb8fb8_37 e
example : tests check_640598eb8fb8_37 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第二十七条（节选）　省人民政府农业农村主管部门负责组织枸杞区域公用品牌的评定工作，推进区域公用品牌的培育、宣传，加强“柴达木枸杞”“神奇柴达木”等区域公用品牌的保护和使用管理。
机构身份与职责记录
-/
def check_bc22e5c01edd_27 : Rule :=
  ⟨"省人民政府农业农村主管部门", "组织枸杞区域公用品牌的评定工作，推进区域公用品牌的培育、宣传，加强“柴达木枸杞”“神奇柴达木”等区域公用品牌的保护和使用管理", .responsible⟩
theorem rule_bc22e5c01edd_27 (e : Evidence) :
    review check_bc22e5c01edd_27 e = finding check_bc22e5c01edd_27.role true ↔ e.sameCase = true ∧
    e.identity check_bc22e5c01edd_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc22e5c01edd_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc22e5c01edd_27.office check_bc22e5c01edd_27.remit = .yes :=
  seen_iff check_bc22e5c01edd_27 e
example : tests check_bc22e5c01edd_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
