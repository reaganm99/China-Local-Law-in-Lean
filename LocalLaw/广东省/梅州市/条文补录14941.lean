import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第五条（节选）　气象、水文、水行政、自然资源等部门按照应急预案要求和职责分工负责暴雨灾害的监测、预报、预警、信息发布等工作，参与暴雨灾害隐患排查、应急处置等工作。
明示公共机构与工作事项核对
-/
def check_4ea2c4fcaf04_5 : Rule :=
  ⟨"气象、水文、水行政、自然资源等部门", "按照应急预案要求和职责分工负责暴雨灾害的监测、预报、预警、信息发布等工作，参与暴雨灾害隐患排查、应急处置等工作", .responsible⟩
theorem rule_4ea2c4fcaf04_5 (e : Evidence) :
    review check_4ea2c4fcaf04_5 e = finding check_4ea2c4fcaf04_5.role true ↔ e.sameCase = true ∧
    e.identity check_4ea2c4fcaf04_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ea2c4fcaf04_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ea2c4fcaf04_5.office check_4ea2c4fcaf04_5.remit = .yes :=
  seen_iff check_4ea2c4fcaf04_5 e
example : tests check_4ea2c4fcaf04_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三十七条（节选）　市人民政府统筹规划足球博物馆、足球文化公园、足球小镇等具有梅州特色的足球文化工程，梳理李惠堂等梅州籍知名球员、教练员的事迹材料，设立足球名人堂，讲好梅州足球故事，传承客家优秀传统文化。
明示公共机构与工作事项核对
-/
def check_3a98f472df22_37 : Rule :=
  ⟨"市人民政府", "统筹规划足球博物馆、足球文化公园、足球小镇等具有梅州特色的足球文化工程，梳理李惠堂等梅州籍知名球员、教练员的事迹材料，设立足球名人堂，讲好梅州足球故事，传承客家优秀传统文化", .responsible⟩
theorem rule_3a98f472df22_37 (e : Evidence) :
    review check_3a98f472df22_37 e = finding check_3a98f472df22_37.role true ↔ e.sameCase = true ∧
    e.identity check_3a98f472df22_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a98f472df22_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a98f472df22_37.office check_3a98f472df22_37.remit = .yes :=
  seen_iff check_3a98f472df22_37 e
example : tests check_3a98f472df22_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
