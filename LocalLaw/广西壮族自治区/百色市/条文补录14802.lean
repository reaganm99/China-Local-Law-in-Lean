import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强市容和环境卫生执法队伍建设，配备执法装备，强化执法人员教育、培训、监督，提高执法人员素质，规范执法行为。
机构身份与应办事项记录
-/
def check_5e148edcf900_28 : Rule :=
  ⟨"市、县（市、区）人民政府", "加强市容和环境卫生执法队伍建设，配备执法装备，强化执法人员教育、培训、监督，提高执法人员素质，规范执法行为", .duty⟩
theorem rule_5e148edcf900_28 (e : Evidence) :
    review check_5e148edcf900_28 e = finding check_5e148edcf900_28.role true ↔ e.sameCase = true ∧
    e.identity check_5e148edcf900_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5e148edcf900_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5e148edcf900_28.office check_5e148edcf900_28.remit = .yes :=
  seen_iff check_5e148edcf900_28 e
example : tests check_5e148edcf900_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第八条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当依法对本行政区域内非物质文化遗产资源进行调查，建立非物质文化遗产档案和数据库，妥善保存相关实物和资料。
机构身份与应办事项记录
-/
def check_7c6bd195432b_8 : Rule :=
  ⟨"市、县（市、区）人民政府文化和旅游主管部门", "依法对本行政区域内非物质文化遗产资源进行调查，建立非物质文化遗产档案和数据库，妥善保存相关实物和资料", .duty⟩
theorem rule_7c6bd195432b_8 (e : Evidence) :
    review check_7c6bd195432b_8 e = finding check_7c6bd195432b_8.role true ↔ e.sameCase = true ∧
    e.identity check_7c6bd195432b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c6bd195432b_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c6bd195432b_8.office check_7c6bd195432b_8.remit = .yes :=
  seen_iff check_7c6bd195432b_8 e
example : tests check_7c6bd195432b_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
