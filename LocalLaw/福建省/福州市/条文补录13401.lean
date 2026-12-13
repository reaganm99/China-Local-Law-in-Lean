import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第七十条（节选）　常务委员会可以选取调整对象具体、法律关系清晰、便于操作执行等的立法事项，以不分章节、短小精悍、务实管用的“小切口”形式进行专门立法。
机构身份与可选事项记录
-/
def check_9a18f0e06cd7_70 : Rule :=
  ⟨"常务委员会", "选取调整对象具体、法律关系清晰、便于操作执行等的立法事项，以不分章节、短小精悍、务实管用的“小切口”形式进行专门立法", .permission⟩
theorem rule_9a18f0e06cd7_70 (e : Evidence) :
    review check_9a18f0e06cd7_70 e = finding check_9a18f0e06cd7_70.role true ↔ e.sameCase = true ∧
    e.identity check_9a18f0e06cd7_70.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a18f0e06cd7_70.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a18f0e06cd7_70.office check_9a18f0e06cd7_70.remit = .yes :=
  seen_iff check_9a18f0e06cd7_70 e
example : tests check_9a18f0e06cd7_70 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第七条（节选）　机关、团体、企事业单位负责对本单位控制吸烟工作的日常监督管理。
机构身份与职责记录
-/
def check_c628b85c2c8b_7 : Rule :=
  ⟨"机关、团体、企事业单位", "对本单位控制吸烟工作的日常监督管理", .responsible⟩
theorem rule_c628b85c2c8b_7 (e : Evidence) :
    review check_c628b85c2c8b_7 e = finding check_c628b85c2c8b_7.role true ↔ e.sameCase = true ∧
    e.identity check_c628b85c2c8b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c628b85c2c8b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c628b85c2c8b_7.office check_c628b85c2c8b_7.remit = .yes :=
  seen_iff check_c628b85c2c8b_7 e
example : tests check_c628b85c2c8b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第二十条（节选）　市、县（市、区）人民政府应当推进“非遗进古厝”活态传承，支持公民、法人和其他组织开展非物质文化遗产技艺表演、作品展示、特色文化体验等，宣传展示非物质文化遗产项目，挖掘和弘扬古厝文化内涵，植入文化产业，开发文化创意产品。
机构身份与应办事项记录
-/
def check_f3a21e21da68_20 : Rule :=
  ⟨"市、县（市、区）人民政府", "推进“非遗进古厝”活态传承，支持公民、法人和其他组织开展非物质文化遗产技艺表演、作品展示、特色文化体验等，宣传展示非物质文化遗产项目，挖掘和弘扬古厝文化内涵，植入文化产业，开发文化创意产品", .duty⟩
theorem rule_f3a21e21da68_20 (e : Evidence) :
    review check_f3a21e21da68_20 e = finding check_f3a21e21da68_20.role true ↔ e.sameCase = true ∧
    e.identity check_f3a21e21da68_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f3a21e21da68_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f3a21e21da68_20.office check_f3a21e21da68_20.remit = .yes :=
  seen_iff check_f3a21e21da68_20 e
example : tests check_f3a21e21da68_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
