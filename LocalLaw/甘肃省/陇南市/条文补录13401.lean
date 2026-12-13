import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二十七条（节选）　市人民政府、宕昌县人民政府应当积极争取专项资金，拓宽投融资渠道，鼓励和支持社会力量、民间资金参与，加强对哈达铺红军长征旧址的保护和传承利用。
机构身份与应办事项记录
-/
def check_df932d460ccb_27 : Rule :=
  ⟨"市人民政府、宕昌县人民政府", "积极争取专项资金，拓宽投融资渠道，鼓励和支持社会力量、民间资金参与，加强对哈达铺红军长征旧址的保护和传承利用", .duty⟩
theorem rule_df932d460ccb_27 (e : Evidence) :
    review check_df932d460ccb_27 e = finding check_df932d460ccb_27.role true ↔ e.sameCase = true ∧
    e.identity check_df932d460ccb_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df932d460ccb_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df932d460ccb_27.office check_df932d460ccb_27.remit = .yes :=
  seen_iff check_df932d460ccb_27 e
example : tests check_df932d460ccb_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
