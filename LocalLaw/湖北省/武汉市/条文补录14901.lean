import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第三十五条（节选）　市、区人力资源主管部门应当会同市场监督管理、公安等部门，建立健全人力资源市场监管信息共享、问题沟通、案件联合处置等工作机制，加强对人力资源市场的综合监管。
明示主体的整句履行义务
-/
def check_c217686a9158_35 : Rule :=
  ⟨"市、区人力资源主管部门", "市、区人力资源主管部门", "", "会同市场监督管理、公安等部门，建立健全人力资源市场监管信息共享、问题沟通、案件联合处置等工作机制，加强对人力资源市场的综合监管", .duty⟩
theorem rule_c217686a9158_35 (e : Evidence) :
    review check_c217686a9158_35 e = outcome check_c217686a9158_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c217686a9158_35.context = .yes ∧ e.party check_c217686a9158_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c217686a9158_35.action = .yes ∧ qualification check_c217686a9158_35 e = .yes :=
  review_iff check_c217686a9158_35 e
example : tests check_c217686a9158_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第二十二条（节选）　市、区体育主管部门应当通过政府购买服务等方式组织游泳场馆在暑假期间向中小学生免费开放，教育、卫生计生、公安等部门按照各自职责予以配合。
明示主体的整句履行义务
-/
def check_bb68b8c52b37_22 : Rule :=
  ⟨"市、区体育主管部门", "市、区体育主管部门", "", "通过政府购买服务等方式组织游泳场馆在暑假期间向中小学生免费开放，教育、卫生计生、公安等部门按照各自职责予以配合", .duty⟩
theorem rule_bb68b8c52b37_22 (e : Evidence) :
    review check_bb68b8c52b37_22 e = outcome check_bb68b8c52b37_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb68b8c52b37_22.context = .yes ∧ e.party check_bb68b8c52b37_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb68b8c52b37_22.action = .yes ∧ qualification check_bb68b8c52b37_22 e = .yes :=
  review_iff check_bb68b8c52b37_22 e
example : tests check_bb68b8c52b37_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第四十三条（节选）　市、区人民政府及其民政、发展改革、卫生健康、医疗保障、体育、教育等部门应当在政策体系、设施布局、人才培养、合作机制等方面，推动医养相结合，保障老年人的基本健康养老服务需求。
明示主体的整句履行义务
-/
def check_44df46b30abd_43 : Rule :=
  ⟨"市、区人民政府及其民政、发展改革、卫生健康、医疗保障、体育、教育等部门", "市、区人民政府及其民政、发展改革、卫生健康、医疗保障、体育、教育等部门", "", "在政策体系、设施布局、人才培养、合作机制等方面，推动医养相结合，保障老年人的基本健康养老服务需求", .duty⟩
theorem rule_44df46b30abd_43 (e : Evidence) :
    review check_44df46b30abd_43 e = outcome check_44df46b30abd_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_44df46b30abd_43.context = .yes ∧ e.party check_44df46b30abd_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44df46b30abd_43.action = .yes ∧ qualification check_44df46b30abd_43 e = .yes :=
  review_iff check_44df46b30abd_43 e
example : tests check_44df46b30abd_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第五十一条（节选）　道路交通事故当事人应当配合公安交管部门的调查。
明示主体的整句履行义务
-/
def check_d0d85bf6baa2_51 : Rule :=
  ⟨"道路交通事故当事人", "道路交通事故当事人", "", "配合公安交管部门的调查", .duty⟩
theorem rule_d0d85bf6baa2_51 (e : Evidence) :
    review check_d0d85bf6baa2_51 e = outcome check_d0d85bf6baa2_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d85bf6baa2_51.context = .yes ∧ e.party check_d0d85bf6baa2_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d85bf6baa2_51.action = .yes ∧ qualification check_d0d85bf6baa2_51 e = .yes :=
  review_iff check_d0d85bf6baa2_51 e
example : tests check_d0d85bf6baa2_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第三十一条（节选）　公安、交通运输部门应当根据文明行为促进工作需要，就鼓励和倡导文明出行、制止交通违法行为、减少交通事故，制定具体办法。
明示主体的整句履行义务
-/
def check_5d0326d43d71_31 : Rule :=
  ⟨"公安、交通运输部门", "公安、交通运输部门", "", "根据文明行为促进工作需要，就鼓励和倡导文明出行、制止交通违法行为、减少交通事故，制定具体办法", .duty⟩
theorem rule_5d0326d43d71_31 (e : Evidence) :
    review check_5d0326d43d71_31 e = outcome check_5d0326d43d71_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d0326d43d71_31.context = .yes ∧ e.party check_5d0326d43d71_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d0326d43d71_31.action = .yes ∧ qualification check_5d0326d43d71_31 e = .yes :=
  review_iff check_5d0326d43d71_31 e
