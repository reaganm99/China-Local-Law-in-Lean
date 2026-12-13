import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第六条（节选）　市场监督管理部门负责农贸市场管理的综合协调工作；
分句明示机构与承办事项
-/
def check_43566d1db24d_6 : Rule :=
  ⟨"市场监督管理部门", "负责农贸市场管理的综合协调工作", .responsible⟩
theorem rule_43566d1db24d_6 (e : Evidence) :
    review check_43566d1db24d_6 e = finding check_43566d1db24d_6.role true ↔ e.sameCase = true ∧
    e.identity check_43566d1db24d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43566d1db24d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43566d1db24d_6.office check_43566d1db24d_6.remit = .yes :=
  seen_iff check_43566d1db24d_6 e
example : tests check_43566d1db24d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十六条（节选）　消防救援机构统一组织和指挥火灾现场扑救。
分句明示机构与承办事项
-/
def check_352ab8a51149_26 : Rule :=
  ⟨"消防救援机构", "统一组织和指挥火灾现场扑救", .responsible⟩
theorem rule_352ab8a51149_26 (e : Evidence) :
    review check_352ab8a51149_26 e = finding check_352ab8a51149_26.role true ↔ e.sameCase = true ∧
    e.identity check_352ab8a51149_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_352ab8a51149_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_352ab8a51149_26.office check_352ab8a51149_26.remit = .yes :=
  seen_iff check_352ab8a51149_26 e
example : tests check_352ab8a51149_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第七条（节选）　各级爱国卫生运动委员会（以下简称爱卫会）在同级人民政府领导下，负责统一领导，统筹协调本行政区域内爱国卫生工作。
分句明示机构与承办事项
-/
def check_e049e6c4dd10_7 : Rule :=
  ⟨"各级爱国卫生运动委员会（以下简称爱卫会）在同级人民政府", "领导下，负责统一领导，统筹协调本行政区域内爱国卫生工作", .responsible⟩
theorem rule_e049e6c4dd10_7 (e : Evidence) :
    review check_e049e6c4dd10_7 e = finding check_e049e6c4dd10_7.role true ↔ e.sameCase = true ∧
    e.identity check_e049e6c4dd10_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e049e6c4dd10_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e049e6c4dd10_7.office check_e049e6c4dd10_7.remit = .yes :=
  seen_iff check_e049e6c4dd10_7 e
example : tests check_e049e6c4dd10_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
