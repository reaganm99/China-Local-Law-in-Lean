import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第二十三条（节选）　市、县（区）林业、科技、人社、市场监管等主管部门应当依托国家林草局国际竹藤中心、高校、科研单位、企业等，鼓励成立汉中藤编研究机构，着力打造“产学研”一体化平台。
机构身份与应办事项记录
-/
def check_b990a0f55b61_23 : Rule :=
  ⟨"市、县（区）林业、科技、人社、市场监管等主管部门", "依托国家林草局国际竹藤中心、高校、科研单位、企业等，鼓励成立汉中藤编研究机构，着力打造“产学研”一体化平台", .duty⟩
theorem rule_b990a0f55b61_23 (e : Evidence) :
    review check_b990a0f55b61_23 e = finding check_b990a0f55b61_23.role true ↔ e.sameCase = true ∧
    e.identity check_b990a0f55b61_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b990a0f55b61_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b990a0f55b61_23.office check_b990a0f55b61_23.remit = .yes :=
  seen_iff check_b990a0f55b61_23 e
example : tests check_b990a0f55b61_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第三十二条（节选）　市、县（区）人民政府可以结合实际情况，根据本条例制定实施办法。
机构身份与可选事项记录
-/
def check_b990a0f55b61_32 : Rule :=
  ⟨"市、县（区）人民政府", "结合实际情况，根据本条例制定实施办法", .permission⟩
theorem rule_b990a0f55b61_32 (e : Evidence) :
    review check_b990a0f55b61_32 e = finding check_b990a0f55b61_32.role true ↔ e.sameCase = true ∧
    e.identity check_b990a0f55b61_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b990a0f55b61_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b990a0f55b61_32.office check_b990a0f55b61_32.remit = .yes :=
  seen_iff check_b990a0f55b61_32 e
example : tests check_b990a0f55b61_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
