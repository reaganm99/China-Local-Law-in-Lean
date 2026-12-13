import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第二十四条（节选）　县级以上人民政府市场监督管理、行政审批服务、人力资源社会保障、税务、海关等部门应当优化市场主体注销办理流程，依托一体化政务服务平台，设立企业注销网上服务专区，推行注销“一网通办”。
机构身份与应办事项记录
-/
def check_6c39065599ce_24 : Rule :=
  ⟨"县级以上人民政府市场监督管理、行政审批服务、人力资源社会保障、税务、海关等部门", "优化市场主体注销办理流程，依托一体化政务服务平台，设立企业注销网上服务专区，推行注销“一网通办”", .duty⟩
theorem rule_6c39065599ce_24 (e : Evidence) :
    review check_6c39065599ce_24 e = finding check_6c39065599ce_24.role true ↔ e.sameCase = true ∧
    e.identity check_6c39065599ce_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c39065599ce_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c39065599ce_24.office check_6c39065599ce_24.remit = .yes :=
  seen_iff check_6c39065599ce_24 e
example : tests check_6c39065599ce_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第四十一条（节选）　城市、县人民政府保护主管部门可以与历史建筑所有权人或者使用人签订历史建筑保护责任书，明确历史建筑的保护义务和享受补助等事项，落实历史建筑的保护责任。
机构身份与可选事项记录
-/
def check_0e7762a63ea7_41 : Rule :=
  ⟨"城市、县人民政府保护主管部门", "与历史建筑所有权人或者使用人签订历史建筑保护责任书，明确历史建筑的保护义务和享受补助等事项，落实历史建筑的保护责任", .permission⟩
theorem rule_0e7762a63ea7_41 (e : Evidence) :
    review check_0e7762a63ea7_41 e = finding check_0e7762a63ea7_41.role true ↔ e.sameCase = true ∧
    e.identity check_0e7762a63ea7_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e7762a63ea7_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e7762a63ea7_41.office check_0e7762a63ea7_41.remit = .yes :=
  seen_iff check_0e7762a63ea7_41 e
example : tests check_0e7762a63ea7_41 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第三十二条（节选）　各级残疾人联合会设立的残疾人公共就业服务机构负责为残疾人提供就业登记、失业登记等免费公共就业服务，接受本级公共就业服务机构的业务指导。
机构身份与职责记录
-/
def check_b44000a27e24_32 : Rule :=
  ⟨"各级残疾人联合会设立的残疾人公共就业服务机构", "为残疾人提供就业登记、失业登记等免费公共就业服务，接受本级公共就业服务机构的业务指导", .responsible⟩
theorem rule_b44000a27e24_32 (e : Evidence) :
    review check_b44000a27e24_32 e = finding check_b44000a27e24_32.role true ↔ e.sameCase = true ∧
    e.identity check_b44000a27e24_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b44000a27e24_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b44000a27e24_32.office check_b44000a27e24_32.remit = .yes :=
  seen_iff check_b44000a27e24_32 e
example : tests check_b44000a27e24_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第四条（节选）　地方总工会或者地方产业工会负责组织、指导、协调和实施本行政区域或者本产业的工会劳动法律监督。
机构身份与职责记录
-/
def check_6d6846166020_4 : Rule :=
  ⟨"地方总工会或者地方产业工会", "组织、指导、协调和实施本行政区域或者本产业的工会劳动法律监督", .responsible⟩
theorem rule_6d6846166020_4 (e : Evidence) :
    review check_6d6846166020_4 e = finding check_6d6846166020_4.role true ↔ e.sameCase = true ∧
    e.identity check_6d6846166020_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6d6846166020_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6d6846166020_4.office check_6d6846166020_4.remit = .yes :=
  seen_iff check_6d6846166020_4 e
example : tests check_6d6846166020_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第二十五条（节选）　受水地区人民政府或者授权部门应当按照省人民政府确定的水量分配方案，与胶东调水运行管理单位签订供用水协议，并结合当地实际，合理调整取用水方式，充分利用调水资源，逐步恢复和改善水生态环境。
机构身份与应办事项记录
-/
def check_9575b7730ced_25 : Rule :=
  ⟨"受水地区人民政府或者授权部门", "按照省人民政府确定的水量分配方案，与胶东调水运行管理单位签订供用水协议，并结合当地实际，合理调整取用水方式，充分利用调水资源，逐步恢复和改善水生态环境", .duty⟩
theorem rule_9575b7730ced_25 (e : Evidence) :
    review check_9575b7730ced_25 e = finding check_9575b7730ced_25.role true ↔ e.sameCase = true ∧
    e.identity check_9575b7730ced_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9575b7730ced_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9575b7730ced_25.office check_9575b7730ced_25.remit = .yes :=
  seen_iff check_9575b7730ced_25 e
example : tests check_9575b7730ced_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
