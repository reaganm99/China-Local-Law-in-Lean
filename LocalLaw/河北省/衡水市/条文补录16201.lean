import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第六条（节选）　城市管理部门负责查处占用城市道路两侧或者公共场地摆摊设点售犬以及养犬人妨害市容环境卫生行为等工作。
分句明示机构与承办事项
-/
def check_12861f829f4b_6 : Rule :=
  ⟨"城市管理部门", "负责查处占用城市道路两侧或者公共场地摆摊设点售犬以及养犬人妨害市容环境卫生行为等工作", .responsible⟩
theorem rule_12861f829f4b_6 (e : Evidence) :
    review check_12861f829f4b_6 e = finding check_12861f829f4b_6.role true ↔ e.sameCase = true ∧
    e.identity check_12861f829f4b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12861f829f4b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12861f829f4b_6.office check_12861f829f4b_6.remit = .yes :=
  seen_iff check_12861f829f4b_6 e
example : tests check_12861f829f4b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第五条（节选）　市、县级爱国卫生运动委员会（以下简称爱卫会）在本级人民政府领导下，负责组织协调本行政区域内的爱国卫生工作。
分句明示机构与承办事项
-/
def check_2373aea15ba2_5 : Rule :=
  ⟨"市、县级爱国卫生运动委员会（以下简称爱卫会）在本级人民政府", "领导下，负责组织协调本行政区域内的爱国卫生工作", .responsible⟩
theorem rule_2373aea15ba2_5 (e : Evidence) :
    review check_2373aea15ba2_5 e = finding check_2373aea15ba2_5.role true ↔ e.sameCase = true ∧
    e.identity check_2373aea15ba2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2373aea15ba2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2373aea15ba2_5.office check_2373aea15ba2_5.remit = .yes :=
  seen_iff check_2373aea15ba2_5 e
example : tests check_2373aea15ba2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
