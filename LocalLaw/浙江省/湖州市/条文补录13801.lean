import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第十二条（节选）　停车供需矛盾突出的住宅小区、单位可以依法对小区共有部位、单位专有区域进行改建，用于增设停车泊位或者立体机械停车设施。
适用语境与选择办理
-/
def check_772446791586_12 : Rule :=
  ⟨"停车供需矛盾突出的住宅小区、单位", "停车供需矛盾突出的住宅小区、单位", "", "依法对小区共有部位、单位专有区域进行改建，用于增设停车泊位或者立体机械停车设施", .choice⟩
theorem rule_772446791586_12 (e : Evidence) :
    review check_772446791586_12 e = outcome check_772446791586_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_772446791586_12.context = .yes ∧ e.party check_772446791586_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_772446791586_12.action = .yes ∧ qualification check_772446791586_12 e = .yes :=
  review_iff check_772446791586_12 e
example : tests check_772446791586_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四十二条（节选）　市、区县人民政府应当明确有关部门监督管理职责，及时调整声环境功能区划分，构建功能区声环境质量自动监测网络。
适用语境与履行义务
-/
def check_8e345b48dcf6_42 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "", "明确有关部门监督管理职责，及时调整声环境功能区划分，构建功能区声环境质量自动监测网络", .duty⟩
theorem rule_8e345b48dcf6_42 (e : Evidence) :
    review check_8e345b48dcf6_42 e = outcome check_8e345b48dcf6_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e345b48dcf6_42.context = .yes ∧ e.party check_8e345b48dcf6_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e345b48dcf6_42.action = .yes ∧ qualification check_8e345b48dcf6_42 e = .yes :=
  review_iff check_8e345b48dcf6_42 e
example : tests check_8e345b48dcf6_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第七条（节选）　市、区县人民政府相关部门、金融机构、社会组织等应当持续开展绿色金融宣传教育,引导市场主体和社会公众有序参与绿色金融活动。
适用语境与履行义务
-/
def check_27125dec9468_7 : Rule :=
  ⟨"市、区县人民政府相关部门、金融机构、社会组织等", "市、区县人民政府相关部门、金融机构、社会组织等", "", "持续开展绿色金融宣传教育,引导市场主体和社会公众有序参与绿色金融活动", .duty⟩
theorem rule_27125dec9468_7 (e : Evidence) :
    review check_27125dec9468_7 e = outcome check_27125dec9468_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_27125dec9468_7.context = .yes ∧ e.party check_27125dec9468_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27125dec9468_7.action = .yes ∧ qualification check_27125dec9468_7 e = .yes :=
  review_iff check_27125dec9468_7 e
example : tests check_27125dec9468_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第十五条（节选）　协调的停车场距离活动场所较远且通行不便的，承办者应当提供接驳服务。
适用语境与履行义务
-/
def check_613df14624c2_15 : Rule :=
  ⟨"协调的停车场距离活动场所较远且通行不便的", "承办者", "", "提供接驳服务", .duty⟩
theorem rule_613df14624c2_15 (e : Evidence) :
    review check_613df14624c2_15 e = outcome check_613df14624c2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_613df14624c2_15.context = .yes ∧ e.party check_613df14624c2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_613df14624c2_15.action = .yes ∧ qualification check_613df14624c2_15 e = .yes :=
  review_iff check_613df14624c2_15 e
example : tests check_613df14624c2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第二十五条（节选）　调解组织、调解员等知悉矛盾纠纷后，可以主动与当事人联系，告知、引导当事人通过调解化解矛盾纠纷。
适用语境与选择办理
-/
def check_eaa655a05615_25 : Rule :=
  ⟨"调解组织、调解员等知悉矛盾纠纷后", "调解组织、调解员等知悉矛盾纠纷后", "", "主动与当事人联系，告知、引导当事人通过调解化解矛盾纠纷", .choice⟩
theorem rule_eaa655a05615_25 (e : Evidence) :
    review check_eaa655a05615_25 e = outcome check_eaa655a05615_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_eaa655a05615_25.context = .yes ∧ e.party check_eaa655a05615_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eaa655a05615_25.action = .yes ∧ qualification check_eaa655a05615_25 e = .yes :=
  review_iff check_eaa655a05615_25 e
example : tests check_eaa655a05615_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
