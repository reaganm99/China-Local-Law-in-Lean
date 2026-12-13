import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8
原文节选
第三条（节选）　保靖县人民政府应当对古茶园设置界桩（碑）和保护标志，对单株古茶树设置标志牌，进行挂牌保护，对不同树龄的古茶树按相应等级分级保护。
机构身份与应办事项记录
-/
def check_146111f2e3c5_3 : Rule :=
  ⟨"保靖县人民政府", "对古茶园设置界桩（碑）和保护标志，对单株古茶树设置标志牌，进行挂牌保护，对不同树龄的古茶树按相应等级分级保护", .duty⟩
theorem rule_146111f2e3c5_3 (e : Evidence) :
    review check_146111f2e3c5_3 e = finding check_146111f2e3c5_3.role true ↔ e.sameCase = true ∧
    e.identity check_146111f2e3c5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_146111f2e3c5_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_146111f2e3c5_3.office check_146111f2e3c5_3.remit = .yes :=
  seen_iff check_146111f2e3c5_3 e
example : tests check_146111f2e3c5_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
