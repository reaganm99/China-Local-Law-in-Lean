import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第六条（节选）　公安机关负责实施对养犬的监督管理，承担养犬登记，建立养犬管理信息系统，监管犬只收容场所，捕捉无主犬，捕杀狂犬，依法查处无证养犬、饲养犬只干扰他人生活、放任或者驱使犬只恐吓伤害他人等违法行为。
同一办理主体的机构身份与职责记录
-/
def check_8d0b85326c95_6 : Rule :=
  ⟨"公安机关", "实施对养犬的监督管理，承担养犬登记，建立养犬管理信息系统，监管犬只收容场所，捕捉无主犬，捕杀狂犬，依法查处无证养犬、饲养犬只干扰他人生活、放任或者驱使犬只恐吓伤害他人等违法行为", .responsible⟩
theorem rule_8d0b85326c95_6 (e : Evidence) :
    review check_8d0b85326c95_6 e = finding check_8d0b85326c95_6.role true ↔ e.sameCase = true ∧
    e.identity check_8d0b85326c95_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8d0b85326c95_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8d0b85326c95_6.office check_8d0b85326c95_6.remit = .yes :=
  seen_iff check_8d0b85326c95_6 e
example : tests check_8d0b85326c95_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
