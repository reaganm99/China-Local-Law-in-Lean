import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第六十条（节选）　水行政主管部门会同市政设施行政主管部门组织实施城市排水突发事件应急预案，建立城市防洪排涝及城市排水工作协调机制，保障城市安全和正常的生产、生活秩序。
明示公共机构与工作事项核对
-/
def check_e7d249ff2f7c_60 : Rule :=
  ⟨"水行政主管部门", "会同市政设施行政主管部门组织实施城市排水突发事件应急预案，建立城市防洪排涝及城市排水工作协调机制，保障城市安全和正常的生产、生活秩序", .responsible⟩
theorem rule_e7d249ff2f7c_60 (e : Evidence) :
    review check_e7d249ff2f7c_60 e = finding check_e7d249ff2f7c_60.role true ↔ e.sameCase = true ∧
    e.identity check_e7d249ff2f7c_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7d249ff2f7c_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7d249ff2f7c_60.office check_e7d249ff2f7c_60.remit = .yes :=
  seen_iff check_e7d249ff2f7c_60 e
example : tests check_e7d249ff2f7c_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第五条（节选）　市、区人民政府及有关部门按照相关规定，对在消防工作中有突出贡献的单位和个人，给予表彰和奖励。
明示公共机构与工作事项核对
-/
def check_bb1b3e249e94_5 : Rule :=
  ⟨"市、区人民政府及有关部门", "按照相关规定，对在消防工作中有突出贡献的单位和个人，给予表彰和奖励", .responsible⟩
theorem rule_bb1b3e249e94_5 (e : Evidence) :
    review check_bb1b3e249e94_5 e = finding check_bb1b3e249e94_5.role true ↔ e.sameCase = true ∧
    e.identity check_bb1b3e249e94_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb1b3e249e94_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb1b3e249e94_5.office check_bb1b3e249e94_5.remit = .yes :=
  seen_iff check_bb1b3e249e94_5 e
example : tests check_bb1b3e249e94_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
