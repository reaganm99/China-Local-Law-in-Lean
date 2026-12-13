import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第十一条（节选）　市、县（市、区）国土资源主管部门监督管理违法用地建（构）筑物拆除工程、矿产开采和矿山地质环境治理项目、未供应且未临时使用的建设用地的裸露地面等扬尘污染防治工作。
明示公共机构与工作事项核对
-/
def check_c3575f281dbf_11 : Rule :=
  ⟨"市、县（市、区）国土资源主管部门", "监督管理违法用地建（构）筑物拆除工程、矿产开采和矿山地质环境治理项目、未供应且未临时使用的建设用地的裸露地面等扬尘污染防治工作", .responsible⟩
theorem rule_c3575f281dbf_11 (e : Evidence) :
    review check_c3575f281dbf_11 e = finding check_c3575f281dbf_11.role true ↔ e.sameCase = true ∧
    e.identity check_c3575f281dbf_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c3575f281dbf_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c3575f281dbf_11.office check_c3575f281dbf_11.remit = .yes :=
  seen_iff check_c3575f281dbf_11 e
example : tests check_c3575f281dbf_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第十四条（节选）　市、县（市、区）公安机关交通管理部门负责设定建筑垃圾和工程渣土运输车辆禁行、限行的区域和时间，依法查处道路交通违法行为。
明示公共机构与工作事项核对
-/
def check_c3575f281dbf_14 : Rule :=
  ⟨"市、县（市、区）公安机关交通管理部门", "负责设定建筑垃圾和工程渣土运输车辆禁行、限行的区域和时间，依法查处道路交通违法行为", .responsible⟩
theorem rule_c3575f281dbf_14 (e : Evidence) :
    review check_c3575f281dbf_14 e = finding check_c3575f281dbf_14.role true ↔ e.sameCase = true ∧
    e.identity check_c3575f281dbf_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c3575f281dbf_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c3575f281dbf_14.office check_c3575f281dbf_14.remit = .yes :=
  seen_iff check_c3575f281dbf_14 e
example : tests check_c3575f281dbf_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
