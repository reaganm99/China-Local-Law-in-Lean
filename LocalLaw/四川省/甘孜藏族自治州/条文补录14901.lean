import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十六条（节选）　村（居）民委员会应当加强消防管理和宣传教育，完善消防制度，开展消防安全巡查和检查，做好群众性自防自救工作。
明示主体的整句履行义务
-/
def check_1a9fd1a0ccfc_26 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "", "加强消防管理和宣传教育，完善消防制度，开展消防安全巡查和检查，做好群众性自防自救工作", .duty⟩
theorem rule_1a9fd1a0ccfc_26 (e : Evidence) :
    review check_1a9fd1a0ccfc_26 e = outcome check_1a9fd1a0ccfc_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a9fd1a0ccfc_26.context = .yes ∧ e.party check_1a9fd1a0ccfc_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a9fd1a0ccfc_26.action = .yes ∧ qualification check_1a9fd1a0ccfc_26 e = .yes :=
  review_iff check_1a9fd1a0ccfc_26 e
example : tests check_1a9fd1a0ccfc_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第十六条（节选）　自治州、县（市）人民政府林业和草原行政主管部门应当会同本级应急管理、发展改革、财政、交通运输等部门编制本行政区域的森林草原防火规划，报本级人民政府批准后组织实施，并报上一级人民政府林业和草原行政主管部门备案。
明示主体的整句履行义务
-/
def check_e735523eaed2_16 : Rule :=
  ⟨"自治州、县（市）人民政府林业和草原行政主管部门", "自治州、县（市）人民政府林业和草原行政主管部门", "", "会同本级应急管理、发展改革、财政、交通运输等部门编制本行政区域的森林草原防火规划，报本级人民政府批准后组织实施，并报上一级人民政府林业和草原行政主管部门备案", .duty⟩
theorem rule_e735523eaed2_16 (e : Evidence) :
    review check_e735523eaed2_16 e = outcome check_e735523eaed2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_16.context = .yes ∧ e.party check_e735523eaed2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_16.action = .yes ∧ qualification check_e735523eaed2_16 e = .yes :=
  review_iff check_e735523eaed2_16 e
example : tests check_e735523eaed2_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第十九条（节选）　县（市）人民政府应当组织乡（镇）人民政府、街道办事处根据森林火灾应急预案制定森林火灾应急处置办法。
明示主体的整句履行义务
-/
def check_e735523eaed2_19 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "组织乡（镇）人民政府、街道办事处根据森林火灾应急预案制定森林火灾应急处置办法", .duty⟩
theorem rule_e735523eaed2_19 (e : Evidence) :
    review check_e735523eaed2_19 e = outcome check_e735523eaed2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_19.context = .yes ∧ e.party check_e735523eaed2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_19.action = .yes ∧ qualification check_e735523eaed2_19 e = .yes :=
  review_iff check_e735523eaed2_19 e
example : tests check_e735523eaed2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十三条（节选）　自治州、县（市）人民政府应当根据调查报告，确定火灾责任单位和责任人，并依法处理。
明示主体的整句履行义务
-/
def check_e735523eaed2_43 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "根据调查报告，确定火灾责任单位和责任人，并依法处理", .duty⟩
theorem rule_e735523eaed2_43 (e : Evidence) :
    review check_e735523eaed2_43 e = outcome check_e735523eaed2_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_43.context = .yes ∧ e.party check_e735523eaed2_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_43.action = .yes ∧ qualification check_e735523eaed2_43 e = .yes :=
  review_iff check_e735523eaed2_43 e
example : tests check_e735523eaed2_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二十一条（节选）　自治州人民政府生态环境主管部门派出机构应当会同县（市）人民政府水行政、住房和城乡建设、农业农村等部门，排查农村饮用水水源周边环境隐患，建立风险源名录。
明示主体的整句履行义务
-/
def check_723ccc214c44_21 : Rule :=
  ⟨"自治州人民政府生态环境主管部门派出机构", "自治州人民政府生态环境主管部门派出机构", "", "会同县（市）人民政府水行政、住房和城乡建设、农业农村等部门，排查农村饮用水水源周边环境隐患，建立风险源名录", .duty⟩
theorem rule_723ccc214c44_21 (e : Evidence) :
    review check_723ccc214c44_21 e = outcome check_723ccc214c44_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_723ccc214c44_21.context = .yes ∧ e.party check_723ccc214c44_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_723ccc214c44_21.action = .yes ∧ qualification check_723ccc214c44_21 e = .yes :=
  review_iff check_723ccc214c44_21 e
example : tests check_723ccc214c44_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