example : tests check_5d0326d43d71_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第二十九条（节选）　气象灾害发生地的街道办事处、乡镇人民政府、居民（村民）委员会和其他组织应当按照所在地人民政府的决定、命令，进行宣传动员，组织群众开展应急避险、自救和互救，协助维护社会秩序。
明示主体的整句履行义务
-/
def check_319b0441d5e1_29 : Rule :=
  ⟨"气象灾害发生地的街道办事处、乡镇人民政府、居民（村民）委员会和其他组织", "气象灾害发生地的街道办事处、乡镇人民政府、居民（村民）委员会和其他组织", "", "按照所在地人民政府的决定、命令，进行宣传动员，组织群众开展应急避险、自救和互救，协助维护社会秩序", .duty⟩
theorem rule_319b0441d5e1_29 (e : Evidence) :
    review check_319b0441d5e1_29 e = outcome check_319b0441d5e1_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_319b0441d5e1_29.context = .yes ∧ e.party check_319b0441d5e1_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_319b0441d5e1_29.action = .yes ∧ qualification check_319b0441d5e1_29 e = .yes :=
  review_iff check_319b0441d5e1_29 e
example : tests check_319b0441d5e1_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第十六条（节选）　国家机关、社会团体、企事业单位、医疗机构、高等学校应当明确负责献血动员组织工作的部门或者人员，每年至少开展一次献血动员组织活动。
明示主体的整句履行义务
-/
def check_6e3473c9354e_16 : Rule :=
  ⟨"国家机关、社会团体、企事业单位、医疗机构、高等学校", "国家机关、社会团体、企事业单位、医疗机构、高等学校", "", "明确负责献血动员组织工作的部门或者人员，每年至少开展一次献血动员组织活动", .duty⟩
theorem rule_6e3473c9354e_16 (e : Evidence) :
    review check_6e3473c9354e_16 e = outcome check_6e3473c9354e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e3473c9354e_16.context = .yes ∧ e.party check_6e3473c9354e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e3473c9354e_16.action = .yes ∧ qualification check_6e3473c9354e_16 e = .yes :=
  review_iff check_6e3473c9354e_16 e
example : tests check_6e3473c9354e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第七条（节选）　市、区人民政府应当按照精神卫生专业机构为主体，综合性医疗机构为辅助，社区（乡镇）医疗卫生机构为依托的原则，整合本地区精神卫生资源，明确各级各类精神卫生机构职责，建立健全精神卫生服务体系。
明示主体的整句履行义务
-/
def check_61745e5b11f8_7 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "按照精神卫生专业机构为主体，综合性医疗机构为辅助，社区（乡镇）医疗卫生机构为依托的原则，整合本地区精神卫生资源，明确各级各类精神卫生机构职责，建立健全精神卫生服务体系", .duty⟩
theorem rule_61745e5b11f8_7 (e : Evidence) :
    review check_61745e5b11f8_7 e = outcome check_61745e5b11f8_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_61745e5b11f8_7.context = .yes ∧ e.party check_61745e5b11f8_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61745e5b11f8_7.action = .yes ∧ qualification check_61745e5b11f8_7 e = .yes :=
  review_iff check_61745e5b11f8_7 e
example : tests check_61745e5b11f8_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第二十五条（节选）　市、区人民政府应当把院前医疗急救专项经费纳入年度财政预算，专项用于院前医疗急救工作。
明示主体的整句履行义务
-/
def check_be3d90d59304_25 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "把院前医疗急救专项经费纳入年度财政预算，专项用于院前医疗急救工作", .duty⟩
theorem rule_be3d90d59304_25 (e : Evidence) :
    review check_be3d90d59304_25 e = outcome check_be3d90d59304_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_be3d90d59304_25.context = .yes ∧ e.party check_be3d90d59304_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be3d90d59304_25.action = .yes ∧ qualification check_be3d90d59304_25 e = .yes :=
  review_iff check_be3d90d59304_25 e
example : tests check_be3d90d59304_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第二十八条（节选）　供电企业应当保障急救中心和急救站安全、稳定用电。
明示主体的整句履行义务
-/
def check_be3d90d59304_28 : Rule :=
  ⟨"供电企业", "供电企业", "", "保障急救中心和急救站安全、稳定用电", .duty⟩
theorem rule_be3d90d59304_28 (e : Evidence) :
    review check_be3d90d59304_28 e = outcome check_be3d90d59304_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_be3d90d59304_28.context = .yes ∧ e.party check_be3d90d59304_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be3d90d59304_28.action = .yes ∧ qualification check_be3d90d59304_28 e = .yes :=
  review_iff check_be3d90d59304_28 e
example : tests check_be3d90d59304_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
