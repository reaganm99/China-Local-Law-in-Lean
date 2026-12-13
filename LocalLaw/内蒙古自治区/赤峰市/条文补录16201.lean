import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第七条（节选）　嘎查村民委员会、居民委员会协助苏木乡镇人民政府、街道办事处做好对村民、居民野外用火的日常管理。
分句明示机构与承办事项
-/
def check_467676a4929c_7 : Rule :=
  ⟨"嘎查村民委员会、居民委员会", "协助苏木乡镇人民政府、街道办事处做好对村民、居民野外用火的日常管理", .responsible⟩
theorem rule_467676a4929c_7 (e : Evidence) :
    review check_467676a4929c_7 e = finding check_467676a4929c_7.role true ↔ e.sameCase = true ∧
    e.identity check_467676a4929c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_467676a4929c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_467676a4929c_7.office check_467676a4929c_7.remit = .yes :=
  seen_iff check_467676a4929c_7 e
example : tests check_467676a4929c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
