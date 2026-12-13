import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第七十条（节选）　常务委员会可以选取调整对象具体、法律关系清晰、便于操作执行等的立法事项，以不分章节、短小精悍、务实管用的“小切口”形式进行专门立法。
机构身份与可选事项记录
-/
def check_b974e8d83f89_70 : Rule :=
  ⟨"常务委员会", "选取调整对象具体、法律关系清晰、便于操作执行等的立法事项，以不分章节、短小精悍、务实管用的“小切口”形式进行专门立法", .permission⟩
theorem rule_b974e8d83f89_70 (e : Evidence) :
    review check_b974e8d83f89_70 e = finding check_b974e8d83f89_70.role true ↔ e.sameCase = true ∧
    e.identity check_b974e8d83f89_70.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b974e8d83f89_70.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b974e8d83f89_70.office check_b974e8d83f89_70.remit = .yes :=
  seen_iff check_b974e8d83f89_70 e
example : tests check_b974e8d83f89_70 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第四条（节选）　市人民政府及其有关主管部门负责对长汀历史文化名城的保护管理工作进行监督和指导，并根据实际情况依法给予相关政策支持。
机构身份与职责记录
-/
def check_2a2e8e301f15_4 : Rule :=
  ⟨"市人民政府及其有关主管部门", "对长汀历史文化名城的保护管理工作进行监督和指导，并根据实际情况依法给予相关政策支持", .responsible⟩
theorem rule_2a2e8e301f15_4 (e : Evidence) :
    review check_2a2e8e301f15_4 e = finding check_2a2e8e301f15_4.role true ↔ e.sameCase = true ∧
    e.identity check_2a2e8e301f15_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a2e8e301f15_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a2e8e301f15_4.office check_2a2e8e301f15_4.remit = .yes :=
  seen_iff check_2a2e8e301f15_4 e
example : tests check_2a2e8e301f15_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第十二条（节选）　县、乡（镇）人民政府应当合理开发利用水土流失区的水土资源，加强水土流失区自然生态系统保护和修复工作，按照水土流失区生态文明建设规划，采取封育保护、自然修复、改善林分结构等措施，组织单位和个人植树造林，扩大森林覆盖面积，提高森林质量，增加和保护植被，预防和减轻水土流失。
机构身份与应办事项记录
-/
def check_02ca895d971c_12 : Rule :=
  ⟨"县、乡（镇）人民政府", "合理开发利用水土流失区的水土资源，加强水土流失区自然生态系统保护和修复工作，按照水土流失区生态文明建设规划，采取封育保护、自然修复、改善林分结构等措施，组织单位和个人植树造林，扩大森林覆盖面积，提高森林质量，增加和保护植被，预防和减轻水土流失", .duty⟩
theorem rule_02ca895d971c_12 (e : Evidence) :
    review check_02ca895d971c_12 e = finding check_02ca895d971c_12.role true ↔ e.sameCase = true ∧
    e.identity check_02ca895d971c_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_02ca895d971c_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_02ca895d971c_12.office check_02ca895d971c_12.remit = .yes :=
  seen_iff check_02ca895d971c_12 e
example : tests check_02ca895d971c_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
