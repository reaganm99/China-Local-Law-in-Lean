import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第九条（节选）　乡镇人民政府、街道办事处对大江沿岸建设实行源头管控，加强宣传引导，多渠道受理举报和投诉，及时发现、制止和依法查处违法建设行为。
明示公共机构与工作事项核对
-/
def check_fb2863c7aff1_9 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "对大江沿岸建设实行源头管控，加强宣传引导，多渠道受理举报和投诉，及时发现、制止和依法查处违法建设行为", .responsible⟩
theorem rule_fb2863c7aff1_9 (e : Evidence) :
    review check_fb2863c7aff1_9 e = finding check_fb2863c7aff1_9.role true ↔ e.sameCase = true ∧
    e.identity check_fb2863c7aff1_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb2863c7aff1_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb2863c7aff1_9.office check_fb2863c7aff1_9.remit = .yes :=
  seen_iff check_fb2863c7aff1_9 e
example : tests check_fb2863c7aff1_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
