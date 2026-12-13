import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九十二条（节选）　制定机关应当在两个月内研究提出是否修改或者废止的意见，并向法制委员会、有关的专门委员会或者常务委员会法制工作机构反馈。
机构身份与应办事项记录
-/
def check_11d725c005da_92 : Rule :=
  ⟨"制定机关", "在两个月内研究提出是否修改或者废止的意见，并向法制委员会、有关的专门委员会或者常务委员会法制工作机构反馈", .duty⟩
theorem rule_11d725c005da_92 (e : Evidence) :
    review check_11d725c005da_92 e = finding check_11d725c005da_92.role true ↔ e.sameCase = true ∧
    e.identity check_11d725c005da_92.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11d725c005da_92.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11d725c005da_92.office check_11d725c005da_92.remit = .yes :=
  seen_iff check_11d725c005da_92 e
example : tests check_11d725c005da_92 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第二十七条（节选）　市、县（区）住房和城乡建设主管部门负责会同其他有关部门，制定海绵城市设施运行维护具体管理办法。
机构身份与职责记录
-/
def check_bf5663d9e07e_27 : Rule :=
  ⟨"市、县（区）住房和城乡建设主管部门", "会同其他有关部门，制定海绵城市设施运行维护具体管理办法", .responsible⟩
theorem rule_bf5663d9e07e_27 (e : Evidence) :
    review check_bf5663d9e07e_27 e = finding check_bf5663d9e07e_27.role true ↔ e.sameCase = true ∧
    e.identity check_bf5663d9e07e_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf5663d9e07e_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf5663d9e07e_27.office check_bf5663d9e07e_27.remit = .yes :=
  seen_iff check_bf5663d9e07e_27 e
example : tests check_bf5663d9e07e_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
