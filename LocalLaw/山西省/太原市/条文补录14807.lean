import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当支付抬担服务费用。
机构身份与应办事项记录
-/
def check_02613bc8e383_45 : Rule :=
  ⟨"市、县（市、区）人民政府", "支付抬担服务费用", .duty⟩
theorem rule_02613bc8e383_45 (e : Evidence) :
    review check_02613bc8e383_45 e = finding check_02613bc8e383_45.role true ↔ e.sameCase = true ∧
    e.identity check_02613bc8e383_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_02613bc8e383_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_02613bc8e383_45.office check_02613bc8e383_45.remit = .yes :=
  seen_iff check_02613bc8e383_45 e
example : tests check_02613bc8e383_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第三十二条（节选）　市、县（市、区）人民政府文物主管部门应当会同有关部门依法建立博物馆信息共享机制，将博物馆的登记、备案情况以及对博物馆的违规惩戒等信息进行共享。
机构身份与应办事项记录
-/
def check_d61fdf7a08d0_32 : Rule :=
  ⟨"市、县（市、区）人民政府文物主管部门", "会同有关部门依法建立博物馆信息共享机制，将博物馆的登记、备案情况以及对博物馆的违规惩戒等信息进行共享", .duty⟩
theorem rule_d61fdf7a08d0_32 (e : Evidence) :
    review check_d61fdf7a08d0_32 e = finding check_d61fdf7a08d0_32.role true ↔ e.sameCase = true ∧
    e.identity check_d61fdf7a08d0_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d61fdf7a08d0_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d61fdf7a08d0_32.office check_d61fdf7a08d0_32.remit = .yes :=
  seen_iff check_d61fdf7a08d0_32 e
example : tests check_d61fdf7a08d0_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第八条（节选）　企业事业单位、社会团体和其他组织应当结合自身实际，积极参与文明行为促进工作，遵守文明行为规范。
机构身份与应办事项记录
-/
def check_d817394c7037_8 : Rule :=
  ⟨"企业事业单位、社会团体和其他组织", "结合自身实际，积极参与文明行为促进工作，遵守文明行为规范", .duty⟩
theorem rule_d817394c7037_8 (e : Evidence) :
    review check_d817394c7037_8 e = finding check_d817394c7037_8.role true ↔ e.sameCase = true ∧
    e.identity check_d817394c7037_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d817394c7037_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d817394c7037_8.office check_d817394c7037_8.remit = .yes :=
  seen_iff check_d817394c7037_8 e
example : tests check_d817394c7037_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
