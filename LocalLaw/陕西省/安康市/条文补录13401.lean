import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当依托传统文化和生态旅游资源，举办“中国安康汉江龙舟节”等特色活动，培育特色生态旅游品牌。
机构身份与应办事项记录
-/
def check_4bfbf97d6eb8_27 : Rule :=
  ⟨"市、县（市、区）人民政府", "依托传统文化和生态旅游资源，举办“中国安康汉江龙舟节”等特色活动，培育特色生态旅游品牌", .duty⟩
theorem rule_4bfbf97d6eb8_27 (e : Evidence) :
    review check_4bfbf97d6eb8_27 e = finding check_4bfbf97d6eb8_27.role true ↔ e.sameCase = true ∧
    e.identity check_4bfbf97d6eb8_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4bfbf97d6eb8_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4bfbf97d6eb8_27.office check_4bfbf97d6eb8_27.remit = .yes :=
  seen_iff check_4bfbf97d6eb8_27 e
example : tests check_4bfbf97d6eb8_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第六条（节选）　市、县（市、区）宣传部门负责协调指导红色文化遗存的保护利用，建立红色文化遗存保护利用工作机制。
机构身份与职责记录
-/
def check_279066df337a_6 : Rule :=
  ⟨"市、县（市、区）宣传部门", "协调指导红色文化遗存的保护利用，建立红色文化遗存保护利用工作机制", .responsible⟩
theorem rule_279066df337a_6 (e : Evidence) :
    review check_279066df337a_6 e = finding check_279066df337a_6.role true ↔ e.sameCase = true ∧
    e.identity check_279066df337a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_279066df337a_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_279066df337a_6.office check_279066df337a_6.remit = .yes :=
  seen_iff check_279066df337a_6 e
example : tests check_279066df337a_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
