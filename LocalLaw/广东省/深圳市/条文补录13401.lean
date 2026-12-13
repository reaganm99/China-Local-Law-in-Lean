import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第十一条（节选）　市、区人民政府设立安全管理委员会代表本级政府负责组织、协调及综合管理本行政区域内的安全工作。
机构身份与职责记录
-/
def check_622b7411ad0a_11 : Rule :=
  ⟨"市、区人民政府设立安全管理委员会代表本级政府", "组织、协调及综合管理本行政区域内的安全工作", .responsible⟩
theorem rule_622b7411ad0a_11 (e : Evidence) :
    review check_622b7411ad0a_11 e = finding check_622b7411ad0a_11.role true ↔ e.sameCase = true ∧
    e.identity check_622b7411ad0a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_622b7411ad0a_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_622b7411ad0a_11.office check_622b7411ad0a_11.remit = .yes :=
  seen_iff check_622b7411ad0a_11 e
example : tests check_622b7411ad0a_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第三十九条（节选）　建立基层工会委员会的用人单位应当于每月十五日前，依法按照全体职工上月工资总额的百分之二向工会拨缴当月经费。
机构身份与应办事项记录
-/
def check_9e380eab44db_39 : Rule :=
  ⟨"建立基层工会委员会的用人单位", "于每月十五日前，依法按照全体职工上月工资总额的百分之二向工会拨缴当月经费", .duty⟩
theorem rule_9e380eab44db_39 (e : Evidence) :
    review check_9e380eab44db_39 e = finding check_9e380eab44db_39.role true ↔ e.sameCase = true ∧
    e.identity check_9e380eab44db_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e380eab44db_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e380eab44db_39.office check_9e380eab44db_39.remit = .yes :=
  seen_iff check_9e380eab44db_39 e
example : tests check_9e380eab44db_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
