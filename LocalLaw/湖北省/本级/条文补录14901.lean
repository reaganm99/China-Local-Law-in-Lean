import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第二十三条（节选）　县级以上人民政府农业农村、市场监督管理等部门应当制定并组织实施茶叶质量安全监测计划，对生产中或者市场上销售的茶叶进行监督抽查，依法及时发布茶叶质量安全监测信息。
明示主体的整句履行义务
-/
def check_77bfe32ea24e_23 : Rule :=
  ⟨"县级以上人民政府农业农村、市场监督管理等部门", "县级以上人民政府农业农村、市场监督管理等部门", "", "制定并组织实施茶叶质量安全监测计划，对生产中或者市场上销售的茶叶进行监督抽查，依法及时发布茶叶质量安全监测信息", .duty⟩
theorem rule_77bfe32ea24e_23 (e : Evidence) :
    review check_77bfe32ea24e_23 e = outcome check_77bfe32ea24e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_77bfe32ea24e_23.context = .yes ∧ e.party check_77bfe32ea24e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77bfe32ea24e_23.action = .yes ∧ qualification check_77bfe32ea24e_23 e = .yes :=
  review_iff check_77bfe32ea24e_23 e
example : tests check_77bfe32ea24e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第三十五条（节选）　定点医疗机构应当免收供养对象门诊挂号费、床位费，为供养对象提供优质、便捷的医疗服务。
明示主体的整句履行义务
-/
def check_d1ef06c1e5ea_35 : Rule :=
  ⟨"定点医疗机构", "定点医疗机构", "", "免收供养对象门诊挂号费、床位费，为供养对象提供优质、便捷的医疗服务", .duty⟩
theorem rule_d1ef06c1e5ea_35 (e : Evidence) :
    review check_d1ef06c1e5ea_35 e = outcome check_d1ef06c1e5ea_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1ef06c1e5ea_35.context = .yes ∧ e.party check_d1ef06c1e5ea_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1ef06c1e5ea_35.action = .yes ∧ qualification check_d1ef06c1e5ea_35 e = .yes :=
  review_iff check_d1ef06c1e5ea_35 e
example : tests check_d1ef06c1e5ea_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第四十条（节选）　公安机关、人民检察院、人民法院、司法行政部门应当在司法活动中保护未成年人的合法权益，坚持教育为主、惩罚为辅的原则，做好未成年人违法犯罪预防和矫治工作，教育、感化、挽救违法犯罪未成年人。
明示主体的整句履行义务
-/
def check_e363feb4d1f9_40 : Rule :=
  ⟨"公安机关、人民检察院、人民法院、司法行政部门", "公安机关、人民检察院、人民法院、司法行政部门", "", "在司法活动中保护未成年人的合法权益，坚持教育为主、惩罚为辅的原则，做好未成年人违法犯罪预防和矫治工作，教育、感化、挽救违法犯罪未成年人", .duty⟩
theorem rule_e363feb4d1f9_40 (e : Evidence) :
    review check_e363feb4d1f9_40 e = outcome check_e363feb4d1f9_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e363feb4d1f9_40.context = .yes ∧ e.party check_e363feb4d1f9_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e363feb4d1f9_40.action = .yes ∧ qualification check_e363feb4d1f9_40 e = .yes :=
  review_iff check_e363feb4d1f9_40 e
example : tests check_e363feb4d1f9_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第七十九条（节选）　公安机关交通管理部门应当采取增设违法行为处罚窗口和罚款缴纳网点、公开承诺办事时限等多种措施，为当事人接受处罚和及时缴纳罚款提供便利。
明示主体的整句履行义务
-/
def check_c95c89e21102_79 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "采取增设违法行为处罚窗口和罚款缴纳网点、公开承诺办事时限等多种措施，为当事人接受处罚和及时缴纳罚款提供便利", .duty⟩
theorem rule_c95c89e21102_79 (e : Evidence) :
    review check_c95c89e21102_79 e = outcome check_c95c89e21102_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_79.context = .yes ∧ e.party check_c95c89e21102_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_79.action = .yes ∧ qualification check_c95c89e21102_79 e = .yes :=
  review_iff check_c95c89e21102_79 e
example : tests check_c95c89e21102_79 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第三十九条（节选）　承担妇幼保健工作的医疗卫生机构应当结合妇女保健、儿童保健等工作，开展公益性的儿童早期家庭教育指导活动。
明示主体的整句履行义务
-/
def check_ab603a8d45d2_39 : Rule :=
  ⟨"承担妇幼保健工作的医疗卫生机构", "承担妇幼保健工作的医疗卫生机构", "", "结合妇女保健、儿童保健等工作，开展公益性的儿童早期家庭教育指导活动", .duty⟩
