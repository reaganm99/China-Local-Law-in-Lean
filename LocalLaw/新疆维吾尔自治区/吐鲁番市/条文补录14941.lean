import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二条（节选）　市人民代表大会行使宪法和法律规定的本级地方国家权力机关的职权。
明示公共机构与工作事项核对
-/
def check_e0cec71978f7_2 : Rule :=
  ⟨"市人民代表大会", "行使宪法和法律规定的本级地方国家权力机关的职权", .responsible⟩
theorem rule_e0cec71978f7_2 (e : Evidence) :
    review check_e0cec71978f7_2 e = finding check_e0cec71978f7_2.role true ↔ e.sameCase = true ∧
    e.identity check_e0cec71978f7_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e0cec71978f7_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e0cec71978f7_2.office check_e0cec71978f7_2.remit = .yes :=
  seen_iff check_e0cec71978f7_2 e
example : tests check_e0cec71978f7_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
原文节选
第四条（节选）　镇人民政府、街道办事处负责辖区内电动车消防安全管理工作，加强电动车停放充电消防安全宣传教育。
明示公共机构与工作事项核对
-/
def check_0e5ddd85cdab_4 : Rule :=
  ⟨"镇人民政府、街道办事处", "负责辖区内电动车消防安全管理工作，加强电动车停放充电消防安全宣传教育", .responsible⟩
theorem rule_0e5ddd85cdab_4 (e : Evidence) :
    review check_0e5ddd85cdab_4 e = finding check_0e5ddd85cdab_4.role true ↔ e.sameCase = true ∧
    e.identity check_0e5ddd85cdab_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e5ddd85cdab_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e5ddd85cdab_4.office check_0e5ddd85cdab_4.remit = .yes :=
  seen_iff check_0e5ddd85cdab_4 e
example : tests check_0e5ddd85cdab_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
