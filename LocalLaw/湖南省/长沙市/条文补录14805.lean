import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第四条（节选）　市档案行政管理部门主管全市的档案事业，对地下管线工程档案工作实行监督和指导。
机构身份与职责记录
-/
def check_d5d0d0730aab_4 : Rule :=
  ⟨"市档案行政管理部门", "全市的档案事业，对地下管线工程档案工作实行监督和指导", .responsible⟩
theorem rule_d5d0d0730aab_4 (e : Evidence) :
    review check_d5d0d0730aab_4 e = finding check_d5d0d0730aab_4.role true ↔ e.sameCase = true ∧
    e.identity check_d5d0d0730aab_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5d0d0730aab_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5d0d0730aab_4.office check_d5d0d0730aab_4.remit = .yes :=
  seen_iff check_d5d0d0730aab_4 e
example : tests check_d5d0d0730aab_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十四条（节选）　市和县（市、区）人民政府应当支持自动驾驶汽车按照从简单到复杂、低风险到高风险的原则，开展应用场景创新。
机构身份与应办事项记录
-/
def check_4f34282a3343_24 : Rule :=
  ⟨"市和县（市、区）人民政府", "支持自动驾驶汽车按照从简单到复杂、低风险到高风险的原则，开展应用场景创新", .duty⟩
theorem rule_4f34282a3343_24 (e : Evidence) :
    review check_4f34282a3343_24 e = finding check_4f34282a3343_24.role true ↔ e.sameCase = true ∧
    e.identity check_4f34282a3343_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f34282a3343_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f34282a3343_24.office check_4f34282a3343_24.remit = .yes :=
  seen_iff check_4f34282a3343_24 e
example : tests check_4f34282a3343_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
