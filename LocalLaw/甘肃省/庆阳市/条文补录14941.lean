import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第二条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省级地方性法规相抵触的前提下，制定、修改、废止和解释城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面事项的地方性法规。
明示公共机构与工作事项核对
-/
def check_ccda66aa0b63_2 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省级地方性法规相抵触的前提下，制定、修改、废止和解释城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面事项的地方性法规", .responsible⟩
theorem rule_ccda66aa0b63_2 (e : Evidence) :
    review check_ccda66aa0b63_2 e = finding check_ccda66aa0b63_2.role true ↔ e.sameCase = true ∧
    e.identity check_ccda66aa0b63_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ccda66aa0b63_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ccda66aa0b63_2.office check_ccda66aa0b63_2.remit = .yes :=
  seen_iff check_ccda66aa0b63_2 e
example : tests check_ccda66aa0b63_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第三十条（节选）　乡（镇）人民政府对排查发现的安全隐患或者鉴定为危房的农村住房，提出整治建议，引导督促村民在有效管控安全风险基础上，采取维修加固、拆除、重建等工程措施，消除安全隐患。
明示公共机构与工作事项核对
-/
def check_f78c0f63a0fc_30 : Rule :=
  ⟨"乡（镇）人民政府", "对排查发现的安全隐患或者鉴定为危房的农村住房，提出整治建议，引导督促村民在有效管控安全风险基础上，采取维修加固、拆除、重建等工程措施，消除安全隐患", .responsible⟩
theorem rule_f78c0f63a0fc_30 (e : Evidence) :
    review check_f78c0f63a0fc_30 e = finding check_f78c0f63a0fc_30.role true ↔ e.sameCase = true ∧
    e.identity check_f78c0f63a0fc_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f78c0f63a0fc_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f78c0f63a0fc_30.office check_f78c0f63a0fc_30.remit = .yes :=
  seen_iff check_f78c0f63a0fc_30 e
example : tests check_f78c0f63a0fc_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第三十六条（节选）　市、县（区）人民政府根据需要建立董志塬保护议事协调、联合会商、应急联动等机制，全面指导、统筹协调董志塬保护工作，研究解决重大问题，协调跨部门、跨县域重大事项，督促检查相关部门重要工作的落实情况。
明示公共机构与工作事项核对
-/
def check_56798317ad8d_36 : Rule :=
  ⟨"市、县（区）人民政府", "根据需要建立董志塬保护议事协调、联合会商、应急联动等机制，全面指导、统筹协调董志塬保护工作，研究解决重大问题，协调跨部门、跨县域重大事项，督促检查相关部门重要工作的落实情况", .responsible⟩
theorem rule_56798317ad8d_36 (e : Evidence) :
    review check_56798317ad8d_36 e = finding check_56798317ad8d_36.role true ↔ e.sameCase = true ∧
    e.identity check_56798317ad8d_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56798317ad8d_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56798317ad8d_36.office check_56798317ad8d_36.remit = .yes :=
  seen_iff check_56798317ad8d_36 e
example : tests check_56798317ad8d_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
