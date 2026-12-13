import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第三十条（节选）　市、旗县区人民政府水行政主管部门和机关事务服务机构负责指导公共机构节约用水工作，推广使用节水技术、设备和产品，指导各公共机构积极开展节水型单位建设。
机构身份与职责记录
-/
def check_254c8a2a0995_30 : Rule :=
  ⟨"市、旗县区人民政府水行政主管部门和机关事务服务机构", "指导公共机构节约用水工作，推广使用节水技术、设备和产品，指导各公共机构积极开展节水型单位建设", .responsible⟩
theorem rule_254c8a2a0995_30 (e : Evidence) :
    review check_254c8a2a0995_30 e = finding check_254c8a2a0995_30.role true ↔ e.sameCase = true ∧
    e.identity check_254c8a2a0995_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_254c8a2a0995_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_254c8a2a0995_30.office check_254c8a2a0995_30.remit = .yes :=
  seen_iff check_254c8a2a0995_30 e
example : tests check_254c8a2a0995_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第四十条（节选）　市、旗县区人民政府水行政主管部门负责闲置取用水指标的认定和处置，并建立闲置水指标动态监督管理机制，合理调整闲置水指标。
机构身份与职责记录
-/
def check_254c8a2a0995_40 : Rule :=
  ⟨"市、旗县区人民政府水行政主管部门", "闲置取用水指标的认定和处置，并建立闲置水指标动态监督管理机制，合理调整闲置水指标", .responsible⟩
theorem rule_254c8a2a0995_40 (e : Evidence) :
    review check_254c8a2a0995_40 e = finding check_254c8a2a0995_40.role true ↔ e.sameCase = true ∧
    e.identity check_254c8a2a0995_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_254c8a2a0995_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_254c8a2a0995_40.office check_254c8a2a0995_40.remit = .yes :=
  seen_iff check_254c8a2a0995_40 e
example : tests check_254c8a2a0995_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
