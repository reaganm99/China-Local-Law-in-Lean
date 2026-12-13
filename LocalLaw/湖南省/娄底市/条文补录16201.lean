import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第四十三条（节选）　市人民政府与邵阳市、益阳市人民政府共同加强三市资江流域自然资源破坏、生态环境污染、生态系统损害等方面的行政执法协作，统一处罚裁量基准，定期开展联合执法。
分句明示机构与承办事项
-/
def check_38abec50d712_43 : Rule :=
  ⟨"市人民政府与邵阳市、益阳市人民政府", "共同加强三市资江流域自然资源破坏、生态环境污染、生态系统损害等方面的行政执法协作，统一处罚裁量基准，定期开展联合执法", .responsible⟩
theorem rule_38abec50d712_43 (e : Evidence) :
    review check_38abec50d712_43 e = finding check_38abec50d712_43.role true ↔ e.sameCase = true ∧
    e.identity check_38abec50d712_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_38abec50d712_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_38abec50d712_43.office check_38abec50d712_43.remit = .yes :=
  seen_iff check_38abec50d712_43 e
example : tests check_38abec50d712_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
