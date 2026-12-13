import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第十五条（节选）　广陵区人民政府、邗江区人民政府、蜀冈-瘦西湖风景名胜区管理委员会应当将扬州古城保护职责落实到所属部门、乡镇人民政府（街道办事处）。
适用语境与履行义务
-/
def check_234192e19514_15 : Rule :=
  ⟨"广陵区人民政府、邗江区人民政府、蜀冈-瘦西湖风景名胜区管理委员会", "广陵区人民政府、邗江区人民政府、蜀冈-瘦西湖风景名胜区管理委员会", "", "将扬州古城保护职责落实到所属部门、乡镇人民政府（街道办事处）", .duty⟩
theorem rule_234192e19514_15 (e : Evidence) :
    review check_234192e19514_15 e = outcome check_234192e19514_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_234192e19514_15.context = .yes ∧ e.party check_234192e19514_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_234192e19514_15.action = .yes ∧ qualification check_234192e19514_15 e = .yes :=
  review_iff check_234192e19514_15 e
example : tests check_234192e19514_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第三条（节选）　开展产业科创活动，应当坚持中国共产党的全面领导，完整、准确、全面贯彻新发展理念，聚焦地方产业高质量发展，完善以政府为引导、企业为主体、高等学校和科研机构为支撑、产学研高效协同深度融合的产业科创体系，构建贯通基础研究、技术创新、成果转化、应用推广全过程的产业科创链条，对政策、资金、项目、平台、人才等关键创新资源系统布局，加快建设以实体经济为支撑的现代化产业体系，打造具有影响力和竞争力的产业科创高地。
适用语境与履行义务
-/
def check_a3dfeb309317_3 : Rule :=
  ⟨"开展产业科创活动", "开展产业科创活动", "", "坚持中国共产党的全面领导，完整、准确、全面贯彻新发展理念，聚焦地方产业高质量发展，完善以政府为引导、企业为主体、高等学校和科研机构为支撑、产学研高效协同深度融合的产业科创体系，构建贯通基础研究、技术创新、成果转化、应用推广全过程的产业科创链条，对政策、资金、项目、平台、人才等关键创新资源系统布局，加快建设以实体经济为支撑的现代化产业体系，打造具有影响力和竞争力的产业科创高地", .duty⟩
theorem rule_a3dfeb309317_3 (e : Evidence) :
    review check_a3dfeb309317_3 e = outcome check_a3dfeb309317_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3dfeb309317_3.context = .yes ∧ e.party check_a3dfeb309317_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3dfeb309317_3.action = .yes ∧ qualification check_a3dfeb309317_3 e = .yes :=
  review_iff check_a3dfeb309317_3 e
example : tests check_a3dfeb309317_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第十一条（节选）　建设项目停车位配建标准每三年评估一次，确需变更的，应当依法调整。
限定方式与履行义务
-/
def check_0512061ac914_11 : Rule :=
  ⟨"建设项目停车位配建标准每三年评估一次，确需变更的", "建设项目停车位配建标准每三年评估一次，确需变更的", "依法", "调整", .duty⟩
theorem rule_0512061ac914_11 (e : Evidence) :
    review check_0512061ac914_11 e = outcome check_0512061ac914_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0512061ac914_11.context = .yes ∧ e.party check_0512061ac914_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0512061ac914_11.action = .yes ∧ qualification check_0512061ac914_11 e = .yes :=
  review_iff check_0512061ac914_11 e
example : tests check_0512061ac914_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第三条（节选）　促进旅游发展应当放大首批中国历史文化名城、中国优秀旅游城市效应，彰显“世界运河之都”“世界美食之都”“东亚文化之都”内涵，坚持全域化、融合化、智慧化、标准化发展方向，遵循社会效益、经济效益、生态效益相统一原则。
适用语境与履行义务
-/
def check_b96a6069c042_3 : Rule :=
  ⟨"促进旅游发展", "促进旅游发展", "", "放大首批中国历史文化名城、中国优秀旅游城市效应，彰显“世界运河之都”“世界美食之都”“东亚文化之都”内涵，坚持全域化、融合化、智慧化、标准化发展方向，遵循社会效益、经济效益、生态效益相统一原则", .duty⟩
theorem rule_b96a6069c042_3 (e : Evidence) :
    review check_b96a6069c042_3 e = outcome check_b96a6069c042_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b96a6069c042_3.context = .yes ∧ e.party check_b96a6069c042_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b96a6069c042_3.action = .yes ∧ qualification check_b96a6069c042_3 e = .yes :=
  review_iff check_b96a6069c042_3 e
example : tests check_b96a6069c042_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三十条（节选）　风景名胜区管委会应当科学管理风景名胜资源，加强智慧景区建设，建立健全风景名胜区信息服务平台，利用互联网、大数据、云计算、人工智能等新技术，提高旅游服务标准化、智能化、信息化水平。
适用语境与履行义务
-/
def check_d20a6d265fb1_30 : Rule :=
  ⟨"风景名胜区管委会", "风景名胜区管委会", "", "科学管理风景名胜资源，加强智慧景区建设，建立健全风景名胜区信息服务平台，利用互联网、大数据、云计算、人工智能等新技术，提高旅游服务标准化、智能化、信息化水平", .duty⟩
theorem rule_d20a6d265fb1_30 (e : Evidence) :
    review check_d20a6d265fb1_30 e = outcome check_d20a6d265fb1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d20a6d265fb1_30.context = .yes ∧ e.party check_d20a6d265fb1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d20a6d265fb1_30.action = .yes ∧ qualification check_d20a6d265fb1_30 e = .yes :=
  review_iff check_d20a6d265fb1_30 e
example : tests check_d20a6d265fb1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三十四条（节选）　活动的承办者应当采取有效措施，保证活动安全、有序进行。
适用语境与履行义务
-/
def check_d20a6d265fb1_34 : Rule :=
  ⟨"活动的承办者", "活动的承办者", "", "采取有效措施，保证活动安全、有序进行", .duty⟩
theorem rule_d20a6d265fb1_34 (e : Evidence) :
    review check_d20a6d265fb1_34 e = outcome check_d20a6d265fb1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d20a6d265fb1_34.context = .yes ∧ e.party check_d20a6d265fb1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d20a6d265fb1_34.action = .yes ∧ qualification check_d20a6d265fb1_34 e = .yes :=
  review_iff check_d20a6d265fb1_34 e
example : tests check_d20a6d265fb1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
