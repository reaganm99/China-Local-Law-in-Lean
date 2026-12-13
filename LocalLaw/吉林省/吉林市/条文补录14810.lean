import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第五条（节选）　市节能监察机构负责工业节能的日常监督检查工作。
机构身份与职责记录
-/
def check_0939d49d0a2d_5 : Rule :=
  ⟨"市节能监察机构", "工业节能的日常监督检查工作", .responsible⟩
theorem rule_0939d49d0a2d_5 (e : Evidence) :
    review check_0939d49d0a2d_5 e = finding check_0939d49d0a2d_5.role true ↔ e.sameCase = true ∧
    e.identity check_0939d49d0a2d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0939d49d0a2d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0939d49d0a2d_5.office check_0939d49d0a2d_5.remit = .yes :=
  seen_iff check_0939d49d0a2d_5 e
example : tests check_0939d49d0a2d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第八条（节选）　市、县（市）区人民政府和开发区管委会及用能单位应当对在工业节能工作中取得显著成绩的单位和个人给予表彰、奖励。
机构身份与应办事项记录
-/
def check_0939d49d0a2d_8 : Rule :=
  ⟨"市、县（市）区人民政府和开发区管委会及用能单位", "对在工业节能工作中取得显著成绩的单位和个人给予表彰、奖励", .duty⟩
theorem rule_0939d49d0a2d_8 (e : Evidence) :
    review check_0939d49d0a2d_8 e = finding check_0939d49d0a2d_8.role true ↔ e.sameCase = true ∧
    e.identity check_0939d49d0a2d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0939d49d0a2d_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0939d49d0a2d_8.office check_0939d49d0a2d_8.remit = .yes :=
  seen_iff check_0939d49d0a2d_8 e
example : tests check_0939d49d0a2d_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第九条（节选）　市、县（市）区人民政府和开发区管委会及用能单位应当组织好节能宣传活动，加强日常节能宣传和培训教育。
机构身份与应办事项记录
-/
def check_0939d49d0a2d_9 : Rule :=
  ⟨"市、县（市）区人民政府和开发区管委会及用能单位", "组织好节能宣传活动，加强日常节能宣传和培训教育", .duty⟩
theorem rule_0939d49d0a2d_9 (e : Evidence) :
    review check_0939d49d0a2d_9 e = finding check_0939d49d0a2d_9.role true ↔ e.sameCase = true ∧
    e.identity check_0939d49d0a2d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0939d49d0a2d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0939d49d0a2d_9.office check_0939d49d0a2d_9.remit = .yes :=
  seen_iff check_0939d49d0a2d_9 e
example : tests check_0939d49d0a2d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第二十三条（节选）　能源生产、经营单位不得向社会、本单位职工无偿提供或者低价销售能源。
机构身份与禁止事项记录
-/
def check_0939d49d0a2d_23 : Rule :=
  ⟨"能源生产、经营单位", "向社会、本单位职工无偿提供或者低价销售能源", .prohibition⟩
theorem rule_0939d49d0a2d_23 (e : Evidence) :
    review check_0939d49d0a2d_23 e = finding check_0939d49d0a2d_23.role true ↔ e.sameCase = true ∧
    e.identity check_0939d49d0a2d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0939d49d0a2d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0939d49d0a2d_23.office check_0939d49d0a2d_23.remit = .yes :=
  seen_iff check_0939d49d0a2d_23 e
example : tests check_0939d49d0a2d_23 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
