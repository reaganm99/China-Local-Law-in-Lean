import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当依照有关法律法规，结合本行政区域城市、乡镇、村庄规划的编制和实施情况，根据违法建设的产生时间、性质等具体情况，对本条例施行以前的违法建设进行分类处置。
机构身份与应办事项记录
-/
def check_bb257f50462f_26 : Rule :=
  ⟨"市、县（市、区）人民政府", "依照有关法律法规，结合本行政区域城市、乡镇、村庄规划的编制和实施情况，根据违法建设的产生时间、性质等具体情况，对本条例施行以前的违法建设进行分类处置", .duty⟩
theorem rule_bb257f50462f_26 (e : Evidence) :
    review check_bb257f50462f_26 e = finding check_bb257f50462f_26.role true ↔ e.sameCase = true ∧
    e.identity check_bb257f50462f_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb257f50462f_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb257f50462f_26.office check_bb257f50462f_26.remit = .yes :=
  seen_iff check_bb257f50462f_26 e
example : tests check_bb257f50462f_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
