import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第五条（节选）　县级以上人民政府根据本行政区域中医药管理工作需要，建立中医药发展联席会议制度，协调解决本行政区域中医药发展中的重大问题。
分句明示机构与承办事项
-/
def check_b4d0975baf0a_5 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域中医药管理工作需要，建立中医药发展联席会议制度，协调解决本行政区域中医药发展中的重大问题", .responsible⟩
theorem rule_b4d0975baf0a_5 (e : Evidence) :
    review check_b4d0975baf0a_5 e = finding check_b4d0975baf0a_5.role true ↔ e.sameCase = true ∧
    e.identity check_b4d0975baf0a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4d0975baf0a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4d0975baf0a_5.office check_b4d0975baf0a_5.remit = .yes :=
  seen_iff check_b4d0975baf0a_5 e
example : tests check_b4d0975baf0a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第二十条（节选）　女职工委员会、女职工委员在企业工会领导下开展工作，代表和维护女职工的合法权益和特殊利益。
分句明示机构与承办事项
-/
def check_a5e0560f81e7_20 : Rule :=
  ⟨"女职工委员会、女职工委员在企业工会", "领导下开展工作，代表和维护女职工的合法权益和特殊利益", .responsible⟩
theorem rule_a5e0560f81e7_20 (e : Evidence) :
    review check_a5e0560f81e7_20 e = finding check_a5e0560f81e7_20.role true ↔ e.sameCase = true ∧
    e.identity check_a5e0560f81e7_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5e0560f81e7_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5e0560f81e7_20.office check_a5e0560f81e7_20.remit = .yes :=
  seen_iff check_a5e0560f81e7_20 e
example : tests check_a5e0560f81e7_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四十三条（节选）　财政、扶贫开发和其他扶贫项目主管部门依法对扶贫资金管理使用情况进行监督检查；
分句明示机构与承办事项
-/
def check_26c40f5c1c83_43 : Rule :=
  ⟨"财政、扶贫开发和其他扶贫项目主管部门", "依法对扶贫资金管理使用情况进行监督检查", .responsible⟩
theorem rule_26c40f5c1c83_43 (e : Evidence) :
    review check_26c40f5c1c83_43 e = finding check_26c40f5c1c83_43.role true ↔ e.sameCase = true ∧
    e.identity check_26c40f5c1c83_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26c40f5c1c83_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26c40f5c1c83_43.office check_26c40f5c1c83_43.remit = .yes :=
  seen_iff check_26c40f5c1c83_43 e
example : tests check_26c40f5c1c83_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第五条（节选）　省无线电监测机构在省无线电管理机构领导下，对无线电信号实施监测，查找无线电干扰源和未经许可设置、使用的无线电台（站）。
分句明示机构与承办事项
-/
def check_f4f7a9a06d81_5 : Rule :=
  ⟨"省无线电监测机构在省无线电管理机构", "领导下，对无线电信号实施监测，查找无线电干扰源和未经许可设置、使用的无线电台（站）", .responsible⟩
theorem rule_f4f7a9a06d81_5 (e : Evidence) :
    review check_f4f7a9a06d81_5 e = finding check_f4f7a9a06d81_5.role true ↔ e.sameCase = true ∧
    e.identity check_f4f7a9a06d81_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4f7a9a06d81_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4f7a9a06d81_5.office check_f4f7a9a06d81_5.remit = .yes :=
  seen_iff check_f4f7a9a06d81_5 e
example : tests check_f4f7a9a06d81_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第二条（节选）　各级人民政府林业主管部门负责森林防火的具体实施工作。
分句明示机构与承办事项
-/
def check_92b41408f060_2 : Rule :=
  ⟨"各级人民政府林业主管部门", "负责森林防火的具体实施工作", .responsible⟩
theorem rule_92b41408f060_2 (e : Evidence) :
    review check_92b41408f060_2 e = finding check_92b41408f060_2.role true ↔ e.sameCase = true ∧
    e.identity check_92b41408f060_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92b41408f060_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92b41408f060_2.office check_92b41408f060_2.remit = .yes :=
  seen_iff check_92b41408f060_2 e
example : tests check_92b41408f060_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第五条（节选）　县级以上人民政府发展改革、科学技术、财政、住房和城乡建设、交通运输、农业农村、应急管理、市场监督管理等主管部门在各自职责范围内负责磷石膏污染防治的监督管理，推动磷石膏综合利用。
分句明示机构与承办事项
-/
def check_218f6b4eadcd_5 : Rule :=
  ⟨"县级以上人民政府发展改革、科学技术、财政、住房和城乡建设、交通运输、农业农村、应急管理、市场监督管理等主管部门", "在各自职责范围内负责磷石膏污染防治的监督管理，推动磷石膏综合利用", .responsible⟩
theorem rule_218f6b4eadcd_5 (e : Evidence) :
    review check_218f6b4eadcd_5 e = finding check_218f6b4eadcd_5.role true ↔ e.sameCase = true ∧
    e.identity check_218f6b4eadcd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_218f6b4eadcd_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_218f6b4eadcd_5.office check_218f6b4eadcd_5.remit = .yes :=
  seen_iff check_218f6b4eadcd_5 e
example : tests check_218f6b4eadcd_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第三条（节选）　建设、规划、公安消防、工商行政管理、安全生产监督、质量技术监督等部门按照各自职责，协同做好有关防雷工作。
分句明示机构与承办事项
-/
def check_0be4e1b69f9a_3 : Rule :=
  ⟨"建设、规划、公安消防、工商行政管理、安全生产监督、质量技术监督等部门", "按照各自职责，协同做好有关防雷工作", .responsible⟩
theorem rule_0be4e1b69f9a_3 (e : Evidence) :
    review check_0be4e1b69f9a_3 e = finding check_0be4e1b69f9a_3.role true ↔ e.sameCase = true ∧
    e.identity check_0be4e1b69f9a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0be4e1b69f9a_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0be4e1b69f9a_3.office check_0be4e1b69f9a_3.remit = .yes :=
  seen_iff check_0be4e1b69f9a_3 e
example : tests check_0be4e1b69f9a_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
