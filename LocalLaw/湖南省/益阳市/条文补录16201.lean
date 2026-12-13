import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十四条（节选）　市人民政府与邵阳市、娄底市人民政府共同加强三市资江流域自然资源破坏、生态环境污染、生态系统损害等方面的行政执法协作，统一处罚裁量基准，定期开展联合执法。
分句明示机构与承办事项
-/
def check_3903067399c5_44 : Rule :=
  ⟨"市人民政府与邵阳市、娄底市人民政府", "共同加强三市资江流域自然资源破坏、生态环境污染、生态系统损害等方面的行政执法协作，统一处罚裁量基准，定期开展联合执法", .responsible⟩
theorem rule_3903067399c5_44 (e : Evidence) :
    review check_3903067399c5_44 e = finding check_3903067399c5_44.role true ↔ e.sameCase = true ∧
    e.identity check_3903067399c5_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3903067399c5_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3903067399c5_44.office check_3903067399c5_44.remit = .yes :=
  seen_iff check_3903067399c5_44 e
example : tests check_3903067399c5_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
