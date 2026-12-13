import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第五条（节选）　卫生健康部门负责统筹推进医养结合，建立健全老年健康服务体系。
明示公共机构与工作事项核对
-/
def check_43f60a68e5f4_5 : Rule :=
  ⟨"卫生健康部门", "负责统筹推进医养结合，建立健全老年健康服务体系", .responsible⟩
theorem rule_43f60a68e5f4_5 (e : Evidence) :
    review check_43f60a68e5f4_5 e = finding check_43f60a68e5f4_5.role true ↔ e.sameCase = true ∧
    e.identity check_43f60a68e5f4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f60a68e5f4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f60a68e5f4_5.office check_43f60a68e5f4_5.remit = .yes :=
  seen_iff check_43f60a68e5f4_5 e
example : tests check_43f60a68e5f4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
