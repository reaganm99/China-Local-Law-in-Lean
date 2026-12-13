import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第六条（节选）　州、县（市）人民政府农业农村、林业等主管部门应当加强地方茶树种质资源的保护和利用。
明示主体的整句履行义务
-/
def check_da81aaf6bfe0_6 : Rule :=
  ⟨"州、县（市）人民政府农业农村、林业等主管部门", "州、县（市）人民政府农业农村、林业等主管部门", "", "加强地方茶树种质资源的保护和利用", .duty⟩
theorem rule_da81aaf6bfe0_6 (e : Evidence) :
    review check_da81aaf6bfe0_6 e = outcome check_da81aaf6bfe0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_da81aaf6bfe0_6.context = .yes ∧ e.party check_da81aaf6bfe0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da81aaf6bfe0_6.action = .yes ∧ qualification check_da81aaf6bfe0_6 e = .yes :=
  review_iff check_da81aaf6bfe0_6 e
example : tests check_da81aaf6bfe0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第十七条（节选）　各级人民政府应当加强农（集）贸市场、医疗卫生机构、客运站、停车场、公园、广场、景区景点等地公共厕所的建设与管理。
明示主体的整句履行义务
-/
def check_5dcd7165284e_17 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强农（集）贸市场、医疗卫生机构、客运站、停车场、公园、广场、景区景点等地公共厕所的建设与管理", .duty⟩
theorem rule_5dcd7165284e_17 (e : Evidence) :
    review check_5dcd7165284e_17 e = outcome check_5dcd7165284e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dcd7165284e_17.context = .yes ∧ e.party check_5dcd7165284e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dcd7165284e_17.action = .yes ∧ qualification check_5dcd7165284e_17 e = .yes :=
  review_iff check_5dcd7165284e_17 e
example : tests check_5dcd7165284e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第十七条（节选）　州、县（市）人民政府应当制定招商引资、人才培养、公共服务等措施，培育市场主体，引导硒资源利用企业向高新技术园区聚集，促进硒产品开发和硒产业发展。
明示主体的整句履行义务
-/
def check_8aceb647e993_17 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "制定招商引资、人才培养、公共服务等措施，培育市场主体，引导硒资源利用企业向高新技术园区聚集，促进硒产品开发和硒产业发展", .duty⟩
theorem rule_8aceb647e993_17 (e : Evidence) :
    review check_8aceb647e993_17 e = outcome check_8aceb647e993_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aceb647e993_17.context = .yes ∧ e.party check_8aceb647e993_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aceb647e993_17.action = .yes ∧ qualification check_8aceb647e993_17 e = .yes :=
  review_iff check_8aceb647e993_17 e
example : tests check_8aceb647e993_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第二十五条（节选）　农业农村、市场监管、卫生健康、商务、知识产权等主管部门应当加强硒资源保护与利用的执法协作，依法公布检查结果，接受社会监督。
明示主体的整句履行义务
-/
def check_8aceb647e993_25 : Rule :=
  ⟨"农业农村、市场监管、卫生健康、商务、知识产权等主管部门", "农业农村、市场监管、卫生健康、商务、知识产权等主管部门", "", "加强硒资源保护与利用的执法协作，依法公布检查结果，接受社会监督", .duty⟩
theorem rule_8aceb647e993_25 (e : Evidence) :
    review check_8aceb647e993_25 e = outcome check_8aceb647e993_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aceb647e993_25.context = .yes ∧ e.party check_8aceb647e993_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aceb647e993_25.action = .yes ∧ qualification check_8aceb647e993_25 e = .yes :=
  review_iff check_8aceb647e993_25 e
example : tests check_8aceb647e993_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二十八条（节选）　畜禽散养密集区所在地县、乡（镇）人民政府应当组织对畜禽粪污进行分户收集、集中处理利用。
明示主体的整句履行义务
-/
def check_7d43e321c21c_28 : Rule :=
  ⟨"畜禽散养密集区所在地县、乡（镇）人民政府", "畜禽散养密集区所在地县、乡（镇）人民政府", "", "组织对畜禽粪污进行分户收集、集中处理利用", .duty⟩
theorem rule_7d43e321c21c_28 (e : Evidence) :
    review check_7d43e321c21c_28 e = outcome check_7d43e321c21c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d43e321c21c_28.context = .yes ∧ e.party check_7d43e321c21c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d43e321c21c_28.action = .yes ∧ qualification check_7d43e321c21c_28 e = .yes :=
  review_iff check_7d43e321c21c_28 e
example : tests check_7d43e321c21c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第十一条（节选）　州、县（市）人民政府应当在饮用水水源保护区和保护范围边界设立符合国家标准的地理界标和明显的警示标志。
明示主体的整句履行义务
-/
def check_ed6b243ef825_11 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "在饮用水水源保护区和保护范围边界设立符合国家标准的地理界标和明显的警示标志", .duty⟩
theorem rule_ed6b243ef825_11 (e : Evidence) :
    review check_ed6b243ef825_11 e = outcome check_ed6b243ef825_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed6b243ef825_11.context = .yes ∧ e.party check_ed6b243ef825_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed6b243ef825_11.action = .yes ∧ qualification check_ed6b243ef825_11 e = .yes :=
  review_iff check_ed6b243ef825_11 e
example : tests check_ed6b243ef825_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二十二条（节选）　州、县（市）人民政府应当组织编制本行政区域饮用水水源地突发环境事件应急预案。
明示主体的整句履行义务
-/
def check_ed6b243ef825_22 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "组织编制本行政区域饮用水水源地突发环境事件应急预案", .duty⟩
theorem rule_ed6b243ef825_22 (e : Evidence) :
    review check_ed6b243ef825_22 e = outcome check_ed6b243ef825_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed6b243ef825_22.context = .yes ∧ e.party check_ed6b243ef825_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed6b243ef825_22.action = .yes ∧ qualification check_ed6b243ef825_22 e = .yes :=
  review_iff check_ed6b243ef825_22 e
example : tests check_ed6b243ef825_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
