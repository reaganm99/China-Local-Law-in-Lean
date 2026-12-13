import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三十七条（节选）　逾期不采取治理措施的，生态环境行政部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；
同一主体整组行为的选择办理
-/
def check_d069bc92b48a_37 : Rule :=
  ⟨"逾期不采取治理措施的", "生态环境行政部门", "", "指定有治理能力的单位代为治理，所需费用由违法者承担", .choice⟩
theorem rule_d069bc92b48a_37 (e : Evidence) :
    review check_d069bc92b48a_37 e = outcome check_d069bc92b48a_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_37.context = .yes ∧ e.party check_d069bc92b48a_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_37.action = .yes ∧ qualification check_d069bc92b48a_37 e = .yes :=
  review_iff check_d069bc92b48a_37 e
example : tests check_d069bc92b48a_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第十三条（节选）　优势产区县（市）人民政府应当组织伊犁马养殖企业、合作社、家庭牧场、养殖大户开展联合育种，提高良种繁育能力。
同一主体整组行为的履行义务
-/
def check_9a4910c22a0c_13 : Rule :=
  ⟨"本条适用范围与共同条件", "优势产区县（市）人民政府", "", "组织伊犁马养殖企业、合作社、家庭牧场、养殖大户开展联合育种，提高良种繁育能力", .duty⟩
theorem rule_9a4910c22a0c_13 (e : Evidence) :
    review check_9a4910c22a0c_13 e = outcome check_9a4910c22a0c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a4910c22a0c_13.context = .yes ∧ e.party check_9a4910c22a0c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a4910c22a0c_13.action = .yes ∧ qualification check_9a4910c22a0c_13 e = .yes :=
  review_iff check_9a4910c22a0c_13 e
example : tests check_9a4910c22a0c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第十六条（节选）　尼勒克县农业农村主管部门应当制定隔离区养蜂规划，合理确定新疆黑蜂饲养规模和养蜂点布局，并向社会公布。
同一主体整组行为的履行义务
-/
def check_08700f950505_16 : Rule :=
  ⟨"本条适用范围与共同条件", "尼勒克县农业农村主管部门", "", "制定隔离区养蜂规划，合理确定新疆黑蜂饲养规模和养蜂点布局，并向社会公布", .duty⟩
theorem rule_08700f950505_16 (e : Evidence) :
    review check_08700f950505_16 e = outcome check_08700f950505_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_16.context = .yes ∧ e.party check_08700f950505_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_16.action = .yes ∧ qualification check_08700f950505_16 e = .yes :=
  review_iff check_08700f950505_16 e
example : tests check_08700f950505_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第十八条（节选）　尼勒克县农业农村主管部门应当指导隔离区内养蜂的单位和个人，按照新疆黑蜂标准化蜂场管理规范进行养殖。
同一主体整组行为的履行义务
-/
def check_08700f950505_18 : Rule :=
  ⟨"本条适用范围与共同条件", "尼勒克县农业农村主管部门", "", "指导隔离区内养蜂的单位和个人，按照新疆黑蜂标准化蜂场管理规范进行养殖", .duty⟩
theorem rule_08700f950505_18 (e : Evidence) :
    review check_08700f950505_18 e = outcome check_08700f950505_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_18.context = .yes ∧ e.party check_08700f950505_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_18.action = .yes ∧ qualification check_08700f950505_18 e = .yes :=
  review_iff check_08700f950505_18 e
example : tests check_08700f950505_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
