import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第十六条（节选）　科技行政主管部门应当围绕本市重点产业发展需要，健全需求导向和问题导向的科技计划项目形成机制，对科技计划项目的立项、组织实施、评审、经费支出、过程管理等方面加强监督和评价，实施科研项目“揭榜挂帅”等新模式，探索实行科研经费包干制和项目经费负面清单管理，赋予科研机构和人员更大的技术路线决定权和人财物自主支配权，提升科技创新投入效能。
机构身份与应办事项记录
-/
def check_199af14e04bf_16 : Rule :=
  ⟨"科技行政主管部门", "围绕本市重点产业发展需要，健全需求导向和问题导向的科技计划项目形成机制，对科技计划项目的立项、组织实施、评审、经费支出、过程管理等方面加强监督和评价，实施科研项目“揭榜挂帅”等新模式，探索实行科研经费包干制和项目经费负面清单管理，赋予科研机构和人员更大的技术路线决定权和人财物自主支配权，提升科技创新投入效能", .duty⟩
theorem rule_199af14e04bf_16 (e : Evidence) :
    review check_199af14e04bf_16 e = finding check_199af14e04bf_16.role true ↔ e.sameCase = true ∧
    e.identity check_199af14e04bf_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_199af14e04bf_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_199af14e04bf_16.office check_199af14e04bf_16.remit = .yes :=
  seen_iff check_199af14e04bf_16 e
example : tests check_199af14e04bf_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
