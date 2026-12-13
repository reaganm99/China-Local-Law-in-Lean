import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第二十一条（节选）　专门委员会根据常务委员会工作安排，或者结合自身工作职责和工作需要确定议题，召开专门委员会会议。
明示公共机构与工作事项核对
-/
def check_d82efa15a255_21 : Rule :=
  ⟨"专门委员会", "根据常务委员会工作安排，或者结合自身工作职责和工作需要确定议题，召开专门委员会会议", .responsible⟩
theorem rule_d82efa15a255_21 (e : Evidence) :
    review check_d82efa15a255_21 e = finding check_d82efa15a255_21.role true ↔ e.sameCase = true ∧
    e.identity check_d82efa15a255_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d82efa15a255_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d82efa15a255_21.office check_d82efa15a255_21.remit = .yes :=
  seen_iff check_d82efa15a255_21 e
example : tests check_d82efa15a255_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第二十九条（节选）　革命老区发展主管部门依据革命老区发展规划建立项目库，根据年度扶持资金计划和革命老区发展的需要确定年度扶持项目。
明示公共机构与工作事项核对
-/
def check_c07c8100ec8d_29 : Rule :=
  ⟨"革命老区发展主管部门", "依据革命老区发展规划建立项目库，根据年度扶持资金计划和革命老区发展的需要确定年度扶持项目", .responsible⟩
theorem rule_c07c8100ec8d_29 (e : Evidence) :
    review check_c07c8100ec8d_29 e = finding check_c07c8100ec8d_29.role true ↔ e.sameCase = true ∧
    e.identity check_c07c8100ec8d_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c07c8100ec8d_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c07c8100ec8d_29.office check_c07c8100ec8d_29.remit = .yes :=
  seen_iff check_c07c8100ec8d_29 e
example : tests check_c07c8100ec8d_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第四十六条（节选）　县级人民代表大会常务委员会或者乡级人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_1baae04b3e56_46 : Rule :=
  ⟨"县级人民代表大会常务委员会或者乡级人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_1baae04b3e56_46 (e : Evidence) :
    review check_1baae04b3e56_46 e = finding check_1baae04b3e56_46.role true ↔ e.sameCase = true ∧
    e.identity check_1baae04b3e56_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1baae04b3e56_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1baae04b3e56_46.office check_1baae04b3e56_46.remit = .yes :=
  seen_iff check_1baae04b3e56_46 e
example : tests check_1baae04b3e56_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第十九条（节选）　省、市级人民政府生态环境主管部门负责组织建设、管理本行政区域大气环境质量和污染源监测网，对大气环境质量和大气污染物排放状况实施监测，并统一发布本行政区域大气环境质量状况信息。
明示公共机构与工作事项核对
-/
def check_5be3f7717b57_19 : Rule :=
  ⟨"省、市级人民政府生态环境主管部门", "负责组织建设、管理本行政区域大气环境质量和污染源监测网，对大气环境质量和大气污染物排放状况实施监测，并统一发布本行政区域大气环境质量状况信息", .responsible⟩
theorem rule_5be3f7717b57_19 (e : Evidence) :
    review check_5be3f7717b57_19 e = finding check_5be3f7717b57_19.role true ↔ e.sameCase = true ∧
    e.identity check_5be3f7717b57_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5be3f7717b57_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5be3f7717b57_19.office check_5be3f7717b57_19.remit = .yes :=
  seen_iff check_5be3f7717b57_19 e
example : tests check_5be3f7717b57_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第二十九条（节选）　土地管理部门和房产管理部门依法核发的房地产权属证书，是房地产权利人依法经营、使用或处分该房地产的唯一合法凭证。
明示公共机构与工作事项核对
-/
def check_fda55aeaff0f_29 : Rule :=
  ⟨"土地管理部门和房产管理部门", "依法核发的房地产权属证书，是房地产权利人依法经营、使用或处分该房地产的唯一合法凭证", .responsible⟩
theorem rule_fda55aeaff0f_29 (e : Evidence) :
    review check_fda55aeaff0f_29 e = finding check_fda55aeaff0f_29.role true ↔ e.sameCase = true ∧
    e.identity check_fda55aeaff0f_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fda55aeaff0f_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fda55aeaff0f_29.office check_fda55aeaff0f_29.remit = .yes :=
  seen_iff check_fda55aeaff0f_29 e
