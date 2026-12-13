import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第十二条（节选）　常务委员会全体会议可以设旁听席，旁听办法另行规定。
机构身份与可选事项记录
-/
def check_bc010170df86_12 : Rule :=
  ⟨"常务委员会全体会议", "设旁听席，旁听办法另行规定", .permission⟩
theorem rule_bc010170df86_12 (e : Evidence) :
    review check_bc010170df86_12 e = finding check_bc010170df86_12.role true ↔ e.sameCase = true ∧
    e.identity check_bc010170df86_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc010170df86_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc010170df86_12.office check_bc010170df86_12.remit = .yes :=
  seen_iff check_bc010170df86_12 e
example : tests check_bc010170df86_12 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第三条（节选）　市、区（县）人民政府和市人民政府所属行政执法机关负责法制工作的机构是行政执法监督机构，在本机关的领导下承办行政执法监督的具体工作，并接受上级行政执法监督机构的业务指导。
机构身份与职责记录
-/
def check_b08768e9fe3f_3 : Rule :=
  ⟨"市、区（县）人民政府和市人民政府所属行政执法机关", "法制工作的机构是行政执法监督机构，在本机关的领导下承办行政执法监督的具体工作，并接受上级行政执法监督机构的业务指导", .responsible⟩
theorem rule_b08768e9fe3f_3 (e : Evidence) :
    review check_b08768e9fe3f_3 e = finding check_b08768e9fe3f_3.role true ↔ e.sameCase = true ∧
    e.identity check_b08768e9fe3f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b08768e9fe3f_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b08768e9fe3f_3.office check_b08768e9fe3f_3.remit = .yes :=
  seen_iff check_b08768e9fe3f_3 e
example : tests check_b08768e9fe3f_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
