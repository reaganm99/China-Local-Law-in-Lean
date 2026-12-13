import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第五条（节选）　县级以上地方人民政府农业农村主管部门负责本行政区域农业机械化促进和安全监督管理工作，其所属的农业机械化技术推广机构、农业机械安全监督管理机构承担有关具体事务性工作。
机构身份与职责记录
-/
def check_bd4995be051a_5 : Rule :=
  ⟨"县级以上地方人民政府农业农村主管部门", "本行政区域农业机械化促进和安全监督管理工作，其所属的农业机械化技术推广机构、农业机械安全监督管理机构承担有关具体事务性工作", .responsible⟩
theorem rule_bd4995be051a_5 (e : Evidence) :
    review check_bd4995be051a_5 e = finding check_bd4995be051a_5.role true ↔ e.sameCase = true ∧
    e.identity check_bd4995be051a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd4995be051a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd4995be051a_5.office check_bd4995be051a_5.remit = .yes :=
  seen_iff check_bd4995be051a_5 e
example : tests check_bd4995be051a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第三条（节选）　县级以上劳动和社会保障行政部门主管劳动和社会保障监察工作。
机构身份与职责记录
-/
def check_30f10677ce82_3 : Rule :=
  ⟨"县级以上劳动和社会保障行政部门", "劳动和社会保障监察工作", .responsible⟩
theorem rule_30f10677ce82_3 (e : Evidence) :
    review check_30f10677ce82_3 e = finding check_30f10677ce82_3.role true ↔ e.sameCase = true ∧
    e.identity check_30f10677ce82_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_30f10677ce82_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_30f10677ce82_3.office check_30f10677ce82_3.remit = .yes :=
  seen_iff check_30f10677ce82_3 e
example : tests check_30f10677ce82_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第三十四条（节选）　有关项目审批部门负责对规避招标、违反招标事项核准规定、违规发布招标公告或资格预审公告等违法行为进行监督，对招标评标无效进行认定，并受理投标人和其他利害关系人的投诉。
机构身份与职责记录
-/
def check_14484e8f536d_34 : Rule :=
  ⟨"有关项目审批部门", "对规避招标、违反招标事项核准规定、违规发布招标公告或资格预审公告等违法行为进行监督，对招标评标无效进行认定，并受理投标人和其他利害关系人的投诉", .responsible⟩
theorem rule_14484e8f536d_34 (e : Evidence) :
    review check_14484e8f536d_34 e = finding check_14484e8f536d_34.role true ↔ e.sameCase = true ∧
    e.identity check_14484e8f536d_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14484e8f536d_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14484e8f536d_34.office check_14484e8f536d_34.remit = .yes :=
  seen_iff check_14484e8f536d_34 e
example : tests check_14484e8f536d_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第五条（节选）　县级以上地方人民政府负责妇女儿童工作的部门或者机构，组织、协调、指导、督促有关部门做好家庭教育工作。
机构身份与职责记录
-/
def check_d190300b76ac_5 : Rule :=
  ⟨"县级以上地方人民政府", "妇女儿童工作的部门或者机构，组织、协调、指导、督促有关部门做好家庭教育工作", .responsible⟩
theorem rule_d190300b76ac_5 (e : Evidence) :
    review check_d190300b76ac_5 e = finding check_d190300b76ac_5.role true ↔ e.sameCase = true ∧
    e.identity check_d190300b76ac_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d190300b76ac_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d190300b76ac_5.office check_d190300b76ac_5.remit = .yes :=
  seen_iff check_d190300b76ac_5 e
example : tests check_d190300b76ac_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第三十七条（节选）　地方各级人民政府、科学技术协会、社会科学界联合会和有关单位应当支持科普工作者开展科普工作。
机构身份与应办事项记录
-/
def check_25cf2ed37aa3_37 : Rule :=
  ⟨"地方各级人民政府、科学技术协会、社会科学界联合会和有关单位", "支持科普工作者开展科普工作", .duty⟩
theorem rule_25cf2ed37aa3_37 (e : Evidence) :
    review check_25cf2ed37aa3_37 e = finding check_25cf2ed37aa3_37.role true ↔ e.sameCase = true ∧
    e.identity check_25cf2ed37aa3_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25cf2ed37aa3_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25cf2ed37aa3_37.office check_25cf2ed37aa3_37.remit = .yes :=
  seen_iff check_25cf2ed37aa3_37 e
example : tests check_25cf2ed37aa3_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第四条（节选）　县级以上地方各级人民政府及其有关部门负责监督检查本条例的执行。
机构身份与职责记录
-/
def check_74559b725473_4 : Rule :=
  ⟨"县级以上地方各级人民政府及其有关部门", "监督检查本条例的执行", .responsible⟩
theorem rule_74559b725473_4 (e : Evidence) :
    review check_74559b725473_4 e = finding check_74559b725473_4.role true ↔ e.sameCase = true ∧
    e.identity check_74559b725473_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_74559b725473_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_74559b725473_4.office check_74559b725473_4.remit = .yes :=
  seen_iff check_74559b725473_4 e
example : tests check_74559b725473_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
