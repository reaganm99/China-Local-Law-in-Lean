import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第四条（节选）　县（市）人民政府住房和城乡建设行政主管部门负责本行政区域内供热用热监督管理工作，供热用热管理机构具体负责日常供热用热工作。
机构身份与职责记录
-/
def check_81004d15fdac_4 : Rule :=
  ⟨"县（市）人民政府住房和城乡建设行政主管部门", "本行政区域内供热用热监督管理工作，供热用热管理机构具体负责日常供热用热工作", .responsible⟩
theorem rule_81004d15fdac_4 (e : Evidence) :
    review check_81004d15fdac_4 e = finding check_81004d15fdac_4.role true ↔ e.sameCase = true ∧
    e.identity check_81004d15fdac_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81004d15fdac_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81004d15fdac_4.office check_81004d15fdac_4.remit = .yes :=
  seen_iff check_81004d15fdac_4 e
example : tests check_81004d15fdac_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第六条（节选）　县（市）人民政府负责供热主干管网建设和改造，加大供热管网改造力度。
机构身份与职责记录
-/
def check_81004d15fdac_6 : Rule :=
  ⟨"县（市）人民政府", "供热主干管网建设和改造，加大供热管网改造力度", .responsible⟩
theorem rule_81004d15fdac_6 (e : Evidence) :
    review check_81004d15fdac_6 e = finding check_81004d15fdac_6.role true ↔ e.sameCase = true ∧
    e.identity check_81004d15fdac_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81004d15fdac_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81004d15fdac_6.office check_81004d15fdac_6.remit = .yes :=
  seen_iff check_81004d15fdac_6 e
example : tests check_81004d15fdac_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第十六条（节选）　供热单位应当履行供热用热合同约定的供热义务。
机构身份与应办事项记录
-/
def check_81004d15fdac_16 : Rule :=
  ⟨"供热单位", "履行供热用热合同约定的供热义务", .duty⟩
theorem rule_81004d15fdac_16 (e : Evidence) :
    review check_81004d15fdac_16 e = finding check_81004d15fdac_16.role true ↔ e.sameCase = true ∧
    e.identity check_81004d15fdac_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81004d15fdac_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81004d15fdac_16.office check_81004d15fdac_16.remit = .yes :=
  seen_iff check_81004d15fdac_16 e
example : tests check_81004d15fdac_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第九条（节选）　市场监管部门负责犬只经营者的登记注册，查处违法经营犬只行为。
机构身份与职责记录
-/
def check_3ff74e0b5e16_9 : Rule :=
  ⟨"市场监管部门", "犬只经营者的登记注册，查处违法经营犬只行为", .responsible⟩
theorem rule_3ff74e0b5e16_9 (e : Evidence) :
    review check_3ff74e0b5e16_9 e = finding check_3ff74e0b5e16_9.role true ↔ e.sameCase = true ∧
    e.identity check_3ff74e0b5e16_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ff74e0b5e16_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ff74e0b5e16_9.office check_3ff74e0b5e16_9.remit = .yes :=
  seen_iff check_3ff74e0b5e16_9 e
example : tests check_3ff74e0b5e16_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第十条（节选）　古树名木行政主管部门应当积极探索“互联网+古树名木”的管理模式，建立古树名木保护管理系统。
机构身份与应办事项记录
-/
def check_c4951651c347_10 : Rule :=
  ⟨"古树名木行政主管部门", "积极探索“互联网+古树名木”的管理模式，建立古树名木保护管理系统", .duty⟩
theorem rule_c4951651c347_10 (e : Evidence) :
    review check_c4951651c347_10 e = finding check_c4951651c347_10.role true ↔ e.sameCase = true ∧
    e.identity check_c4951651c347_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4951651c347_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4951651c347_10.office check_c4951651c347_10.remit = .yes :=
  seen_iff check_c4951651c347_10 e
example : tests check_c4951651c347_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第十四条（节选）　县（市）古树名木行政主管部门应当对一级古树和名木每半年检查一次，对二级古树、三级古树和后续资源每年检查一次。
机构身份与应办事项记录
-/
def check_c4951651c347_14 : Rule :=
  ⟨"县（市）古树名木行政主管部门", "对一级古树和名木每半年检查一次，对二级古树、三级古树和后续资源每年检查一次", .duty⟩
