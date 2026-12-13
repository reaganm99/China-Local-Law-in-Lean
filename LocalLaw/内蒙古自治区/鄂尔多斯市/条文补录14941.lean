import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第三十七条（节选）　旗区人民政府指导村容镇貌管理相关工作，苏木乡镇人民政府、街道办事处负责辖区内的村容镇貌管理工作。
明示公共机构与工作事项核对
-/
def check_1a31f5ffe9b1_37 : Rule :=
  ⟨"旗区人民政府", "指导村容镇貌管理相关工作，苏木乡镇人民政府、街道办事处负责辖区内的村容镇貌管理工作", .responsible⟩
theorem rule_1a31f5ffe9b1_37 (e : Evidence) :
    review check_1a31f5ffe9b1_37 e = finding check_1a31f5ffe9b1_37.role true ↔ e.sameCase = true ∧
    e.identity check_1a31f5ffe9b1_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a31f5ffe9b1_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a31f5ffe9b1_37.office check_1a31f5ffe9b1_37.remit = .yes :=
  seen_iff check_1a31f5ffe9b1_37 e
example : tests check_1a31f5ffe9b1_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第五十条（节选）　市人民政府会同呼和浩特市、包头市、乌兰察布市人民政府，建立重污染天气应急联动机制，及时通报预警和应急响应有关信息，加强区域预警联动，在重污染天气时段同步实施联合应对措施。
明示公共机构与工作事项核对
-/
def check_b092dfed780c_50 : Rule :=
  ⟨"市人民政府", "会同呼和浩特市、包头市、乌兰察布市人民政府，建立重污染天气应急联动机制，及时通报预警和应急响应有关信息，加强区域预警联动，在重污染天气时段同步实施联合应对措施", .responsible⟩
theorem rule_b092dfed780c_50 (e : Evidence) :
    review check_b092dfed780c_50 e = finding check_b092dfed780c_50.role true ↔ e.sameCase = true ∧
    e.identity check_b092dfed780c_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b092dfed780c_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b092dfed780c_50.office check_b092dfed780c_50.remit = .yes :=
  seen_iff check_b092dfed780c_50 e
example : tests check_b092dfed780c_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
