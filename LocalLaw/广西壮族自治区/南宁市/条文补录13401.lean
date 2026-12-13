import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第十一条（节选）　市、县（市、区）人民政府应当实施“会展+”战略，加快会展业与主导产业、战略性新兴产业和现代服务业深度融合，打造和培育与本地重点产业联动的会展项目，推动会展业与制造、商贸、文化、旅游、体育等产业融合发展。
机构身份与应办事项记录
-/
def check_b283db976a91_11 : Rule :=
  ⟨"市、县（市、区）人民政府", "实施“会展+”战略，加快会展业与主导产业、战略性新兴产业和现代服务业深度融合，打造和培育与本地重点产业联动的会展项目，推动会展业与制造、商贸、文化、旅游、体育等产业融合发展", .duty⟩
theorem rule_b283db976a91_11 (e : Evidence) :
    review check_b283db976a91_11 e = finding check_b283db976a91_11.role true ↔ e.sameCase = true ∧
    e.identity check_b283db976a91_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b283db976a91_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b283db976a91_11.office check_b283db976a91_11.remit = .yes :=
  seen_iff check_b283db976a91_11 e
example : tests check_b283db976a91_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第二十二条（节选）　市、县（区）林业行政主管部门负责统一组织公益林管护，制定管护措施，落实管护责任人。
机构身份与职责记录
-/
def check_849f0217b32c_22 : Rule :=
  ⟨"市、县（区）林业行政主管部门", "统一组织公益林管护，制定管护措施，落实管护责任人", .responsible⟩
theorem rule_849f0217b32c_22 (e : Evidence) :
    review check_849f0217b32c_22 e = finding check_849f0217b32c_22.role true ↔ e.sameCase = true ∧
    e.identity check_849f0217b32c_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_849f0217b32c_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_849f0217b32c_22.office check_849f0217b32c_22.remit = .yes :=
  seen_iff check_849f0217b32c_22 e
example : tests check_849f0217b32c_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
