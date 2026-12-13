import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第十六条（节选）　从事农业机械维修经营，应当有必要的维修场地，有必要的维修设施、设备和检测仪器，有相应的维修技术人员，有安全防护和环境保护措施。
同一事项的主体范围与履行义务
-/
def check_34baffc9cf3a_16 : Rule :=
  ⟨"从事农业机械维修经营", "依原条核实的行为主体或事项", "", "有必要的维修场地，有必要的维修设施、设备和检测仪器，有相应的维修技术人员，有安全防护和环境保护措施", .duty⟩
theorem rule_34baffc9cf3a_16 (e : Evidence) :
    review check_34baffc9cf3a_16 e = outcome check_34baffc9cf3a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_34baffc9cf3a_16.context = .yes ∧ e.party check_34baffc9cf3a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34baffc9cf3a_16.action = .yes ∧ qualification check_34baffc9cf3a_16 e = .yes :=
  review_iff check_34baffc9cf3a_16 e
example : tests check_34baffc9cf3a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十四条（节选）　（二）根据性别、年龄实行分类分区救助，对于无民事行为能力和限制民事行为能力的受害人应当安排适合其年龄、智力、心理的照顾；
同一事项的主体范围与履行义务
-/
def check_861fa29a8974_34 : Rule :=
  ⟨"（二）根据性别、年龄实行分类分区救助，对于无民事行为能力和限制民事行为能力的受害人", "依原条核实的行为主体或事项", "", "安排适合其年龄、智力、心理的照顾", .duty⟩
theorem rule_861fa29a8974_34 (e : Evidence) :
    review check_861fa29a8974_34 e = outcome check_861fa29a8974_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_861fa29a8974_34.context = .yes ∧ e.party check_861fa29a8974_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861fa29a8974_34.action = .yes ∧ qualification check_861fa29a8974_34 e = .yes :=
  review_iff check_861fa29a8974_34 e
example : tests check_861fa29a8974_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第二十五条（节选）　县级以上人民政府在组织城市规划和建设时应当综合考虑城市气候影响，科学优化空间布局，合理设置、调整通风廊道，采取防护措施，避免或者减轻大气污染物的滞留以及城市热岛效应、狭管效应、光污染等不利气候条件影响，提高城市人居环境气候舒适度，建设气候适应型城市。
同一事项的主体范围与履行义务
-/
def check_b51748c5ba90_25 : Rule :=
  ⟨"县级以上人民政府在组织城市规划和建设时", "依原条核实的行为主体或事项", "", "综合考虑城市气候影响，科学优化空间布局，合理设置、调整通风廊道，采取防护措施，避免或者减轻大气污染物的滞留以及城市热岛效应、狭管效应、光污染等不利气候条件影响，提高城市人居环境气候舒适度，建设气候适应型城市", .duty⟩
theorem rule_b51748c5ba90_25 (e : Evidence) :
    review check_b51748c5ba90_25 e = outcome check_b51748c5ba90_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b51748c5ba90_25.context = .yes ∧ e.party check_b51748c5ba90_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b51748c5ba90_25.action = .yes ∧ qualification check_b51748c5ba90_25 e = .yes :=
  review_iff check_b51748c5ba90_25 e
example : tests check_b51748c5ba90_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第十八条（节选）　(三)对建筑消防设施每年至少进行一次全面检测，确保完好有效，检测记录应当完整准确，存档备查；
同一事项的主体范围与履行义务
-/
def check_94c68ecf1065_18 : Rule :=
  ⟨"(三)对建筑消防设施每年至少进行一次全面检测，确保完好有效", "检测记录", "", "完整准确，存档备查", .duty⟩
theorem rule_94c68ecf1065_18 (e : Evidence) :
    review check_94c68ecf1065_18 e = outcome check_94c68ecf1065_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_18.context = .yes ∧ e.party check_94c68ecf1065_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_18.action = .yes ∧ qualification check_94c68ecf1065_18 e = .yes :=
  review_iff check_94c68ecf1065_18 e
example : tests check_94c68ecf1065_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第三十九条（节选）　在电网保护区范围内进行施工，有可能危及电网安全的，应当按照国家有关电力设施保护的相关规定提出安全防护方案，征得电网企业同意，并按照规定办理相关手续。
同一事项的主体范围与履行义务
-/
def check_24a561237054_39 : Rule :=
  ⟨"在电网保护区范围内进行施工，有可能危及电网安全的", "依原条核实的行为主体或事项", "", "按照国家有关电力设施保护的相关规定提出安全防护方案，征得电网企业同意，并按照规定办理相关手续", .duty⟩
theorem rule_24a561237054_39 (e : Evidence) :
    review check_24a561237054_39 e = outcome check_24a561237054_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_24a561237054_39.context = .yes ∧ e.party check_24a561237054_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24a561237054_39.action = .yes ∧ qualification check_24a561237054_39 e = .yes :=
  review_iff check_24a561237054_39 e
example : tests check_24a561237054_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第十六条（节选）　禁止在保护区内猎捕、猎杀和收购、贩运野生动物。
同一事项的主体范围与禁止行为
-/
def check_1e1f4e18ed9e_16 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "在保护区内猎捕、猎杀和收购、贩运野生动物", .ban⟩
theorem rule_1e1f4e18ed9e_16 (e : Evidence) :
    review check_1e1f4e18ed9e_16 e = outcome check_1e1f4e18ed9e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e1f4e18ed9e_16.context = .yes ∧ e.party check_1e1f4e18ed9e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e1f4e18ed9e_16.action = .yes ∧ qualification check_1e1f4e18ed9e_16 e = .yes :=
  review_iff check_1e1f4e18ed9e_16 e
example : tests check_1e1f4e18ed9e_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
