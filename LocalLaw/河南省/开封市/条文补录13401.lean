import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第三十二条（节选）　城市饮用水水源保护区所在地的区人民政府及其相关部门、乡人民政府或者街道办事处负责督促指导保护区内居民和单位采取措施防止城市饮用水水源污染，制止对城市饮用水水源有污染的建设活动，做好保护区内生活废弃物的处置工作。
机构身份与职责记录
-/
def check_bf13622f74fc_32 : Rule :=
  ⟨"城市饮用水水源保护区所在地的区人民政府及其相关部门、乡人民政府或者街道办事处", "督促指导保护区内居民和单位采取措施防止城市饮用水水源污染，制止对城市饮用水水源有污染的建设活动，做好保护区内生活废弃物的处置工作", .responsible⟩
theorem rule_bf13622f74fc_32 (e : Evidence) :
    review check_bf13622f74fc_32 e = finding check_bf13622f74fc_32.role true ↔ e.sameCase = true ∧
    e.identity check_bf13622f74fc_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf13622f74fc_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf13622f74fc_32.office check_bf13622f74fc_32.remit = .yes :=
  seen_iff check_bf13622f74fc_32 e
example : tests check_bf13622f74fc_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
