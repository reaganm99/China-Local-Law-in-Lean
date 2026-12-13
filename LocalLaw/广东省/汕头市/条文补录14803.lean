import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第六条（节选）　市管理专利工作的部门负责本市专利保护和促进工作，并组织实施本条例。
机构身份与职责记录
-/
def check_6ee21cddb671_6 : Rule :=
  ⟨"市管理专利工作的部门", "本市专利保护和促进工作，并组织实施本条例", .responsible⟩
theorem rule_6ee21cddb671_6 (e : Evidence) :
    review check_6ee21cddb671_6 e = finding check_6ee21cddb671_6.role true ↔ e.sameCase = true ∧
    e.identity check_6ee21cddb671_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ee21cddb671_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ee21cddb671_6.office check_6ee21cddb671_6.remit = .yes :=
  seen_iff check_6ee21cddb671_6 e
example : tests check_6ee21cddb671_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第七条（节选）　市、区（县）人民政府文化主管部门应当组织对本行政区域的潮剧资源状况进行调查，建立潮剧档案资料库和数据库。
机构身份与应办事项记录
-/
def check_9eb90714e863_7 : Rule :=
  ⟨"市、区（县）人民政府文化主管部门", "组织对本行政区域的潮剧资源状况进行调查，建立潮剧档案资料库和数据库", .duty⟩
theorem rule_9eb90714e863_7 (e : Evidence) :
    review check_9eb90714e863_7 e = finding check_9eb90714e863_7.role true ↔ e.sameCase = true ∧
    e.identity check_9eb90714e863_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9eb90714e863_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9eb90714e863_7.office check_9eb90714e863_7.remit = .yes :=
  seen_iff check_9eb90714e863_7 e
example : tests check_9eb90714e863_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
