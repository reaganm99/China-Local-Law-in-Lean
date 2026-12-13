import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第十二条（节选）　市、县（区）档案主管部门应当会同有关部门、档案馆，建立健全本行政区域重要会议、重点领域、重大项目以及重大活动、突发事件等重要档案管理工作机制，制定重要档案收集整理、移交保管、保护利用等制度。
明示主体的整句履行义务
-/
def check_ce4ce292a7cb_12 : Rule :=
  ⟨"市、县（区）档案主管部门", "市、县（区）档案主管部门", "", "会同有关部门、档案馆，建立健全本行政区域重要会议、重点领域、重大项目以及重大活动、突发事件等重要档案管理工作机制，制定重要档案收集整理、移交保管、保护利用等制度", .duty⟩
theorem rule_ce4ce292a7cb_12 (e : Evidence) :
    review check_ce4ce292a7cb_12 e = outcome check_ce4ce292a7cb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce4ce292a7cb_12.context = .yes ∧ e.party check_ce4ce292a7cb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce4ce292a7cb_12.action = .yes ∧ qualification check_ce4ce292a7cb_12 e = .yes :=
  review_iff check_ce4ce292a7cb_12 e
example : tests check_ce4ce292a7cb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第五条（节选）　开发区管理机构、风景名胜区管理机构应当做好管理区域内的消防安全工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责。
明示主体的整句履行义务
-/
def check_117594f21418_5 : Rule :=
  ⟨"开发区管理机构、风景名胜区管理机构", "开发区管理机构、风景名胜区管理机构", "", "做好管理区域内的消防安全工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责", .duty⟩
theorem rule_117594f21418_5 (e : Evidence) :
    review check_117594f21418_5 e = outcome check_117594f21418_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_117594f21418_5.context = .yes ∧ e.party check_117594f21418_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_117594f21418_5.action = .yes ∧ qualification check_117594f21418_5 e = .yes :=
  review_iff check_117594f21418_5 e
example : tests check_117594f21418_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二十七条（节选）　市、县（区）人民政府应当落实和完善消防工作责任制，对有关部门和下一级人民政府履行消防安全职责的情况进行监督检查。
明示主体的整句履行义务
-/
def check_117594f21418_27 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "落实和完善消防工作责任制，对有关部门和下一级人民政府履行消防安全职责的情况进行监督检查", .duty⟩
theorem rule_117594f21418_27 (e : Evidence) :
    review check_117594f21418_27 e = outcome check_117594f21418_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_117594f21418_27.context = .yes ∧ e.party check_117594f21418_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_117594f21418_27.action = .yes ∧ qualification check_117594f21418_27 e = .yes :=
  review_iff check_117594f21418_27 e
example : tests check_117594f21418_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二十九条（节选）　应急管理、住房和城乡建设、公安、市场监督管理、消防救援机构和乡镇人民政府、街道办事处等单位应当互相配合，定期组织开展火灾隐患排查，对火灾高发区域以及重点场所，加强消防监督检查联合执法和信息共享。
明示主体的整句履行义务
-/
def check_117594f21418_29 : Rule :=
  ⟨"应急管理、住房和城乡建设、公安、市场监督管理、消防救援机构和乡镇人民政府、街道办事处等单位", "应急管理、住房和城乡建设、公安、市场监督管理、消防救援机构和乡镇人民政府、街道办事处等单位", "", "互相配合，定期组织开展火灾隐患排查，对火灾高发区域以及重点场所，加强消防监督检查联合执法和信息共享", .duty⟩
theorem rule_117594f21418_29 (e : Evidence) :
    review check_117594f21418_29 e = outcome check_117594f21418_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_117594f21418_29.context = .yes ∧ e.party check_117594f21418_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_117594f21418_29.action = .yes ∧ qualification check_117594f21418_29 e = .yes :=
  review_iff check_117594f21418_29 e
example : tests check_117594f21418_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第二十五条（节选）　市、县（区）人民政府市容环境卫生主管部门应当会同公安机关交通管理部门，科学合理确定生活垃圾运输作业时间和路线，避开城市交通拥堵时段与路线，避免噪声扰民。
明示主体的整句履行义务
-/
def check_08e395906c66_25 : Rule :=
  ⟨"市、县（区）人民政府市容环境卫生主管部门", "市、县（区）人民政府市容环境卫生主管部门", "", "会同公安机关交通管理部门，科学合理确定生活垃圾运输作业时间和路线，避开城市交通拥堵时段与路线，避免噪声扰民", .duty⟩
theorem rule_08e395906c66_25 (e : Evidence) :
    review check_08e395906c66_25 e = outcome check_08e395906c66_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_08e395906c66_25.context = .yes ∧ e.party check_08e395906c66_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08e395906c66_25.action = .yes ∧ qualification check_08e395906c66_25 e = .yes :=
  review_iff check_08e395906c66_25 e
example : tests check_08e395906c66_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
