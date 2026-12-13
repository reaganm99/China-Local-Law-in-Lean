import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第二十五条（节选）　乡（镇）人民政府、街道办事处负责本区域内建筑垃圾的日常管理，村（居）民委员会协助做好相关工作。
机构身份与职责记录
-/
def check_2d4b794c1475_25 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "本区域内建筑垃圾的日常管理，村（居）民委员会协助做好相关工作", .responsible⟩
theorem rule_2d4b794c1475_25 (e : Evidence) :
    review check_2d4b794c1475_25 e = finding check_2d4b794c1475_25.role true ↔ e.sameCase = true ∧
    e.identity check_2d4b794c1475_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d4b794c1475_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d4b794c1475_25.office check_2d4b794c1475_25.remit = .yes :=
  seen_iff check_2d4b794c1475_25 e
example : tests check_2d4b794c1475_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第五条（节选）　市、县（市、区）精神文明建设指导委员会负责统筹推进本行政区域内的文明行为促进工作。
机构身份与职责记录
-/
def check_ebc49b155cab_5 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会", "统筹推进本行政区域内的文明行为促进工作", .responsible⟩
theorem rule_ebc49b155cab_5 (e : Evidence) :
    review check_ebc49b155cab_5 e = finding check_ebc49b155cab_5.role true ↔ e.sameCase = true ∧
    e.identity check_ebc49b155cab_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebc49b155cab_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebc49b155cab_5.office check_ebc49b155cab_5.remit = .yes :=
  seen_iff check_ebc49b155cab_5 e
example : tests check_ebc49b155cab_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
