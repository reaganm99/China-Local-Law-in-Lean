import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第三十三条（节选）　单位或者个人发现公共供水水质受到污染，应当向供水用水、卫生健康主管部门或者供水企业报告，
首项明确行为的履行义务
-/
def check_eebe28fada6e_33 : Rule :=
  ⟨"单位或者个人发现公共供水水质受到污染，", "本分句依上下文确定的适用主体", "", "向供水用水、卫生健康主管部门或者供水企业报告", .duty⟩
theorem rule_eebe28fada6e_33 (e : Evidence) :
    review check_eebe28fada6e_33 e = outcome check_eebe28fada6e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_eebe28fada6e_33.context = .yes ∧ e.party check_eebe28fada6e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eebe28fada6e_33.action = .yes ∧ qualification check_eebe28fada6e_33 e = .yes :=
  review_iff check_eebe28fada6e_33 e
example : tests check_eebe28fada6e_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第八条（节选）　华侨可以依法在本市申请成立社会团体并开展活动，
首项明确行为的选择办理
-/
def check_54ae7fbd9045_8 : Rule :=
  ⟨"华侨", "本分句依上下文确定的适用主体", "依法", "在本市申请成立社会团体并开展活动", .choice⟩
theorem rule_54ae7fbd9045_8 (e : Evidence) :
    review check_54ae7fbd9045_8 e = outcome check_54ae7fbd9045_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_54ae7fbd9045_8.context = .yes ∧ e.party check_54ae7fbd9045_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54ae7fbd9045_8.action = .yes ∧ qualification check_54ae7fbd9045_8 e = .yes :=
  review_iff check_54ae7fbd9045_8 e
example : tests check_54ae7fbd9045_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第七条（节选）　残疾人联合会应当会同同级卫生主管部门指定医疗机构为残疾人进行残疾类别和等级鉴定，
首项明确行为的履行义务
-/
def check_074fdcd7c4ad_7 : Rule :=
  ⟨"残疾人联合会", "本分句依上下文确定的适用主体", "", "会同同级卫生主管部门指定医疗机构为残疾人进行残疾类别和等级鉴定", .duty⟩
theorem rule_074fdcd7c4ad_7 (e : Evidence) :
    review check_074fdcd7c4ad_7 e = outcome check_074fdcd7c4ad_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_074fdcd7c4ad_7.context = .yes ∧ e.party check_074fdcd7c4ad_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_074fdcd7c4ad_7.action = .yes ∧ qualification check_074fdcd7c4ad_7 e = .yes :=
  review_iff check_074fdcd7c4ad_7 e
example : tests check_074fdcd7c4ad_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第十七条（节选）　依照本条例规定行使海洋环境监督管理权的部门可以在海上实行联合执法，
首项明确行为的选择办理
-/
def check_5dad91f0e2d5_17 : Rule :=
  ⟨"本条适用范围与共同条件", "依照本条例规定行使海洋环境监督管理权的部门", "", "在海上实行联合执法", .choice⟩
theorem rule_5dad91f0e2d5_17 (e : Evidence) :
    review check_5dad91f0e2d5_17 e = outcome check_5dad91f0e2d5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dad91f0e2d5_17.context = .yes ∧ e.party check_5dad91f0e2d5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dad91f0e2d5_17.action = .yes ∧ qualification check_5dad91f0e2d5_17 e = .yes :=
  review_iff check_5dad91f0e2d5_17 e
example : tests check_5dad91f0e2d5_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第四条（节选）　市及区(市)县人民政府应当把特种海产品的生产和资源保护纳入国民经济发展计划，
首项明确行为的履行义务
-/
def check_dd30426d3c99_4 : Rule :=
  ⟨"本条适用范围与共同条件", "市及区(市)县人民政府", "", "把特种海产品的生产和资源保护纳入国民经济发展计划", .duty⟩
theorem rule_dd30426d3c99_4 (e : Evidence) :
    review check_dd30426d3c99_4 e = outcome check_dd30426d3c99_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd30426d3c99_4.context = .yes ∧ e.party check_dd30426d3c99_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd30426d3c99_4.action = .yes ∧ qualification check_dd30426d3c99_4 e = .yes :=
  review_iff check_dd30426d3c99_4 e
example : tests check_dd30426d3c99_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第二十四条（节选）　有关单位和个人应当为应急通信保障和通信基础设施抢修、救险提供便利，
首项明确行为的履行义务
-/
def check_b27b22a96bca_24 : Rule :=
  ⟨"本条适用范围与共同条件", "有关单位和个人", "", "为应急通信保障和通信基础设施抢修、救险提供便利", .duty⟩
theorem rule_b27b22a96bca_24 (e : Evidence) :
    review check_b27b22a96bca_24 e = outcome check_b27b22a96bca_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b27b22a96bca_24.context = .yes ∧ e.party check_b27b22a96bca_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b27b22a96bca_24.action = .yes ∧ qualification check_b27b22a96bca_24 e = .yes :=
  review_iff check_b27b22a96bca_24 e
example : tests check_b27b22a96bca_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
