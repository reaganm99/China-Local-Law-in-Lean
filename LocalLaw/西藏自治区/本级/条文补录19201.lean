import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第三条（节选）　自治区行政区域内的劳动者不分民族、性别、种族、宗教信仰等，依法享有平等就业和自主择业的权利。
明文权利的行使记录
-/
def check_c2c340bb3ca0_3 : Rule :=
  ⟨"自治区行政区域内的劳动者不分民族、性别、种族、宗教信仰等，", "本分句依上下文确定的适用主体", "", "平等就业和自主择业", .right⟩
theorem rule_c2c340bb3ca0_3 (e : Evidence) :
    review check_c2c340bb3ca0_3 e = outcome check_c2c340bb3ca0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c340bb3ca0_3.context = .yes ∧ e.party check_c2c340bb3ca0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c340bb3ca0_3.action = .yes ∧ qualification check_c2c340bb3ca0_3 e = .yes :=
  review_iff check_c2c340bb3ca0_3 e
example : tests check_c2c340bb3ca0_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位及其他组织和个人，都有保护档案的义务。
明文义务的履行记录
-/
def check_2baa97a9bbce_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位及其他组织和个人，", "本分句依上下文确定的适用主体", "", "保护档案", .duty⟩
theorem rule_2baa97a9bbce_8 (e : Evidence) :
    review check_2baa97a9bbce_8 e = outcome check_2baa97a9bbce_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2baa97a9bbce_8.context = .yes ∧ e.party check_2baa97a9bbce_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2baa97a9bbce_8.action = .yes ∧ qualification check_2baa97a9bbce_8 e = .yes :=
  review_iff check_2baa97a9bbce_8 e
example : tests check_2baa97a9bbce_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第四条（节选）　一切机关、组织和个人都有依法保护文物的义务。
明文义务的履行记录
-/
def check_51bd77633b37_4 : Rule :=
  ⟨"本条适用范围与共同条件", "一切机关、组织和个人", "", "依法保护文物", .duty⟩
theorem rule_51bd77633b37_4 (e : Evidence) :
    review check_51bd77633b37_4 e = outcome check_51bd77633b37_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_51bd77633b37_4.context = .yes ∧ e.party check_51bd77633b37_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51bd77633b37_4.action = .yes ∧ qualification check_51bd77633b37_4 e = .yes :=
  review_iff check_51bd77633b37_4 e
example : tests check_51bd77633b37_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第四十七条（节选）　任何组织和个人对民族团结进步模范区创建工作有依法向国家机关提出批评建议的权利，
明文权利的行使记录
-/
def check_a8e2555458c8_47 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人对民族团结进步模范区创建工作", "", "依法向国家机关提出批评建议", .right⟩
theorem rule_a8e2555458c8_47 (e : Evidence) :
    review check_a8e2555458c8_47 e = outcome check_a8e2555458c8_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8e2555458c8_47.context = .yes ∧ e.party check_a8e2555458c8_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8e2555458c8_47.action = .yes ∧ qualification check_a8e2555458c8_47 e = .yes :=
  review_iff check_a8e2555458c8_47 e
example : tests check_a8e2555458c8_47 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第十九条（节选）　新闻出版、广播电视和信息产业等部门负有宣传道路交通安全知识的义务，
明文义务的履行记录
-/
def check_cd73cbb174f5_19 : Rule :=
  ⟨"本条适用范围与共同条件", "新闻出版、广播电视和信息产业等部门", "", "宣传道路交通安全知识", .duty⟩
theorem rule_cd73cbb174f5_19 (e : Evidence) :
    review check_cd73cbb174f5_19 e = outcome check_cd73cbb174f5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_19.context = .yes ∧ e.party check_cd73cbb174f5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_19.action = .yes ∧ qualification check_cd73cbb174f5_19 e = .yes :=
  review_iff check_cd73cbb174f5_19 e
example : tests check_cd73cbb174f5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
