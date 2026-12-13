import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第四条（节选）　县级以上人民政府负责管理地震工作的部门或者机构，负责本行政区域内的地震安全性评价和抗震设防要求的监督管理工作。
机构身份与职责记录
-/
def check_7fb85d647a08_4 : Rule :=
  ⟨"县级以上人民政府", "管理地震工作的部门或者机构，负责本行政区域内的地震安全性评价和抗震设防要求的监督管理工作", .responsible⟩
theorem rule_7fb85d647a08_4 (e : Evidence) :
    review check_7fb85d647a08_4 e = finding check_7fb85d647a08_4.role true ↔ e.sameCase = true ∧
    e.identity check_7fb85d647a08_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fb85d647a08_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fb85d647a08_4.office check_7fb85d647a08_4.remit = .yes :=
  seen_iff check_7fb85d647a08_4 e
example : tests check_7fb85d647a08_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第十条（节选）　州（市）、县级人民政府教育行政部门应当按照公平、公开的原则，根据适龄儿童、少年的数量和分布状况，合理划分学区，确定本行政区域公办学校接受学生的数量，制定招生计划，并向社会公布。
机构身份与应办事项记录
-/
def check_824ff4829c3a_10 : Rule :=
  ⟨"州（市）、县级人民政府教育行政部门", "按照公平、公开的原则，根据适龄儿童、少年的数量和分布状况，合理划分学区，确定本行政区域公办学校接受学生的数量，制定招生计划，并向社会公布", .duty⟩
theorem rule_824ff4829c3a_10 (e : Evidence) :
    review check_824ff4829c3a_10 e = finding check_824ff4829c3a_10.role true ↔ e.sameCase = true ∧
    e.identity check_824ff4829c3a_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_824ff4829c3a_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_824ff4829c3a_10.office check_824ff4829c3a_10.remit = .yes :=
  seen_iff check_824ff4829c3a_10 e
example : tests check_824ff4829c3a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四条（节选）　县级以上人民政府林业草原主管部门负责本行政区域内的草原监督管理工作。
机构身份与职责记录
-/
def check_d4ff5d87c899_4 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "本行政区域内的草原监督管理工作", .responsible⟩
theorem rule_d4ff5d87c899_4 (e : Evidence) :
    review check_d4ff5d87c899_4 e = finding check_d4ff5d87c899_4.role true ↔ e.sameCase = true ∧
    e.identity check_d4ff5d87c899_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4ff5d87c899_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4ff5d87c899_4.office check_d4ff5d87c899_4.remit = .yes :=
  seen_iff check_d4ff5d87c899_4 e
example : tests check_d4ff5d87c899_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第二十八条（节选）　省、州、市人民政府林业草原主管部门应当根据国务院林业草原主管部门制定的草原载畜量标准，结合当地实际情况，制定并公布本行政区域内不同草原类型等级的具体载畜量标准，报上级林业草原主管部门备案。
机构身份与应办事项记录
-/
def check_d4ff5d87c899_28 : Rule :=
  ⟨"省、州、市人民政府林业草原主管部门", "根据国务院林业草原主管部门制定的草原载畜量标准，结合当地实际情况，制定并公布本行政区域内不同草原类型等级的具体载畜量标准，报上级林业草原主管部门备案", .duty⟩
theorem rule_d4ff5d87c899_28 (e : Evidence) :
    review check_d4ff5d87c899_28 e = finding check_d4ff5d87c899_28.role true ↔ e.sameCase = true ∧
    e.identity check_d4ff5d87c899_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4ff5d87c899_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4ff5d87c899_28.office check_d4ff5d87c899_28.remit = .yes :=
  seen_iff check_d4ff5d87c899_28 e
example : tests check_d4ff5d87c899_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第六十条（节选）　县级以上人民政府林业草原主管部门应当建立举报制度，公布举报电话和通信地址，及时查处举报案件。
机构身份与应办事项记录
-/
def check_d4ff5d87c899_60 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "建立举报制度，公布举报电话和通信地址，及时查处举报案件", .duty⟩
theorem rule_d4ff5d87c899_60 (e : Evidence) :
    review check_d4ff5d87c899_60 e = finding check_d4ff5d87c899_60.role true ↔ e.sameCase = true ∧
    e.identity check_d4ff5d87c899_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4ff5d87c899_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4ff5d87c899_60.office check_d4ff5d87c899_60.remit = .yes :=
  seen_iff check_d4ff5d87c899_60 e
example : tests check_d4ff5d87c899_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第四条（节选）　各级人民政府民族事务行政主管部门负责本条例的实施。
机构身份与职责记录
-/
def check_f4a70640f0d7_4 : Rule :=
  ⟨"各级人民政府民族事务行政主管部门", "本条例的实施", .responsible⟩
theorem rule_f4a70640f0d7_4 (e : Evidence) :
    review check_f4a70640f0d7_4 e = finding check_f4a70640f0d7_4.role true ↔ e.sameCase = true ∧
    e.identity check_f4a70640f0d7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4a70640f0d7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4a70640f0d7_4.office check_f4a70640f0d7_4.remit = .yes :=
  seen_iff check_f4a70640f0d7_4 e
example : tests check_f4a70640f0d7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第三条（节选）　省人民政府交通管理部门主管全省道路运输管理工作，县级以上人民政府交通管理部门负责组织领导本行政区域内的道路运输管理工作。
机构身份与职责记录
-/
def check_2b44766a6920_3 : Rule :=
  ⟨"省人民政府交通管理部门", "全省道路运输管理工作，县级以上人民政府交通管理部门负责组织领导本行政区域内的道路运输管理工作", .responsible⟩
theorem rule_2b44766a6920_3 (e : Evidence) :
    review check_2b44766a6920_3 e = finding check_2b44766a6920_3.role true ↔ e.sameCase = true ∧
    e.identity check_2b44766a6920_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b44766a6920_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b44766a6920_3.office check_2b44766a6920_3.remit = .yes :=
  seen_iff check_2b44766a6920_3 e
example : tests check_2b44766a6920_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第十条（节选）　省人民政府交通运输主管部门应当建立完善投诉举报受理制度，公布投诉举报受理方式、处理程序、处理时限等事项。
机构身份与应办事项记录
-/
def check_32250ed8d37c_10 : Rule :=
  ⟨"省人民政府交通运输主管部门", "建立完善投诉举报受理制度，公布投诉举报受理方式、处理程序、处理时限等事项", .duty⟩
theorem rule_32250ed8d37c_10 (e : Evidence) :
    review check_32250ed8d37c_10 e = finding check_32250ed8d37c_10.role true ↔ e.sameCase = true ∧
    e.identity check_32250ed8d37c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32250ed8d37c_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32250ed8d37c_10.office check_32250ed8d37c_10.remit = .yes :=
  seen_iff check_32250ed8d37c_10 e
example : tests check_32250ed8d37c_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
