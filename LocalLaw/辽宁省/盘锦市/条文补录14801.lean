import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第四条（节选）　镇人民政府、街道办事处负责所辖区域内的城乡容貌和环境卫生管理工作，对本区域范围内的城乡容貌和环境卫生管理工作进行协调、监督和检查，督促单位和个人履行维护城乡容貌和环境卫生义务。
机构身份与职责记录
-/
def check_7431e7d7edf4_4 : Rule :=
  ⟨"镇人民政府、街道办事处", "所辖区域内的城乡容貌和环境卫生管理工作，对本区域范围内的城乡容貌和环境卫生管理工作进行协调、监督和检查，督促单位和个人履行维护城乡容貌和环境卫生义务", .responsible⟩
theorem rule_7431e7d7edf4_4 (e : Evidence) :
    review check_7431e7d7edf4_4 e = finding check_7431e7d7edf4_4.role true ↔ e.sameCase = true ∧
    e.identity check_7431e7d7edf4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7431e7d7edf4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7431e7d7edf4_4.office check_7431e7d7edf4_4.remit = .yes :=
  seen_iff check_7431e7d7edf4_4 e
example : tests check_7431e7d7edf4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
