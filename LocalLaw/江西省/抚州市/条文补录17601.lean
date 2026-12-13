import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第四条（节选）　市、县（区）人民政府城市管理部门负责依法查处饲养和经营犬只过程中影响市容和环境卫生的行为。
同一办理主体的机构身份与职责记录
-/
def check_ed088fda0b03_4 : Rule :=
  ⟨"市、县（区）人民政府城市管理部门", "依法查处饲养和经营犬只过程中影响市容和环境卫生的行为", .responsible⟩
theorem rule_ed088fda0b03_4 (e : Evidence) :
    review check_ed088fda0b03_4 e = finding check_ed088fda0b03_4.role true ↔ e.sameCase = true ∧
    e.identity check_ed088fda0b03_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed088fda0b03_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed088fda0b03_4.office check_ed088fda0b03_4.remit = .yes :=
  seen_iff check_ed088fda0b03_4 e
example : tests check_ed088fda0b03_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
