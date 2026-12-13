import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第五条（节选）　昆明市总工会负责本市工会劳动法律监督工作。
机构身份与职责记录
-/
def check_34dc228e38ec_5 : Rule :=
  ⟨"昆明市总工会", "本市工会劳动法律监督工作", .responsible⟩
theorem rule_34dc228e38ec_5 (e : Evidence) :
    review check_34dc228e38ec_5 e = finding check_34dc228e38ec_5.role true ↔ e.sameCase = true ∧
    e.identity check_34dc228e38ec_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34dc228e38ec_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34dc228e38ec_5.office check_34dc228e38ec_5.remit = .yes :=
  seen_iff check_34dc228e38ec_5 e
example : tests check_34dc228e38ec_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第四条（节选）　市、县（市、区）卫生行政管理部门主管献血工作，推动、指导和监督管理本行政区域的献血工作。
机构身份与职责记录
-/
def check_3ec540925055_4 : Rule :=
  ⟨"市、县（市、区）卫生行政管理部门", "献血工作，推动、指导和监督管理本行政区域的献血工作", .responsible⟩
theorem rule_3ec540925055_4 (e : Evidence) :
    review check_3ec540925055_4 e = finding check_3ec540925055_4.role true ↔ e.sameCase = true ∧
    e.identity check_3ec540925055_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ec540925055_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ec540925055_4.office check_3ec540925055_4.remit = .yes :=
  seen_iff check_3ec540925055_4 e
example : tests check_3ec540925055_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
