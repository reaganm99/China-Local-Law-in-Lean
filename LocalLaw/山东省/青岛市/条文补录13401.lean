import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第三十七条（节选）　市交通行政主管部门、市道路运输管理机构、县级市城市公共汽车客运管理部门应当对城市公共汽车客运线路运行情况和客运经营者的经营行为进行监督检查,及时纠正处理违法行为。
机构身份与应办事项记录
-/
def check_aad1d9883f2f_37 : Rule :=
  ⟨"市交通行政主管部门、市道路运输管理机构、县级市城市公共汽车客运管理部门", "对城市公共汽车客运线路运行情况和客运经营者的经营行为进行监督检查,及时纠正处理违法行为", .duty⟩
theorem rule_aad1d9883f2f_37 (e : Evidence) :
    review check_aad1d9883f2f_37 e = finding check_aad1d9883f2f_37.role true ↔ e.sameCase = true ∧
    e.identity check_aad1d9883f2f_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aad1d9883f2f_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aad1d9883f2f_37.office check_aad1d9883f2f_37.remit = .yes :=
  seen_iff check_aad1d9883f2f_37 e
example : tests check_aad1d9883f2f_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第六条（节选）　市、区（市）志愿者协会负责指导本行政区域内的志愿服务工作。
机构身份与职责记录
-/
def check_7c01f934b1eb_6 : Rule :=
  ⟨"市、区（市）志愿者协会", "指导本行政区域内的志愿服务工作", .responsible⟩
theorem rule_7c01f934b1eb_6 (e : Evidence) :
    review check_7c01f934b1eb_6 e = finding check_7c01f934b1eb_6.role true ↔ e.sameCase = true ∧
    e.identity check_7c01f934b1eb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c01f934b1eb_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c01f934b1eb_6.office check_7c01f934b1eb_6.remit = .yes :=
  seen_iff check_7c01f934b1eb_6 e
example : tests check_7c01f934b1eb_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十四条（节选）　建设单位应当在房屋预售或者现售时，将本物业管理区域用于出售、附赠、出租的车位、车库的数量和位置予以公示。
机构身份与应办事项记录
-/
def check_8eaa158c8689_74 : Rule :=
  ⟨"建设单位", "在房屋预售或者现售时，将本物业管理区域用于出售、附赠、出租的车位、车库的数量和位置予以公示", .duty⟩
theorem rule_8eaa158c8689_74 (e : Evidence) :
    review check_8eaa158c8689_74 e = finding check_8eaa158c8689_74.role true ↔ e.sameCase = true ∧
    e.identity check_8eaa158c8689_74.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8eaa158c8689_74.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8eaa158c8689_74.office check_8eaa158c8689_74.remit = .yes :=
  seen_iff check_8eaa158c8689_74 e
example : tests check_8eaa158c8689_74 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第四十八条（节选）　环胶州湾各区（市）人民政府、经济功能区管理机构应当对胶州湾保护范围内未经依法批准的建筑物、构筑物依法组织拆除。
机构身份与应办事项记录
-/
def check_d42550b1628a_48 : Rule :=
  ⟨"环胶州湾各区（市）人民政府、经济功能区管理机构", "对胶州湾保护范围内未经依法批准的建筑物、构筑物依法组织拆除", .duty⟩
theorem rule_d42550b1628a_48 (e : Evidence) :
    review check_d42550b1628a_48 e = finding check_d42550b1628a_48.role true ↔ e.sameCase = true ∧
    e.identity check_d42550b1628a_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d42550b1628a_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d42550b1628a_48.office check_d42550b1628a_48.remit = .yes :=
  seen_iff check_d42550b1628a_48 e
example : tests check_d42550b1628a_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