theorem rule_c4951651c347_14 (e : Evidence) :
    review check_c4951651c347_14 e = finding check_c4951651c347_14.role true ↔ e.sameCase = true ∧
    e.identity check_c4951651c347_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4951651c347_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4951651c347_14.office check_c4951651c347_14.remit = .yes :=
  seen_iff check_c4951651c347_14 e
example : tests check_c4951651c347_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第二十六条（节选）　县（市）古树名木行政主管部门应当自收到申请之日起十日内作出决定。
机构身份与应办事项记录
-/
def check_c4951651c347_26 : Rule :=
  ⟨"县（市）古树名木行政主管部门", "自收到申请之日起十日内作出决定", .duty⟩
theorem rule_c4951651c347_26 (e : Evidence) :
    review check_c4951651c347_26 e = finding check_c4951651c347_26.role true ↔ e.sameCase = true ∧
    e.identity check_c4951651c347_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4951651c347_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4951651c347_26.office check_c4951651c347_26.remit = .yes :=
  seen_iff check_c4951651c347_26 e
example : tests check_c4951651c347_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门做好本辖区内机动车停车管理、服务等工作，指导村（居）民委员会、业主委员会开展停车管理相关工作。
机构身份与应办事项记录
-/
def check_2801b7164ddf_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "配合有关部门做好本辖区内机动车停车管理、服务等工作，指导村（居）民委员会、业主委员会开展停车管理相关工作", .duty⟩
theorem rule_2801b7164ddf_5 (e : Evidence) :
    review check_2801b7164ddf_5 e = finding check_2801b7164ddf_5.role true ↔ e.sameCase = true ∧
    e.identity check_2801b7164ddf_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2801b7164ddf_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2801b7164ddf_5.office check_2801b7164ddf_5.remit = .yes :=
  seen_iff check_2801b7164ddf_5 e
example : tests check_2801b7164ddf_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第十条（节选）　县（市）人民政府住房和城乡建设主管部门应当根据机动车停车设施专项规划，制定公共停车场（库）年度建设计划，报县（市）人民政府批准后公布实施。
机构身份与应办事项记录
-/
def check_2801b7164ddf_10 : Rule :=
  ⟨"县（市）人民政府住房和城乡建设主管部门", "根据机动车停车设施专项规划，制定公共停车场（库）年度建设计划，报县（市）人民政府批准后公布实施", .duty⟩
theorem rule_2801b7164ddf_10 (e : Evidence) :
    review check_2801b7164ddf_10 e = finding check_2801b7164ddf_10.role true ↔ e.sameCase = true ∧
    e.identity check_2801b7164ddf_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2801b7164ddf_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2801b7164ddf_10.office check_2801b7164ddf_10.remit = .yes :=
  seen_iff check_2801b7164ddf_10 e
example : tests check_2801b7164ddf_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在县（市）人民政府及其相关部门的指导下，做好辖区内黄河文化保护传承弘扬相关工作。
机构身份与应办事项记录
-/
def check_0ad06c494d1c_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "在县（市）人民政府及其相关部门的指导下，做好辖区内黄河文化保护传承弘扬相关工作", .duty⟩
theorem rule_0ad06c494d1c_4 (e : Evidence) :
    review check_0ad06c494d1c_4 e = finding check_0ad06c494d1c_4.role true ↔ e.sameCase = true ∧
    e.identity check_0ad06c494d1c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0ad06c494d1c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0ad06c494d1c_4.office check_0ad06c494d1c_4.remit = .yes :=
  seen_iff check_0ad06c494d1c_4 e
example : tests check_0ad06c494d1c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第六条（节选）　工会、共青团、妇联、文联、残联、科协等群团组织应当结合工作实际，做好黄河文化保护传承弘扬的相关工作。
机构身份与应办事项记录
-/
def check_0ad06c494d1c_6 : Rule :=
  ⟨"工会、共青团、妇联、文联、残联、科协等群团组织", "结合工作实际，做好黄河文化保护传承弘扬的相关工作", .duty⟩
theorem rule_0ad06c494d1c_6 (e : Evidence) :
    review check_0ad06c494d1c_6 e = finding check_0ad06c494d1c_6.role true ↔ e.sameCase = true ∧
    e.identity check_0ad06c494d1c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0ad06c494d1c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0ad06c494d1c_6.office check_0ad06c494d1c_6.remit = .yes :=
  seen_iff check_0ad06c494d1c_6 e
example : tests check_0ad06c494d1c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
