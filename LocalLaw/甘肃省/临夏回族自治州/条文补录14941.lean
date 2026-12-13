import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第十八条（节选）　县（市）人民政府公安机关交通管理部门依法实施道路临时停车泊位的设置、撤除和管理，并根据道路交通条件和停车需求变化，及时评估和调整。
明示公共机构与工作事项核对
-/
def check_2801b7164ddf_18 : Rule :=
  ⟨"县（市）人民政府公安机关交通管理部门", "依法实施道路临时停车泊位的设置、撤除和管理，并根据道路交通条件和停车需求变化，及时评估和调整", .responsible⟩
theorem rule_2801b7164ddf_18 (e : Evidence) :
    review check_2801b7164ddf_18 e = finding check_2801b7164ddf_18.role true ↔ e.sameCase = true ∧
    e.identity check_2801b7164ddf_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2801b7164ddf_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2801b7164ddf_18.office check_2801b7164ddf_18.remit = .yes :=
  seen_iff check_2801b7164ddf_18 e
example : tests check_2801b7164ddf_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
