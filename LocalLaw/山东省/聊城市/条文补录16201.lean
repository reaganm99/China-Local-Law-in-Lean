import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第五条（节选）　市场监督管理部门负责犬只交易活动的监督管理。
分句明示机构与承办事项
-/
def check_9ff6b7dfdd39_5 : Rule :=
  ⟨"市场监督管理部门", "负责犬只交易活动的监督管理", .responsible⟩
theorem rule_9ff6b7dfdd39_5 (e : Evidence) :
    review check_9ff6b7dfdd39_5 e = finding check_9ff6b7dfdd39_5.role true ↔ e.sameCase = true ∧
    e.identity check_9ff6b7dfdd39_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ff6b7dfdd39_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ff6b7dfdd39_5.office check_9ff6b7dfdd39_5.remit = .yes :=
  seen_iff check_9ff6b7dfdd39_5 e
example : tests check_9ff6b7dfdd39_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五十九条（节选）　消防救援机构依法对本条例第三十三条第四项，第四十三条第一款第三项、第二十项规定的违法行为进行处罚。
分句明示机构与承办事项
-/
def check_1d5ed61d42c6_59 : Rule :=
  ⟨"消防救援机构", "依法对本条例第三十三条第四项，第四十三条第一款第三项、第二十项规定的违法行为进行处罚", .responsible⟩
theorem rule_1d5ed61d42c6_59 (e : Evidence) :
    review check_1d5ed61d42c6_59 e = finding check_1d5ed61d42c6_59.role true ↔ e.sameCase = true ∧
    e.identity check_1d5ed61d42c6_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d5ed61d42c6_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d5ed61d42c6_59.office check_1d5ed61d42c6_59.remit = .yes :=
  seen_iff check_1d5ed61d42c6_59 e
example : tests check_1d5ed61d42c6_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
