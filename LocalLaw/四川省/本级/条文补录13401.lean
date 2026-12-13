import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第九条（节选）　常务委员会可以通过听取和审议专项工作报告、执法检查、专题询问、专题调研等方式，依法对本行政区域内不属于本级人民政府直接管理的国家行政机关、具有公共事务管理职能的组织遵守和执行法律、法规或者相关法律制度以及人民代表大会及其常务委员会决议、决定的情况实施监督。
机构身份与可选事项记录
-/
def check_c8f68368cb0a_9 : Rule :=
  ⟨"常务委员会", "通过听取和审议专项工作报告、执法检查、专题询问、专题调研等方式，依法对本行政区域内不属于本级人民政府直接管理的国家行政机关、具有公共事务管理职能的组织遵守和执行法律、法规或者相关法律制度以及人民代表大会及其常务委员会决议、决定的情况实施监督", .permission⟩
theorem rule_c8f68368cb0a_9 (e : Evidence) :
    review check_c8f68368cb0a_9 e = finding check_c8f68368cb0a_9.role true ↔ e.sameCase = true ∧
    e.identity check_c8f68368cb0a_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c8f68368cb0a_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c8f68368cb0a_9.office check_c8f68368cb0a_9.remit = .yes :=
  seen_iff check_c8f68368cb0a_9 e
example : tests check_c8f68368cb0a_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第二十四条（节选）　各单位不得安排哺乳期女职工从事国家规定的三级体力劳动强度的劳动和哺乳期禁忌从事的劳动，并为女职工哺乳提供条件。
机构身份与禁止事项记录
-/
def check_9d360930a176_24 : Rule :=
  ⟨"各单位", "安排哺乳期女职工从事国家规定的三级体力劳动强度的劳动和哺乳期禁忌从事的劳动，并为女职工哺乳提供条件", .prohibition⟩
theorem rule_9d360930a176_24 (e : Evidence) :
    review check_9d360930a176_24 e = finding check_9d360930a176_24.role true ↔ e.sameCase = true ∧
    e.identity check_9d360930a176_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d360930a176_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d360930a176_24.office check_9d360930a176_24.remit = .yes :=
  seen_iff check_9d360930a176_24 e
example : tests check_9d360930a176_24 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第八条（节选）　企业、事业单位负责组织实施本单位专业技术人员继续教育，提供必要的经费和条件，保障专业技术人员接受继续教育的时间和享有本条例规定的其他权益。
机构身份与职责记录
-/
def check_0330694142d5_8 : Rule :=
  ⟨"企业、事业单位", "组织实施本单位专业技术人员继续教育，提供必要的经费和条件，保障专业技术人员接受继续教育的时间和享有本条例规定的其他权益", .responsible⟩
theorem rule_0330694142d5_8 (e : Evidence) :
    review check_0330694142d5_8 e = finding check_0330694142d5_8.role true ↔ e.sameCase = true ∧
    e.identity check_0330694142d5_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0330694142d5_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0330694142d5_8.office check_0330694142d5_8.remit = .yes :=
  seen_iff check_0330694142d5_8 e
example : tests check_0330694142d5_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第八条（节选）　上级劳动和社会保障行政部门可以查处下级劳动和社会保障行政部门管辖范围内的重大、疑难案件，也可将属于本级管辖范围内的监察对象指定给下级劳动和社会保障行政部门管辖。
机构身份与可选事项记录
-/
def check_30f10677ce82_8 : Rule :=
  ⟨"上级劳动和社会保障行政部门", "查处下级劳动和社会保障行政部门管辖范围内的重大、疑难案件，也可将属于本级管辖范围内的监察对象指定给下级劳动和社会保障行政部门管辖", .permission⟩
theorem rule_30f10677ce82_8 (e : Evidence) :
    review check_30f10677ce82_8 e = finding check_30f10677ce82_8.role true ↔ e.sameCase = true ∧
    e.identity check_30f10677ce82_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_30f10677ce82_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_30f10677ce82_8.office check_30f10677ce82_8.remit = .yes :=
  seen_iff check_30f10677ce82_8 e
