import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十四条（节选）　文化和旅游、公安、交通、应急管理、市场监督、卫生健康等有关部门依法履行旅游安全监管职责。
明示公共机构与工作事项核对
-/
def check_9fa4ed44f19b_54 : Rule :=
  ⟨"文化和旅游、公安、交通、应急管理、市场监督、卫生健康等有关部门", "依法履行旅游安全监管职责", .responsible⟩
theorem rule_9fa4ed44f19b_54 (e : Evidence) :
    review check_9fa4ed44f19b_54 e = finding check_9fa4ed44f19b_54.role true ↔ e.sameCase = true ∧
    e.identity check_9fa4ed44f19b_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fa4ed44f19b_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fa4ed44f19b_54.office check_9fa4ed44f19b_54.remit = .yes :=
  seen_iff check_9fa4ed44f19b_54 e
example : tests check_9fa4ed44f19b_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第九条（节选）　县级以上渔业行政主管部门对自治州境内大、中型河流与河道型水库渔业资源的放流、增殖、捕捞实施监督管理。
明示公共机构与工作事项核对
-/
def check_44a28eeead2a_9 : Rule :=
  ⟨"县级以上渔业行政主管部门", "对自治州境内大、中型河流与河道型水库渔业资源的放流、增殖、捕捞实施监督管理", .responsible⟩
theorem rule_44a28eeead2a_9 (e : Evidence) :
    review check_44a28eeead2a_9 e = finding check_44a28eeead2a_9.role true ↔ e.sameCase = true ∧
    e.identity check_44a28eeead2a_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_44a28eeead2a_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_44a28eeead2a_9.office check_44a28eeead2a_9.remit = .yes :=
  seen_iff check_44a28eeead2a_9 e
example : tests check_44a28eeead2a_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
