import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十一条（节选）　（二）境外进入区内的货物，可以先进区、后报关；
同一事项的主体范围与选择办理
-/
def check_f566009be44a_31 : Rule :=
  ⟨"（二）境外进入区内的货物", "依原条核实的行为主体或事项", "", "先进区、后报关", .choice⟩
theorem rule_f566009be44a_31 (e : Evidence) :
    review check_f566009be44a_31 e = outcome check_f566009be44a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f566009be44a_31.context = .yes ∧ e.party check_f566009be44a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f566009be44a_31.action = .yes ∧ qualification check_f566009be44a_31 e = .yes :=
  review_iff check_f566009be44a_31 e
example : tests check_f566009be44a_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第八条（节选）　企业、个体工商户经营高危险性体育项目的应当依法经行政许可。
同一事项的主体范围与履行义务
-/
def check_a3a2749317dd_8 : Rule :=
  ⟨"企业、个体工商户经营高危险性体育项目的", "依原条核实的行为主体或事项", "依法", "经行政许可", .duty⟩
theorem rule_a3a2749317dd_8 (e : Evidence) :
    review check_a3a2749317dd_8 e = outcome check_a3a2749317dd_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3a2749317dd_8.context = .yes ∧ e.party check_a3a2749317dd_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3a2749317dd_8.action = .yes ∧ qualification check_a3a2749317dd_8 e = .yes :=
  review_iff check_a3a2749317dd_8 e
example : tests check_a3a2749317dd_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第十七条（节选）　乡村集体组织对其投资兴办的城市园林绿化，享有所有权，并负责管理养护。
同一事项的主体范围与行使权利
-/
def check_437065f75dd8_17 : Rule :=
  ⟨"乡村集体组织对其投资兴办的城市园林绿化", "享有所", "", "，并负责管理养护", .right⟩
theorem rule_437065f75dd8_17 (e : Evidence) :
    review check_437065f75dd8_17 e = outcome check_437065f75dd8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_437065f75dd8_17.context = .yes ∧ e.party check_437065f75dd8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_437065f75dd8_17.action = .yes ∧ qualification check_437065f75dd8_17 e = .yes :=
  review_iff check_437065f75dd8_17 e
example : tests check_437065f75dd8_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十五条（节选）　（二）自然资源主管部门应当配合消防救援机构做好消防专项规划的管理工作，保障公共消防设施建设用地；
同一事项的主体范围与履行义务
-/
def check_ef8e53219b83_15 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（二）自然资源主管部门", "", "配合消防救援机构做好消防专项规划的管理工作，保障公共消防设施建设用地", .duty⟩
theorem rule_ef8e53219b83_15 (e : Evidence) :
    review check_ef8e53219b83_15 e = outcome check_ef8e53219b83_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef8e53219b83_15.context = .yes ∧ e.party check_ef8e53219b83_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef8e53219b83_15.action = .yes ∧ qualification check_ef8e53219b83_15 e = .yes :=
  review_iff check_ef8e53219b83_15 e
example : tests check_ef8e53219b83_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第十条（节选）　违法建设处置部门和乡（镇）人民政府对违反历史文化名城、名镇、名村等历史文化遗产保护规划的违法建设，应当及时处置，并保证历史文化遗产的安全性和完整性。
同一事项的主体范围与履行义务
-/
def check_bb9214469b24_10 : Rule :=
  ⟨"违法建设处置部门和乡（镇）人民政府对违反历史文化名城、名镇、名村等历史文化遗产保护规划的违法建设", "依原条核实的行为主体或事项", "及时", "处置，并保证历史文化遗产的安全性和完整性", .duty⟩
theorem rule_bb9214469b24_10 (e : Evidence) :
    review check_bb9214469b24_10 e = outcome check_bb9214469b24_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb9214469b24_10.context = .yes ∧ e.party check_bb9214469b24_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb9214469b24_10.action = .yes ∧ qualification check_bb9214469b24_10 e = .yes :=
  review_iff check_bb9214469b24_10 e
example : tests check_bb9214469b24_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第三十三条（节选）　危险货物运输车辆应当悬挂危险货物运输标志，配备合格的安全防护设备，并符合相关技术标准。
同一事项的主体范围与履行义务
-/
def check_5a4237eca946_33 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "危险货物运输车辆", "", "悬挂危险货物运输标志，配备合格的安全防护设备，并符合相关技术标准", .duty⟩
theorem rule_5a4237eca946_33 (e : Evidence) :
    review check_5a4237eca946_33 e = outcome check_5a4237eca946_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a4237eca946_33.context = .yes ∧ e.party check_5a4237eca946_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a4237eca946_33.action = .yes ∧ qualification check_5a4237eca946_33 e = .yes :=
  review_iff check_5a4237eca946_33 e
example : tests check_5a4237eca946_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第十八条（节选）　（四）国家和本省禁止生产经营的食品。
同一事项的主体范围与禁止行为
-/
def check_13c31f72871c_18 : Rule :=
  ⟨"（四）国家和本省", "依原条核实的行为主体或事项", "", "生产经营的食品", .ban⟩
theorem rule_13c31f72871c_18 (e : Evidence) :
    review check_13c31f72871c_18 e = outcome check_13c31f72871c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_18.context = .yes ∧ e.party check_13c31f72871c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_18.action = .yes ∧ qualification check_13c31f72871c_18 e = .yes :=
  review_iff check_13c31f72871c_18 e
example : tests check_13c31f72871c_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
