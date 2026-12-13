import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第七条（节选）　省人民政府农业农村主管部门负责组织对农作物种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用工作，定期公布全省可供利用的农作物种质资源目录，向社会推荐优异种质资源。
明示公共机构与工作事项核对
-/
def check_d9e6a14006ed_7 : Rule :=
  ⟨"省人民政府农业农村主管部门", "负责组织对农作物种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用工作，定期公布全省可供利用的农作物种质资源目录，向社会推荐优异种质资源", .responsible⟩
theorem rule_d9e6a14006ed_7 (e : Evidence) :
    review check_d9e6a14006ed_7 e = finding check_d9e6a14006ed_7.role true ↔ e.sameCase = true ∧
    e.identity check_d9e6a14006ed_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d9e6a14006ed_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d9e6a14006ed_7.office check_d9e6a14006ed_7.remit = .yes :=
  seen_iff check_d9e6a14006ed_7 e
example : tests check_d9e6a14006ed_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第八条（节选）　省人民政府林业主管部门负责组织对林木种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用工作，定期公布全省可供利用的林木种质资源目录，向社会推荐优良林木种质资源。
明示公共机构与工作事项核对
-/
def check_b74b4ce88ee8_8 : Rule :=
  ⟨"省人民政府林业主管部门", "负责组织对林木种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用工作，定期公布全省可供利用的林木种质资源目录，向社会推荐优良林木种质资源", .responsible⟩
theorem rule_b74b4ce88ee8_8 (e : Evidence) :
    review check_b74b4ce88ee8_8 e = finding check_b74b4ce88ee8_8.role true ↔ e.sameCase = true ∧
    e.identity check_b74b4ce88ee8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b74b4ce88ee8_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b74b4ce88ee8_8.office check_b74b4ce88ee8_8.remit = .yes :=
  seen_iff check_b74b4ce88ee8_8 e
example : tests check_b74b4ce88ee8_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
