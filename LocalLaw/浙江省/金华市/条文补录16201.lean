import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第三条（节选）　本市城市建成区和县人民政府所在地镇、中心镇建成区及经济开发区、工业园区等实行城市化管理的区域以及市、县（市、区）人民政府划定并公布的其他区域，为重点管理区。
分句明示机构与承办事项
-/
def check_4b009fa80391_3 : Rule :=
  ⟨"本市城市建成区和县人民政府所在地镇、中心镇建成区及经济开发区、工业园区等实行城市化管理的区域以及市、县（市、区）人民政府", "划定并公布的其他区域，为重点管理区", .responsible⟩
theorem rule_4b009fa80391_3 (e : Evidence) :
    review check_4b009fa80391_3 e = finding check_4b009fa80391_3.role true ↔ e.sameCase = true ∧
    e.identity check_4b009fa80391_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b009fa80391_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b009fa80391_3.office check_4b009fa80391_3.remit = .yes :=
  seen_iff check_4b009fa80391_3 e
example : tests check_4b009fa80391_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
