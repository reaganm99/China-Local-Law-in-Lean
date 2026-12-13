import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第五条（节选）　市、县（区）人民政府确定的城市供水行政主管部门负责本行政区域内的城市供水监督管理工作。
机构身份与职责记录
-/
def check_f00cbfab531b_5 : Rule :=
  ⟨"市、县（区）人民政府确定的城市供水行政主管部门", "本行政区域内的城市供水监督管理工作", .responsible⟩
theorem rule_f00cbfab531b_5 (e : Evidence) :
    review check_f00cbfab531b_5 e = finding check_f00cbfab531b_5.role true ↔ e.sameCase = true ∧
    e.identity check_f00cbfab531b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f00cbfab531b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f00cbfab531b_5.office check_f00cbfab531b_5.remit = .yes :=
  seen_iff check_f00cbfab531b_5 e
example : tests check_f00cbfab531b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第六条（节选）　市、县（区）人民政府和有关部门应当将道路交通安全教育列入法制教育的内容，组织开展道路交通安全教育活动。
机构身份与应办事项记录
-/
def check_aaa2613985c0_6 : Rule :=
  ⟨"市、县（区）人民政府和有关部门", "将道路交通安全教育列入法制教育的内容，组织开展道路交通安全教育活动", .duty⟩
theorem rule_aaa2613985c0_6 (e : Evidence) :
    review check_aaa2613985c0_6 e = finding check_aaa2613985c0_6.role true ↔ e.sameCase = true ∧
    e.identity check_aaa2613985c0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aaa2613985c0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aaa2613985c0_6.office check_aaa2613985c0_6.remit = .yes :=
  seen_iff check_aaa2613985c0_6 e
example : tests check_aaa2613985c0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