theorem rule_ab603a8d45d2_39 (e : Evidence) :
    review check_ab603a8d45d2_39 e = outcome check_ab603a8d45d2_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab603a8d45d2_39.context = .yes ∧ e.party check_ab603a8d45d2_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab603a8d45d2_39.action = .yes ∧ qualification check_ab603a8d45d2_39 e = .yes :=
  review_iff check_ab603a8d45d2_39 e
example : tests check_ab603a8d45d2_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第十六条（节选）　应急管理、公安、交通运输、消防救援、住房和城乡建设、卫生健康、市场监管、邮政管理等部门应当落实安全管理责任，制定突发事件应急预案，及时预防化解公共安全风险隐患，妥善应对自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件，提高公共安全保障能力。
明示主体的整句履行义务
-/
def check_1f657c3caf6d_16 : Rule :=
  ⟨"应急管理、公安、交通运输、消防救援、住房和城乡建设、卫生健康、市场监管、邮政管理等部门", "应急管理、公安、交通运输、消防救援、住房和城乡建设、卫生健康、市场监管、邮政管理等部门", "", "落实安全管理责任，制定突发事件应急预案，及时预防化解公共安全风险隐患，妥善应对自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件，提高公共安全保障能力", .duty⟩
theorem rule_1f657c3caf6d_16 (e : Evidence) :
    review check_1f657c3caf6d_16 e = outcome check_1f657c3caf6d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f657c3caf6d_16.context = .yes ∧ e.party check_1f657c3caf6d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f657c3caf6d_16.action = .yes ∧ qualification check_1f657c3caf6d_16 e = .yes :=
  review_iff check_1f657c3caf6d_16 e
example : tests check_1f657c3caf6d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第十一条（节选）　市场监督管理部门应当加强对生产、销售的消防产品质量的监督检查。
明示主体的整句履行义务
-/
def check_0292a1a33743_11 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "", "加强对生产、销售的消防产品质量的监督检查", .duty⟩
theorem rule_0292a1a33743_11 (e : Evidence) :
    review check_0292a1a33743_11 e = outcome check_0292a1a33743_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0292a1a33743_11.context = .yes ∧ e.party check_0292a1a33743_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0292a1a33743_11.action = .yes ∧ qualification check_0292a1a33743_11 e = .yes :=
  review_iff check_0292a1a33743_11 e
example : tests check_0292a1a33743_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第三十五条（节选）　省人民政府及其人力资源和社会保障、消防救援机构等有关部门应当将消防特种岗位纳入社会职业范围，按照国家、省有关规定组织开展消防安全培训和职业技能鉴定，提升社会消防管理水平。
明示主体的整句履行义务
-/
def check_0292a1a33743_35 : Rule :=
  ⟨"省人民政府及其人力资源和社会保障、消防救援机构等有关部门", "省人民政府及其人力资源和社会保障、消防救援机构等有关部门", "", "将消防特种岗位纳入社会职业范围，按照国家、省有关规定组织开展消防安全培训和职业技能鉴定，提升社会消防管理水平", .duty⟩
theorem rule_0292a1a33743_35 (e : Evidence) :
    review check_0292a1a33743_35 e = outcome check_0292a1a33743_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0292a1a33743_35.context = .yes ∧ e.party check_0292a1a33743_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0292a1a33743_35.action = .yes ∧ qualification check_0292a1a33743_35 e = .yes :=
  review_iff check_0292a1a33743_35 e
example : tests check_0292a1a33743_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十一条（节选）　公安机关可以根据具体情况对有严重不良行为的未成年人依法采取矫治教育措施，并根据需要邀请学校、村（居）民委员会以及社会工作服务机构等社会组织参与矫治教育。
明示主体的整句选择办理
-/
def check_cfc90dae5a2f_41 : Rule :=
  ⟨"公安机关", "公安机关", "", "根据具体情况对有严重不良行为的未成年人依法采取矫治教育措施，并根据需要邀请学校、村（居）民委员会以及社会工作服务机构等社会组织参与矫治教育", .choice⟩
theorem rule_cfc90dae5a2f_41 (e : Evidence) :
    review check_cfc90dae5a2f_41 e = outcome check_cfc90dae5a2f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc90dae5a2f_41.context = .yes ∧ e.party check_cfc90dae5a2f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc90dae5a2f_41.action = .yes ∧ qualification check_cfc90dae5a2f_41 e = .yes :=
  review_iff check_cfc90dae5a2f_41 e
example : tests check_cfc90dae5a2f_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
