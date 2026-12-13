import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第三十条（节选）　市人民政府生态环境主管部门会同公安机关交通管理部门加强本市及过境机动车排气污染的监测。
明示公共机构与工作事项核对
-/
def check_c5a1cc5473a8_30 : Rule :=
  ⟨"市人民政府生态环境主管部门", "会同公安机关交通管理部门加强本市及过境机动车排气污染的监测", .responsible⟩
theorem rule_c5a1cc5473a8_30 (e : Evidence) :
    review check_c5a1cc5473a8_30 e = finding check_c5a1cc5473a8_30.role true ↔ e.sameCase = true ∧
    e.identity check_c5a1cc5473a8_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c5a1cc5473a8_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c5a1cc5473a8_30.office check_c5a1cc5473a8_30.remit = .yes :=
  seen_iff check_c5a1cc5473a8_30 e
example : tests check_c5a1cc5473a8_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第三十七条（节选）　市人民政府会同呼和浩特市、鄂尔多斯市、乌兰察布市人民政府，建立重污染天气应急联动机制，及时通报预警和应急响应有关信息，加强区域预警联动，在重污染天气时段同步实施联合应对措施。
明示公共机构与工作事项核对
-/
def check_c5a1cc5473a8_37 : Rule :=
  ⟨"市人民政府", "会同呼和浩特市、鄂尔多斯市、乌兰察布市人民政府，建立重污染天气应急联动机制，及时通报预警和应急响应有关信息，加强区域预警联动，在重污染天气时段同步实施联合应对措施", .responsible⟩
theorem rule_c5a1cc5473a8_37 (e : Evidence) :
    review check_c5a1cc5473a8_37 e = finding check_c5a1cc5473a8_37.role true ↔ e.sameCase = true ∧
    e.identity check_c5a1cc5473a8_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c5a1cc5473a8_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c5a1cc5473a8_37.office check_c5a1cc5473a8_37.remit = .yes :=
  seen_iff check_c5a1cc5473a8_37 e
example : tests check_c5a1cc5473a8_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第二十五条（节选）　市和旗县区人民政府市容环境卫生主管部门会同同级自然资源、生态环境、住房城乡建设、工业和信息化、农牧、交通运输、公安机关交通管理等部门建立联动机制，开展与建筑垃圾有关的协同管理和联合执法。
明示公共机构与工作事项核对
-/
def check_93474a5f59a9_25 : Rule :=
  ⟨"市和旗县区人民政府市容环境卫生主管部门", "会同同级自然资源、生态环境、住房城乡建设、工业和信息化、农牧、交通运输、公安机关交通管理等部门建立联动机制，开展与建筑垃圾有关的协同管理和联合执法", .responsible⟩
theorem rule_93474a5f59a9_25 (e : Evidence) :
    review check_93474a5f59a9_25 e = finding check_93474a5f59a9_25.role true ↔ e.sameCase = true ∧
    e.identity check_93474a5f59a9_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_93474a5f59a9_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_93474a5f59a9_25.office check_93474a5f59a9_25.remit = .yes :=
  seen_iff check_93474a5f59a9_25 e
example : tests check_93474a5f59a9_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第四十一条（节选）　市、旗县区人民政府教育、交通运输、应急管理、市场监督管理、公安机关交通管理等有关部门履行校车安全管理的相关职责，保证未成年人乘坐校车时的人身安全。
明示公共机构与工作事项核对
-/
def check_99d6c6655cee_41 : Rule :=
  ⟨"市、旗县区人民政府教育、交通运输、应急管理、市场监督管理、公安机关交通管理等有关部门", "履行校车安全管理的相关职责，保证未成年人乘坐校车时的人身安全", .responsible⟩
theorem rule_99d6c6655cee_41 (e : Evidence) :
    review check_99d6c6655cee_41 e = finding check_99d6c6655cee_41.role true ↔ e.sameCase = true ∧
    e.identity check_99d6c6655cee_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99d6c6655cee_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99d6c6655cee_41.office check_99d6c6655cee_41.remit = .yes :=
  seen_iff check_99d6c6655cee_41 e
example : tests check_99d6c6655cee_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
