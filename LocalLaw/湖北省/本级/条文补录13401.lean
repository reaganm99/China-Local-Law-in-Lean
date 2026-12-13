import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第四条（节选）　分洪区所在地市、县（市、区）人民政府负责领导分洪区安全建设与管理，其日常监督管理工作由分洪区建设管理机构或水行政主管部门（以下称分洪区管理部门）负责。
机构身份与职责记录
-/
def check_65e679f0a48d_4 : Rule :=
  ⟨"分洪区所在地市、县（市、区）人民政府", "领导分洪区安全建设与管理，其日常监督管理工作由分洪区建设管理机构或水行政主管部门（以下称分洪区管理部门）负责", .responsible⟩
theorem rule_65e679f0a48d_4 (e : Evidence) :
    review check_65e679f0a48d_4 e = finding check_65e679f0a48d_4.role true ↔ e.sameCase = true ∧
    e.identity check_65e679f0a48d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65e679f0a48d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65e679f0a48d_4.office check_65e679f0a48d_4.remit = .yes :=
  seen_iff check_65e679f0a48d_4 e
example : tests check_65e679f0a48d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第四十一条（节选）　土地行政主管部门有权对正在进行土地违法行为的单位或个人发出《责令停止土地违法行为通知书》，责令其停止违法行为。
机构身份与权利行使记录
-/
def check_4631bcea6ac5_41 : Rule :=
  ⟨"土地行政主管部门", "对正在进行土地违法行为的单位或个人发出《责令停止土地违法行为通知书》，责令其停止违法行为", .entitlement⟩
theorem rule_4631bcea6ac5_41 (e : Evidence) :
    review check_4631bcea6ac5_41 e = finding check_4631bcea6ac5_41.role true ↔ e.sameCase = true ∧
    e.identity check_4631bcea6ac5_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4631bcea6ac5_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4631bcea6ac5_41.office check_4631bcea6ac5_41.remit = .yes :=
  seen_iff check_4631bcea6ac5_41 e
example : tests check_4631bcea6ac5_41 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第四十九条（节选）　常务委员会可以通过听取和审议专项工作报告、组织执法检查等形式，依法实施对本行政区域内不属于本级人民政府直接管理的国家行政机关以及具有社会管理职能的其他组织和企业事业单位，遵守和执行法律、法规情况的监督。
机构身份与可选事项记录
-/
def check_7398f4c8ec8c_49 : Rule :=
  ⟨"常务委员会", "通过听取和审议专项工作报告、组织执法检查等形式，依法实施对本行政区域内不属于本级人民政府直接管理的国家行政机关以及具有社会管理职能的其他组织和企业事业单位，遵守和执行法律、法规情况的监督", .permission⟩
theorem rule_7398f4c8ec8c_49 (e : Evidence) :
    review check_7398f4c8ec8c_49 e = finding check_7398f4c8ec8c_49.role true ↔ e.sameCase = true ∧
    e.identity check_7398f4c8ec8c_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7398f4c8ec8c_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7398f4c8ec8c_49.office check_7398f4c8ec8c_49.remit = .yes :=
  seen_iff check_7398f4c8ec8c_49 e
example : tests check_7398f4c8ec8c_49 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第八条（节选）　县级以上人民政府人力资源和社会保障部门应当对本条例实施情况进行监督检查，建立完善举报制度，及时受理对违反本条例行为的举报，并核实处理。
机构身份与应办事项记录
-/
def check_436973e351c5_8 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门", "对本条例实施情况进行监督检查，建立完善举报制度，及时受理对违反本条例行为的举报，并核实处理", .duty⟩
theorem rule_436973e351c5_8 (e : Evidence) :
    review check_436973e351c5_8 e = finding check_436973e351c5_8.role true ↔ e.sameCase = true ∧
    e.identity check_436973e351c5_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_436973e351c5_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_436973e351c5_8.office check_436973e351c5_8.remit = .yes :=
  seen_iff check_436973e351c5_8 e
example : tests check_436973e351c5_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第四条（节选）　县级以上地方总工会负责本行政区域内的工会劳动法律监督工作。
机构身份与职责记录
-/
def check_72726385ed4a_4 : Rule :=
  ⟨"县级以上地方总工会", "本行政区域内的工会劳动法律监督工作", .responsible⟩
theorem rule_72726385ed4a_4 (e : Evidence) :
    review check_72726385ed4a_4 e = finding check_72726385ed4a_4.role true ↔ e.sameCase = true ∧
    e.identity check_72726385ed4a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_72726385ed4a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_72726385ed4a_4.office check_72726385ed4a_4.remit = .yes :=
  seen_iff check_72726385ed4a_4 e
example : tests check_72726385ed4a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第八条（节选）　省、市（州）、县（市、区）志愿者协会负责协调本行政区域内各类志愿服务组织开展志愿服务活动，为志愿者和志愿服务组织提供服务，依法维护志愿者和志愿服务组织的合法权益。
机构身份与职责记录
-/
def check_2ea001829bc1_8 : Rule :=
  ⟨"省、市（州）、县（市、区）志愿者协会", "协调本行政区域内各类志愿服务组织开展志愿服务活动，为志愿者和志愿服务组织提供服务，依法维护志愿者和志愿服务组织的合法权益", .responsible⟩
theorem rule_2ea001829bc1_8 (e : Evidence) :
    review check_2ea001829bc1_8 e = finding check_2ea001829bc1_8.role true ↔ e.sameCase = true ∧
    e.identity check_2ea001829bc1_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ea001829bc1_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ea001829bc1_8.office check_2ea001829bc1_8.remit = .yes :=
  seen_iff check_2ea001829bc1_8 e
example : tests check_2ea001829bc1_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第四十二条（节选）　邮政企业、快递企业应当配合。
机构身份与应办事项记录
-/
def check_2c9507505cfe_42 : Rule :=
  ⟨"邮政企业、快递企业", "配合", .duty⟩
theorem rule_2c9507505cfe_42 (e : Evidence) :
    review check_2c9507505cfe_42 e = finding check_2c9507505cfe_42.role true ↔ e.sameCase = true ∧
    e.identity check_2c9507505cfe_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2c9507505cfe_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2c9507505cfe_42.office check_2c9507505cfe_42.remit = .yes :=
  seen_iff check_2c9507505cfe_42 e
example : tests check_2c9507505cfe_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
