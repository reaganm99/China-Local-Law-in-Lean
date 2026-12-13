import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三十五条（节选）　县（市）区市容环境卫生行政主管部门应当依据法律、法规的规定，对违反城市市容和环境卫生的行为实施处罚。
明示主体的整句履行义务
-/
def check_0375b653bad7_35 : Rule :=
  ⟨"县（市）区市容环境卫生行政主管部门", "县（市）区市容环境卫生行政主管部门", "", "依据法律、法规的规定，对违反城市市容和环境卫生的行为实施处罚", .duty⟩
theorem rule_0375b653bad7_35 (e : Evidence) :
    review check_0375b653bad7_35 e = outcome check_0375b653bad7_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0375b653bad7_35.context = .yes ∧ e.party check_0375b653bad7_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0375b653bad7_35.action = .yes ∧ qualification check_0375b653bad7_35 e = .yes :=
  review_iff check_0375b653bad7_35 e
example : tests check_0375b653bad7_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第十九条（节选）　城市更新实施主体应当在完成现状调查、意见征询等工作后，编制城市更新项目实施方案。
明示主体的整句履行义务
-/
def check_919a965d6b6f_19 : Rule :=
  ⟨"城市更新实施主体", "城市更新实施主体", "", "在完成现状调查、意见征询等工作后，编制城市更新项目实施方案", .duty⟩
theorem rule_919a965d6b6f_19 (e : Evidence) :
    review check_919a965d6b6f_19 e = outcome check_919a965d6b6f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_919a965d6b6f_19.context = .yes ∧ e.party check_919a965d6b6f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_919a965d6b6f_19.action = .yes ∧ qualification check_919a965d6b6f_19 e = .yes :=
  review_iff check_919a965d6b6f_19 e
example : tests check_919a965d6b6f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第四十二条（节选）　市、县（市）区人民政府应当组织有关部门对餐饮场所、学校、旅游景区、医院、商场、农贸市场、酒店、养老机构、儿童福利机构、宗教活动场所等人员密集场所定期开展燃气安全隐患排查整治。
明示主体的整句履行义务
-/
def check_874ad26f884a_42 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "组织有关部门对餐饮场所、学校、旅游景区、医院、商场、农贸市场、酒店、养老机构、儿童福利机构、宗教活动场所等人员密集场所定期开展燃气安全隐患排查整治", .duty⟩
theorem rule_874ad26f884a_42 (e : Evidence) :
    review check_874ad26f884a_42 e = outcome check_874ad26f884a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_874ad26f884a_42.context = .yes ∧ e.party check_874ad26f884a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_874ad26f884a_42.action = .yes ∧ qualification check_874ad26f884a_42 e = .yes :=
  review_iff check_874ad26f884a_42 e
example : tests check_874ad26f884a_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第七条（节选）　发展改革、财政、自然资源、住房和城乡建设、生态环境、农业农村、商务、卫生健康、市场监督管理、邮政管理、教育、公安交通等相关部门应当按照各自职责，相互协调配合，做好生活垃圾分类管理的相关工作。
明示主体的整句履行义务
-/
def check_2ca310dfe2c6_7 : Rule :=
  ⟨"发展改革、财政、自然资源、住房和城乡建设、生态环境、农业农村、商务、卫生健康、市场监督管理、邮政管理、教育、公安交通等相关部门", "发展改革、财政、自然资源、住房和城乡建设、生态环境、农业农村、商务、卫生健康、市场监督管理、邮政管理、教育、公安交通等相关部门", "", "按照各自职责，相互协调配合，做好生活垃圾分类管理的相关工作", .duty⟩
theorem rule_2ca310dfe2c6_7 (e : Evidence) :
    review check_2ca310dfe2c6_7 e = outcome check_2ca310dfe2c6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ca310dfe2c6_7.context = .yes ∧ e.party check_2ca310dfe2c6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ca310dfe2c6_7.action = .yes ∧ qualification check_2ca310dfe2c6_7 e = .yes :=
  review_iff check_2ca310dfe2c6_7 e
example : tests check_2ca310dfe2c6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