example : tests check_fda55aeaff0f_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第九条（节选）　县级以上人民代表大会及其常务委员会对居民委员会的选举工作依法实行监督。
明示公共机构与工作事项核对
-/
def check_a588f2b4c5d3_9 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "对居民委员会的选举工作依法实行监督", .responsible⟩
theorem rule_a588f2b4c5d3_9 (e : Evidence) :
    review check_a588f2b4c5d3_9 e = finding check_a588f2b4c5d3_9.role true ↔ e.sameCase = true ∧
    e.identity check_a588f2b4c5d3_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a588f2b4c5d3_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a588f2b4c5d3_9.office check_a588f2b4c5d3_9.remit = .yes :=
  seen_iff check_a588f2b4c5d3_9 e
example : tests check_a588f2b4c5d3_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第九条（节选）　县级以上人民代表大会及其常务委员会和乡镇人民代表大会对村民委员会的选举工作依法实行监督。
明示公共机构与工作事项核对
-/
def check_1fce0984abe0_9 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会和乡镇人民代表大会", "对村民委员会的选举工作依法实行监督", .responsible⟩
theorem rule_1fce0984abe0_9 (e : Evidence) :
    review check_1fce0984abe0_9 e = finding check_1fce0984abe0_9.role true ↔ e.sameCase = true ∧
    e.identity check_1fce0984abe0_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1fce0984abe0_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1fce0984abe0_9.office check_1fce0984abe0_9.remit = .yes :=
  seen_iff check_1fce0984abe0_9 e
example : tests check_1fce0984abe0_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第三十四条（节选）　县级以上人民政府对红十字会依法兴办的医疗、康复、养老、护理等与其宗旨相符的公益事业，按照有关规定给予土地、税收等政策扶持。
明示公共机构与工作事项核对
-/
def check_0bf31ff8f023_34 : Rule :=
  ⟨"县级以上人民政府", "对红十字会依法兴办的医疗、康复、养老、护理等与其宗旨相符的公益事业，按照有关规定给予土地、税收等政策扶持", .responsible⟩
theorem rule_0bf31ff8f023_34 (e : Evidence) :
    review check_0bf31ff8f023_34 e = finding check_0bf31ff8f023_34.role true ↔ e.sameCase = true ∧
    e.identity check_0bf31ff8f023_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0bf31ff8f023_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0bf31ff8f023_34.office check_0bf31ff8f023_34.remit = .yes :=
  seen_iff check_0bf31ff8f023_34 e
example : tests check_0bf31ff8f023_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第四条（节选）　县级以上人民政府的工作部门依法指导或者领导下级部门的行政执法工作。
明示公共机构与工作事项核对
-/
def check_5c25e84629db_4 : Rule :=
  ⟨"县级以上人民政府的工作部门", "依法指导或者领导下级部门的行政执法工作", .responsible⟩
theorem rule_5c25e84629db_4 (e : Evidence) :
    review check_5c25e84629db_4 e = finding check_5c25e84629db_4.role true ↔ e.sameCase = true ∧
    e.identity check_5c25e84629db_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c25e84629db_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c25e84629db_4.office check_5c25e84629db_4.remit = .yes :=
  seen_iff check_5c25e84629db_4 e
example : tests check_5c25e84629db_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第三十一条（节选）　各级人民政府制定本行政区域的地震应急预案，报上一级人民政府地震工作主管部门备案。
明示公共机构与工作事项核对
-/
def check_2a344d7569b3_31 : Rule :=
  ⟨"各级人民政府", "制定本行政区域的地震应急预案，报上一级人民政府地震工作主管部门备案", .responsible⟩
theorem rule_2a344d7569b3_31 (e : Evidence) :
    review check_2a344d7569b3_31 e = finding check_2a344d7569b3_31.role true ↔ e.sameCase = true ∧
    e.identity check_2a344d7569b3_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a344d7569b3_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a344d7569b3_31.office check_2a344d7569b3_31.remit = .yes :=
  seen_iff check_2a344d7569b3_31 e
example : tests check_2a344d7569b3_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
