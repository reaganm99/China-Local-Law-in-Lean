import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第六条（节选）　村民委员会、居民委员会按照所在地人民政府、街道办事处的决定、命令，传达预报预警和转移避灾等信息，收集并上报灾情，配合组织村民、居民开展紧急转移和自救互救，维护社会秩序。
明示公共机构与工作事项核对
-/
def check_827649f3ef20_6 : Rule :=
  ⟨"村民委员会、居民委员会", "按照所在地人民政府、街道办事处的决定、命令，传达预报预警和转移避灾等信息，收集并上报灾情，配合组织村民、居民开展紧急转移和自救互救，维护社会秩序", .responsible⟩
theorem rule_827649f3ef20_6 (e : Evidence) :
    review check_827649f3ef20_6 e = finding check_827649f3ef20_6.role true ↔ e.sameCase = true ∧
    e.identity check_827649f3ef20_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_827649f3ef20_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_827649f3ef20_6.office check_827649f3ef20_6.remit = .yes :=
  seen_iff check_827649f3ef20_6 e
example : tests check_827649f3ef20_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
