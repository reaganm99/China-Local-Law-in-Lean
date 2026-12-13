import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二十七条（节选）　公安机关会同区人民政府和发展改革、财政、城市管理等部门提出实行收费停放的路段、时段，报市人民政府批准后实施。
分句明示机构与承办事项
-/
def check_222aa06450e5_27 : Rule :=
  ⟨"公安机关", "会同区人民政府和发展改革、财政、城市管理等部门提出实行收费停放的路段、时段，报市人民政府批准后实施", .responsible⟩
theorem rule_222aa06450e5_27 (e : Evidence) :
    review check_222aa06450e5_27 e = finding check_222aa06450e5_27.role true ↔ e.sameCase = true ∧
    e.identity check_222aa06450e5_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_222aa06450e5_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_222aa06450e5_27.office check_222aa06450e5_27.remit = .yes :=
  seen_iff check_222aa06450e5_27 e
example : tests check_222aa06450e5_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第三十条（节选）　农业农村、林业部门依照各自职责负责城市饮用水水源保护区和准保护区植被的保护和管理，控制农药、化肥、农膜、畜禽粪便对城市饮用水水源的污染。
分句明示机构与承办事项
-/
def check_bf13622f74fc_30 : Rule :=
  ⟨"农业农村、林业部门", "依照各自职责负责城市饮用水水源保护区和准保护区植被的保护和管理，控制农药、化肥、农膜、畜禽粪便对城市饮用水水源的污染", .responsible⟩
theorem rule_bf13622f74fc_30 (e : Evidence) :
    review check_bf13622f74fc_30 e = finding check_bf13622f74fc_30.role true ↔ e.sameCase = true ∧
    e.identity check_bf13622f74fc_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf13622f74fc_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf13622f74fc_30.office check_bf13622f74fc_30.remit = .yes :=
  seen_iff check_bf13622f74fc_30 e
example : tests check_bf13622f74fc_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
