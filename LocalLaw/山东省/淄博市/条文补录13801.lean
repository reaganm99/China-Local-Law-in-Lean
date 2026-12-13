import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第十一条（节选）　专利权人或者专利实施被许可人有权在其产品、产品包装或者产品说明书上标注专利标识。
适用语境与行使权利
-/
def check_c70014a067ec_11 : Rule :=
  ⟨"专利权人或者专利实施被许可人", "专利权人或者专利实施被许可人", "", "在其产品、产品包装或者产品说明书上标注专利标识", .right⟩
theorem rule_c70014a067ec_11 (e : Evidence) :
    review check_c70014a067ec_11 e = outcome check_c70014a067ec_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c70014a067ec_11.context = .yes ∧ e.party check_c70014a067ec_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c70014a067ec_11.action = .yes ∧ qualification check_c70014a067ec_11 e = .yes :=
  review_iff check_c70014a067ec_11 e
example : tests check_c70014a067ec_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十三条（节选）　政府投资的信息工程项目，投资主管部门在按照程序审批前，应当征求信息化主管部门的意见。
适用语境与履行义务
-/
def check_a29dac7b1305_13 : Rule :=
  ⟨"政府投资的信息工程项目，投资主管部门在按照程序审批前", "政府投资的信息工程项目，投资主管部门在按照程序审批前", "", "征求信息化主管部门的意见", .duty⟩
theorem rule_a29dac7b1305_13 (e : Evidence) :
    review check_a29dac7b1305_13 e = outcome check_a29dac7b1305_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29dac7b1305_13.context = .yes ∧ e.party check_a29dac7b1305_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29dac7b1305_13.action = .yes ∧ qualification check_a29dac7b1305_13 e = .yes :=
  review_iff check_a29dac7b1305_13 e
example : tests check_a29dac7b1305_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第二十五条（节选）　乘客违反乘坐规则，经劝阻不改正的，驾驶员、乘务员可以拒绝为其提供营运服务。
适用语境与选择办理
-/
def check_84ff438e164a_25 : Rule :=
  ⟨"乘客违反乘坐规则，经劝阻不改正的", "驾驶员、乘务员", "", "拒绝为其提供营运服务", .choice⟩
theorem rule_84ff438e164a_25 (e : Evidence) :
    review check_84ff438e164a_25 e = outcome check_84ff438e164a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_84ff438e164a_25.context = .yes ∧ e.party check_84ff438e164a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84ff438e164a_25.action = .yes ∧ qualification check_84ff438e164a_25 e = .yes :=
  review_iff check_84ff438e164a_25 e
example : tests check_84ff438e164a_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第三十一条（节选）　市、区县城乡建设档案管理机构应当建设标准化、智能化档案库房。
适用语境与履行义务
-/
def check_acc2d22a4989_31 : Rule :=
  ⟨"市、区县城乡建设档案管理机构", "市、区县城乡建设档案管理机构", "", "建设标准化、智能化档案库房", .duty⟩
theorem rule_acc2d22a4989_31 (e : Evidence) :
    review check_acc2d22a4989_31 e = outcome check_acc2d22a4989_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_acc2d22a4989_31.context = .yes ∧ e.party check_acc2d22a4989_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acc2d22a4989_31.action = .yes ∧ qualification check_acc2d22a4989_31 e = .yes :=
  review_iff check_acc2d22a4989_31 e
example : tests check_acc2d22a4989_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第三十五条（节选）　城乡规划、城市管理和行政执法、住房和城乡建设等部门，应当将城乡规划实施过程中建设、施工、监理、规划编制、勘察设计、测绘、规划技术服务、施工图审查等单位及个人违反城乡规划法律、法规和本办法的行为纳入本市社会信用档案。
适用语境与履行义务
-/
def check_06f1855bafa6_35 : Rule :=
  ⟨"城乡规划、城市管理和行政执法、住房和城乡建设等部门", "城乡规划、城市管理和行政执法、住房和城乡建设等部门", "", "将城乡规划实施过程中建设、施工、监理、规划编制、勘察设计、测绘、规划技术服务、施工图审查等单位及个人违反城乡规划法律、法规和本办法的行为纳入本市社会信用档案", .duty⟩
theorem rule_06f1855bafa6_35 (e : Evidence) :
    review check_06f1855bafa6_35 e = outcome check_06f1855bafa6_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_06f1855bafa6_35.context = .yes ∧ e.party check_06f1855bafa6_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06f1855bafa6_35.action = .yes ∧ qualification check_06f1855bafa6_35 e = .yes :=
  review_iff check_06f1855bafa6_35 e
example : tests check_06f1855bafa6_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
