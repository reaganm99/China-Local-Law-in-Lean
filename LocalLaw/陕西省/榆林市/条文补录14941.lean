import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十一条（节选）　无定河流域县（市、区）、乡（镇）人民政府指导村（居）民委员会、村（居）民小组建立村庄保洁制度，按照村收集、乡（镇）转运、县处理的模式，做好农村生活垃圾治理工作。
明示公共机构与工作事项核对
-/
def check_4454751c6179_41 : Rule :=
  ⟨"无定河流域县（市、区）、乡（镇）人民政府", "指导村（居）民委员会、村（居）民小组建立村庄保洁制度，按照村收集、乡（镇）转运、县处理的模式，做好农村生活垃圾治理工作", .responsible⟩
theorem rule_4454751c6179_41 (e : Evidence) :
    review check_4454751c6179_41 e = finding check_4454751c6179_41.role true ↔ e.sameCase = true ∧
    e.identity check_4454751c6179_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4454751c6179_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4454751c6179_41.office check_4454751c6179_41.remit = .yes :=
  seen_iff check_4454751c6179_41 e
example : tests check_4454751c6179_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
