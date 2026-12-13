import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第三十二条（节选）　湄洲岛管委会、湄洲湾北岸管委会和县（区）街道办事处根据市、县（区）人民政府的授权，依照本条例做好中小学校、幼儿园的规划、建设工作。
明示公共机构与工作事项核对
-/
def check_cd641ea89486_32 : Rule :=
  ⟨"湄洲岛管委会、湄洲湾北岸管委会和县（区）街道办事处", "根据市、县（区）人民政府的授权，依照本条例做好中小学校、幼儿园的规划、建设工作", .responsible⟩
theorem rule_cd641ea89486_32 (e : Evidence) :
    review check_cd641ea89486_32 e = finding check_cd641ea89486_32.role true ↔ e.sameCase = true ∧
    e.identity check_cd641ea89486_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd641ea89486_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd641ea89486_32.office check_cd641ea89486_32.remit = .yes :=
  seen_iff check_cd641ea89486_32 e
example : tests check_cd641ea89486_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