example : tests check_30f10677ce82_8 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第六条（节选）　县级以上地方人民政府发展改革、民政、财政、审计、国土资源、住房城乡建设、交通运输、水利、农业、林业、环境保护等部门负责在各自职责范围内做好移民相关工作。
机构身份与职责记录
-/
def check_eec87d4dc73c_6 : Rule :=
  ⟨"县级以上地方人民政府发展改革、民政、财政、审计、国土资源、住房城乡建设、交通运输、水利、农业、林业、环境保护等部门", "在各自职责范围内做好移民相关工作", .responsible⟩
theorem rule_eec87d4dc73c_6 (e : Evidence) :
    review check_eec87d4dc73c_6 e = finding check_eec87d4dc73c_6.role true ↔ e.sameCase = true ∧
    e.identity check_eec87d4dc73c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eec87d4dc73c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eec87d4dc73c_6.office check_eec87d4dc73c_6.remit = .yes :=
  seen_iff check_eec87d4dc73c_6 e
example : tests check_eec87d4dc73c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第四十九条（节选）　地方各级残疾人联合会负责统筹协调开展残疾人康复指导工作，推动残疾人基本康复服务与村（社区）卫生服务融合发展，提高残疾人康复服务能力。
机构身份与职责记录
-/
def check_8e0aa98900ac_49 : Rule :=
  ⟨"地方各级残疾人联合会", "统筹协调开展残疾人康复指导工作，推动残疾人基本康复服务与村（社区）卫生服务融合发展，提高残疾人康复服务能力", .responsible⟩
theorem rule_8e0aa98900ac_49 (e : Evidence) :
    review check_8e0aa98900ac_49 e = finding check_8e0aa98900ac_49.role true ↔ e.sameCase = true ∧
    e.identity check_8e0aa98900ac_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e0aa98900ac_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e0aa98900ac_49.office check_8e0aa98900ac_49.remit = .yes :=
  seen_iff check_8e0aa98900ac_49 e
example : tests check_8e0aa98900ac_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第十九条（节选）　电信业务经营者不得采取与住宅小区、商务楼宇、学校等的开发人、所有权人或者管理人签订含有排他性条款的协议等方式限制用户选择其他电信业务经营者依法开办的电信业务。
机构身份与禁止事项记录
-/
def check_6a83c535926b_19 : Rule :=
  ⟨"电信业务经营者", "采取与住宅小区、商务楼宇、学校等的开发人、所有权人或者管理人签订含有排他性条款的协议等方式限制用户选择其他电信业务经营者依法开办的电信业务", .prohibition⟩
theorem rule_6a83c535926b_19 (e : Evidence) :
    review check_6a83c535926b_19 e = finding check_6a83c535926b_19.role true ↔ e.sameCase = true ∧
    e.identity check_6a83c535926b_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6a83c535926b_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6a83c535926b_19.office check_6a83c535926b_19.remit = .yes :=
  seen_iff check_6a83c535926b_19 e
example : tests check_6a83c535926b_19 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第四十九条（节选）　省人民政府可以根据本条例对行政执法人员、行政执法监督人员（含特邀监督员）资格审查和证件管理等作出具体规定。
机构身份与可选事项记录
-/
def check_1f564556526d_49 : Rule :=
  ⟨"省人民政府", "根据本条例对行政执法人员、行政执法监督人员（含特邀监督员）资格审查和证件管理等作出具体规定", .permission⟩
theorem rule_1f564556526d_49 (e : Evidence) :
    review check_1f564556526d_49 e = finding check_1f564556526d_49.role true ↔ e.sameCase = true ∧
    e.identity check_1f564556526d_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f564556526d_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f564556526d_49.office check_1f564556526d_49.remit = .yes :=
  seen_iff check_1f564556526d_49 e
example : tests check_1f564556526d_49 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第三十五条（节选）　高速公路经营者负责高速公路服务区日常管理及服务。
机构身份与职责记录
-/
def check_e5669cdbddaf_35 : Rule :=
  ⟨"高速公路经营者", "高速公路服务区日常管理及服务", .responsible⟩
theorem rule_e5669cdbddaf_35 (e : Evidence) :
    review check_e5669cdbddaf_35 e = finding check_e5669cdbddaf_35.role true ↔ e.sameCase = true ∧
    e.identity check_e5669cdbddaf_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e5669cdbddaf_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e5669cdbddaf_35.office check_e5669cdbddaf_35.remit = .yes :=
  seen_iff check_e5669cdbddaf_35 e
example : tests check_e5669cdbddaf_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
