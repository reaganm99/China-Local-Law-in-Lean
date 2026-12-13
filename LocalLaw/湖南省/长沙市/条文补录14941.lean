import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二十八条（节选）　地下管线权属单位的行政主管部门根据相关规定，组织编制相关的地下管线安全应急处置预案并定期组织演练，加强地下管线安全监测和预警。
明示公共机构与工作事项核对
-/
def check_526bc4b7236d_28 : Rule :=
  ⟨"地下管线权属单位的行政主管部门", "根据相关规定，组织编制相关的地下管线安全应急处置预案并定期组织演练，加强地下管线安全监测和预警", .responsible⟩
theorem rule_526bc4b7236d_28 (e : Evidence) :
    review check_526bc4b7236d_28 e = finding check_526bc4b7236d_28.role true ↔ e.sameCase = true ∧
    e.identity check_526bc4b7236d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_526bc4b7236d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_526bc4b7236d_28.office check_526bc4b7236d_28.remit = .yes :=
  seen_iff check_526bc4b7236d_28 e
example : tests check_526bc4b7236d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第九条（节选）　公安机关交通管理部门对电动车备案、编号、发放编号牌、行车证和电动自行车登记上牌、发放行驶证不收取费用。
明示公共机构与工作事项核对
-/
def check_35bf5e19674b_9 : Rule :=
  ⟨"公安机关交通管理部门", "对电动车备案、编号、发放编号牌、行车证和电动自行车登记上牌、发放行驶证不收取费用", .responsible⟩
theorem rule_35bf5e19674b_9 (e : Evidence) :
    review check_35bf5e19674b_9 e = finding check_35bf5e19674b_9.role true ↔ e.sameCase = true ∧
    e.identity check_35bf5e19674b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35bf5e19674b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35bf5e19674b_9.office check_35bf5e19674b_9.remit = .yes :=
  seen_iff check_35bf5e19674b_9 e
example : tests check_35bf5e19674b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第四条（节选）　市卫生行政主管部门负责本市行政区域内院前医疗急救的管理工作，并组织实施本条例。
明示公共机构与工作事项核对
-/
def check_83b81b3316f7_4 : Rule :=
  ⟨"市卫生行政主管部门", "负责本市行政区域内院前医疗急救的管理工作，并组织实施本条例", .responsible⟩
theorem rule_83b81b3316f7_4 (e : Evidence) :
    review check_83b81b3316f7_4 e = finding check_83b81b3316f7_4.role true ↔ e.sameCase = true ∧
    e.identity check_83b81b3316f7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83b81b3316f7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83b81b3316f7_4.office check_83b81b3316f7_4.remit = .yes :=
  seen_iff check_83b81b3316f7_4 e
example : tests check_83b81b3316f7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
