import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第十九条（节选）　旗县级以上劳动和社会保障、人事行政主管部门负责贯彻执行有关法律、法规、政策，对人力资源市场运行情况进行监督检查，维护供求双方的合法权益，查处违法行为。
机构身份与职责记录
-/
def check_114b03176ccc_19 : Rule :=
  ⟨"旗县级以上劳动和社会保障、人事行政主管部门", "贯彻执行有关法律、法规、政策，对人力资源市场运行情况进行监督检查，维护供求双方的合法权益，查处违法行为", .responsible⟩
theorem rule_114b03176ccc_19 (e : Evidence) :
    review check_114b03176ccc_19 e = finding check_114b03176ccc_19.role true ↔ e.sameCase = true ∧
    e.identity check_114b03176ccc_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_114b03176ccc_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_114b03176ccc_19.office check_114b03176ccc_19.remit = .yes :=
  seen_iff check_114b03176ccc_19 e
example : tests check_114b03176ccc_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第七条（节选）　市、旗县区人民政府及其有关部门可以根据本地区城市功能定位、资源环境承载能力、区位条件、产业基础、产业布局、产业发展规划等相关要求，按照规定的权限和程序制定实施产业引导政策，做好要素保障，优化产业生态环境，建设现代化产业体系。
机构身份与可选事项记录
-/
def check_bdab6769688f_7 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", "根据本地区城市功能定位、资源环境承载能力、区位条件、产业基础、产业布局、产业发展规划等相关要求，按照规定的权限和程序制定实施产业引导政策，做好要素保障，优化产业生态环境，建设现代化产业体系", .permission⟩
theorem rule_bdab6769688f_7 (e : Evidence) :
    review check_bdab6769688f_7 e = finding check_bdab6769688f_7.role true ↔ e.sameCase = true ∧
    e.identity check_bdab6769688f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bdab6769688f_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bdab6769688f_7.office check_bdab6769688f_7.remit = .yes :=
  seen_iff check_bdab6769688f_7 e
example : tests check_bdab6769688f_7 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第四条（节选）　市人民政府负责全市城镇开发边界的管理工作，并具体负责昆都仑区、青山区、东河区、九原区、稀土高新技术产业开发区、白云鄂博矿区、石拐区喜桂图新区、土默特右旗萨拉齐镇、达尔罕茂明安联合旗百灵庙镇、固阳县金山镇以及经依法批准设立的各类独立开发区（工业园区）的开发边界管理工作。
机构身份与职责记录
-/
def check_6b6085fcc2d8_4 : Rule :=
  ⟨"市人民政府", "全市城镇开发边界的管理工作，并具体负责昆都仑区、青山区、东河区、九原区、稀土高新技术产业开发区、白云鄂博矿区、石拐区喜桂图新区、土默特右旗萨拉齐镇、达尔罕茂明安联合旗百灵庙镇、固阳县金山镇以及经依法批准设立的各类独立开发区（工业园区）的开发边界管理工作", .responsible⟩
theorem rule_6b6085fcc2d8_4 (e : Evidence) :
    review check_6b6085fcc2d8_4 e = finding check_6b6085fcc2d8_4.role true ↔ e.sameCase = true ∧
    e.identity check_6b6085fcc2d8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b6085fcc2d8_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b6085fcc2d8_4.office check_6b6085fcc2d8_4.remit = .yes :=
  seen_iff check_6b6085fcc2d8_4 e
example : tests check_6b6085fcc2d8_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十三条（节选）　市、旗县区人民政府市政设施主管部门负责协调城市道路相关设施的建设管理，建立相应的协调工作机制。
机构身份与职责记录
-/
def check_2adbdcce9b70_33 : Rule :=
  ⟨"市、旗县区人民政府市政设施主管部门", "协调城市道路相关设施的建设管理，建立相应的协调工作机制", .responsible⟩
theorem rule_2adbdcce9b70_33 (e : Evidence) :
    review check_2adbdcce9b70_33 e = finding check_2adbdcce9b70_33.role true ↔ e.sameCase = true ∧
    e.identity check_2adbdcce9b70_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2adbdcce9b70_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2adbdcce9b70_33.office check_2adbdcce9b70_33.remit = .yes :=
  seen_iff check_2adbdcce9b70_33 e
example : tests check_2adbdcce9b70_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
