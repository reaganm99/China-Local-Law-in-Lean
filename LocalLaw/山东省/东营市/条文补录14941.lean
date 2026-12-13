import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第五十条（节选）　体育主管部门对体育赛事活动依法进行监管，对赛事活动场地实施现场检查，查阅、复制有关合同、票据、账簿，检查赛事活动组织方案、安全应急预案等材料。
明示公共机构与工作事项核对
-/
def check_0bd4a23a317b_50 : Rule :=
  ⟨"体育主管部门", "对体育赛事活动依法进行监管，对赛事活动场地实施现场检查，查阅、复制有关合同、票据、账簿，检查赛事活动组织方案、安全应急预案等材料", .responsible⟩
theorem rule_0bd4a23a317b_50 (e : Evidence) :
    review check_0bd4a23a317b_50 e = finding check_0bd4a23a317b_50.role true ↔ e.sameCase = true ∧
    e.identity check_0bd4a23a317b_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0bd4a23a317b_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0bd4a23a317b_50.office check_0bd4a23a317b_50.remit = .yes :=
  seen_iff check_0bd4a23a317b_50 e
example : tests check_0bd4a23a317b_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
