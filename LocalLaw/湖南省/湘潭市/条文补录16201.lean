import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第四条（节选）　乡(镇)人民政府、街道办事处负责本辖区职责范围内日常绿化工作的组织以及上级政府交办的工作。
分句明示机构与承办事项
-/
def check_5ac078019551_4 : Rule :=
  ⟨"乡(镇)人民政府、街道办事处", "负责本辖区职责范围内日常绿化工作的组织以及上级政府交办的工作", .responsible⟩
theorem rule_5ac078019551_4 (e : Evidence) :
    review check_5ac078019551_4 e = finding check_5ac078019551_4.role true ↔ e.sameCase = true ∧
    e.identity check_5ac078019551_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ac078019551_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ac078019551_4.office check_5ac078019551_4.remit = .yes :=
  seen_iff check_5ac078019551_4 e
example : tests check_5ac078019551_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
