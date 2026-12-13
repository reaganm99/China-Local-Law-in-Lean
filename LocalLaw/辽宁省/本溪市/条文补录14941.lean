import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第二十八条（节选）　市公安机关交通管理部门根据道路交通专项规划制定城市道路临时停放方案，规划城市道路停车泊位和出租车乘降站点，并根据道路交通状况和停车需求及时进行调整。
明示公共机构与工作事项核对
-/
def check_e342a16ff523_28 : Rule :=
  ⟨"市公安机关交通管理部门", "根据道路交通专项规划制定城市道路临时停放方案，规划城市道路停车泊位和出租车乘降站点，并根据道路交通状况和停车需求及时进行调整", .responsible⟩
theorem rule_e342a16ff523_28 (e : Evidence) :
    review check_e342a16ff523_28 e = finding check_e342a16ff523_28.role true ↔ e.sameCase = true ∧
    e.identity check_e342a16ff523_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e342a16ff523_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e342a16ff523_28.office check_e342a16ff523_28.remit = .yes :=
  seen_iff check_e342a16ff523_28 e
example : tests check_e342a16ff523_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第四十条（节选）　各级人民政府对推进科学技术进步做出突出成绩的个人给予表彰和奖励，对创造显著经济效益的实行重奖。
明示公共机构与工作事项核对
-/
def check_01507dc4aa16_40 : Rule :=
  ⟨"各级人民政府", "对推进科学技术进步做出突出成绩的个人给予表彰和奖励，对创造显著经济效益的实行重奖", .responsible⟩
theorem rule_01507dc4aa16_40 (e : Evidence) :
    review check_01507dc4aa16_40 e = finding check_01507dc4aa16_40.role true ↔ e.sameCase = true ∧
    e.identity check_01507dc4aa16_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01507dc4aa16_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01507dc4aa16_40.office check_01507dc4aa16_40.remit = .yes :=
  seen_iff check_01507dc4aa16_40 e
example : tests check_01507dc4aa16_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
