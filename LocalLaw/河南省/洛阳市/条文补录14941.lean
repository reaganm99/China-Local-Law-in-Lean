import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第二十五条（节选）　采矿权人和扣缴义务人应于每月10日前到矿产资源补偿费征收机关分别申报上月采出的及扣缴矿产资源补偿费的矿产品的名称、产量、销售数量、销售价格和实际开采回采率等资料，办理缴纳矿产资源补偿费的有关手续，缴纳上月的矿产资源补偿费。
明示公共机构与工作事项核对
-/
def check_5a6081d19124_25 : Rule :=
  ⟨"采矿权人和扣缴义务人应于每月10日前到矿产资源补偿费征收机关", "分别申报上月采出的及扣缴矿产资源补偿费的矿产品的名称、产量、销售数量、销售价格和实际开采回采率等资料，办理缴纳矿产资源补偿费的有关手续，缴纳上月的矿产资源补偿费", .responsible⟩
theorem rule_5a6081d19124_25 (e : Evidence) :
    review check_5a6081d19124_25 e = finding check_5a6081d19124_25.role true ↔ e.sameCase = true ∧
    e.identity check_5a6081d19124_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a6081d19124_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a6081d19124_25.office check_5a6081d19124_25.remit = .yes :=
  seen_iff check_5a6081d19124_25 e
example : tests check_5a6081d19124_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
