import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第二十四条（节选）　市人民政府及其商务、应急管理、公安、市场监督管理等部门应当加强与会展活动各方主体的沟通联系，协调解决举办会展活动遇到的问题，指导维护会展活动秩序，为举办会展活动提供安全、交通、卫生、应急处置等综合服务保障和专项服务保障。
明示主体的整句履行义务
-/
def check_a0e81457488b_24 : Rule :=
  ⟨"市人民政府及其商务、应急管理、公安、市场监督管理等部门", "市人民政府及其商务、应急管理、公安、市场监督管理等部门", "", "加强与会展活动各方主体的沟通联系，协调解决举办会展活动遇到的问题，指导维护会展活动秩序，为举办会展活动提供安全、交通、卫生、应急处置等综合服务保障和专项服务保障", .duty⟩
theorem rule_a0e81457488b_24 (e : Evidence) :
    review check_a0e81457488b_24 e = outcome check_a0e81457488b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0e81457488b_24.context = .yes ∧ e.party check_a0e81457488b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0e81457488b_24.action = .yes ∧ qualification check_a0e81457488b_24 e = .yes :=
  review_iff check_a0e81457488b_24 e
example : tests check_a0e81457488b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第六条（节选）　市、区人民政府应当组织制定城市供水、排水突发事件应急预案。
明示主体的整句履行义务
-/
def check_e7d249ff2f7c_6 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "组织制定城市供水、排水突发事件应急预案", .duty⟩
theorem rule_e7d249ff2f7c_6 (e : Evidence) :
    review check_e7d249ff2f7c_6 e = outcome check_e7d249ff2f7c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_6.context = .yes ∧ e.party check_e7d249ff2f7c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_6.action = .yes ∧ qualification check_e7d249ff2f7c_6 e = .yes :=
  review_iff check_e7d249ff2f7c_6 e
example : tests check_e7d249ff2f7c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十三条（节选）　市人民政府应当将公共消防供水设施的建设、维护资金和公共消防用水费列入市本级财政年度预算。
明示主体的整句履行义务
-/
def check_e7d249ff2f7c_33 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "将公共消防供水设施的建设、维护资金和公共消防用水费列入市本级财政年度预算", .duty⟩
theorem rule_e7d249ff2f7c_33 (e : Evidence) :
    review check_e7d249ff2f7c_33 e = outcome check_e7d249ff2f7c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_33.context = .yes ∧ e.party check_e7d249ff2f7c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_33.action = .yes ∧ qualification check_e7d249ff2f7c_33 e = .yes :=
  review_iff check_e7d249ff2f7c_33 e
example : tests check_e7d249ff2f7c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第四十五条（节选）　街道办事处、镇人民政府应当督促、指导居民自建房屋安全责任人对自建房屋定期进行检查、维护，及时治理存在的安全隐患。
明示主体的整句履行义务
-/
def check_60382a2061a4_45 : Rule :=
  ⟨"街道办事处、镇人民政府", "街道办事处、镇人民政府", "", "督促、指导居民自建房屋安全责任人对自建房屋定期进行检查、维护，及时治理存在的安全隐患", .duty⟩
theorem rule_60382a2061a4_45 (e : Evidence) :
    review check_60382a2061a4_45 e = outcome check_60382a2061a4_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_60382a2061a4_45.context = .yes ∧ e.party check_60382a2061a4_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60382a2061a4_45.action = .yes ∧ qualification check_60382a2061a4_45 e = .yes :=
  review_iff check_60382a2061a4_45 e
example : tests check_60382a2061a4_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十二条（节选）　市科学技术行政主管部门应当与市公安、工商、质监、文化、价格、市容等行政主管部门建立协调联动机制，对违反本条例的行为及时依法处理。
明示主体的整句履行义务
-/
def check_beea3571e9a6_42 : Rule :=
  ⟨"市科学技术行政主管部门", "市科学技术行政主管部门", "", "与市公安、工商、质监、文化、价格、市容等行政主管部门建立协调联动机制，对违反本条例的行为及时依法处理", .duty⟩
theorem rule_beea3571e9a6_42 (e : Evidence) :
    review check_beea3571e9a6_42 e = outcome check_beea3571e9a6_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_beea3571e9a6_42.context = .yes ∧ e.party check_beea3571e9a6_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beea3571e9a6_42.action = .yes ∧ qualification check_beea3571e9a6_42 e = .yes :=
  review_iff check_beea3571e9a6_42 e
example : tests check_beea3571e9a6_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
