import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第三十五条（节选）　县级以上人民政府主管农业机械化工作的部门依法负责农业机械及其驾驶、操作人员的安全监督管理工作，其所属的农机安全监理机构具体实施农业机械及其驾驶、操作人员的安全监督管理工作。
机构身份与职责记录
-/
def check_b56e1dea9421_35 : Rule :=
  ⟨"县级以上人民政府", "农业机械化工作的部门依法负责农业机械及其驾驶、操作人员的安全监督管理工作，其所属的农机安全监理机构具体实施农业机械及其驾驶、操作人员的安全监督管理工作", .responsible⟩
theorem rule_b56e1dea9421_35 (e : Evidence) :
    review check_b56e1dea9421_35 e = finding check_b56e1dea9421_35.role true ↔ e.sameCase = true ∧
    e.identity check_b56e1dea9421_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b56e1dea9421_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b56e1dea9421_35.office check_b56e1dea9421_35.remit = .yes :=
  seen_iff check_b56e1dea9421_35 e
example : tests check_b56e1dea9421_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第十八条（节选）　设区的市、县（市、区）人民政府确定的部门和单位负责城乡道路、地下通道、桥梁、广场等公共区域的清扫、保洁，以及生活垃圾的收集、运输和处理。
机构身份与职责记录
-/
def check_6a364033d690_18 : Rule :=
  ⟨"设区的市、县（市、区）人民政府确定的部门和单位", "城乡道路、地下通道、桥梁、广场等公共区域的清扫、保洁，以及生活垃圾的收集、运输和处理", .responsible⟩
theorem rule_6a364033d690_18 (e : Evidence) :
    review check_6a364033d690_18 e = finding check_6a364033d690_18.role true ↔ e.sameCase = true ∧
    e.identity check_6a364033d690_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6a364033d690_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6a364033d690_18.office check_6a364033d690_18.remit = .yes :=
  seen_iff check_6a364033d690_18 e
example : tests check_6a364033d690_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第二十四条（节选）　瓶装液化石油气经营企业负责维护、更新瓶装液化石油气气瓶及配套的减压阀、自动切断阀，用户负责维护、更新连接管、燃烧器具等设施。
机构身份与职责记录
-/
def check_4af4c06e380b_24 : Rule :=
  ⟨"瓶装液化石油气经营企业", "维护、更新瓶装液化石油气气瓶及配套的减压阀、自动切断阀，用户负责维护、更新连接管、燃烧器具等设施", .responsible⟩
theorem rule_4af4c06e380b_24 (e : Evidence) :
    review check_4af4c06e380b_24 e = finding check_4af4c06e380b_24.role true ↔ e.sameCase = true ∧
    e.identity check_4af4c06e380b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4af4c06e380b_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4af4c06e380b_24.office check_4af4c06e380b_24.remit = .yes :=
  seen_iff check_4af4c06e380b_24 e
example : tests check_4af4c06e380b_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第三十二条（节选）　设区的市、县(市)人民政府应当结合城市更新和城镇老旧小区改造，有序推动既有民用建筑绿色化改造，提升既有建筑的综合性能。
机构身份与应办事项记录
-/
def check_604cbc00275b_32 : Rule :=
  ⟨"设区的市、县(市)人民政府", "结合城市更新和城镇老旧小区改造，有序推动既有民用建筑绿色化改造，提升既有建筑的综合性能", .duty⟩
theorem rule_604cbc00275b_32 (e : Evidence) :
    review check_604cbc00275b_32 e = finding check_604cbc00275b_32.role true ↔ e.sameCase = true ∧
    e.identity check_604cbc00275b_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_604cbc00275b_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_604cbc00275b_32.office check_604cbc00275b_32.remit = .yes :=
  seen_iff check_604cbc00275b_32 e
example : tests check_604cbc00275b_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
