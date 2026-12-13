import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第十一条（节选）　县级以上地方人民政府兵役机关和教育、卫生健康、体育等部门应当加强协作，共同推动学生健康促进工作，引导学生了解科学健身知识，养成健康生活方式，提高身体素质和心理素质，为提升兵员质量奠定基础。
明示主体的整句履行义务
-/
def check_426e0aff018a_11 : Rule :=
  ⟨"县级以上地方人民政府兵役机关和教育、卫生健康、体育等部门", "县级以上地方人民政府兵役机关和教育、卫生健康、体育等部门", "", "加强协作，共同推动学生健康促进工作，引导学生了解科学健身知识，养成健康生活方式，提高身体素质和心理素质，为提升兵员质量奠定基础", .duty⟩
theorem rule_426e0aff018a_11 (e : Evidence) :
    review check_426e0aff018a_11 e = outcome check_426e0aff018a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_426e0aff018a_11.context = .yes ∧ e.party check_426e0aff018a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_426e0aff018a_11.action = .yes ∧ qualification check_426e0aff018a_11 e = .yes :=
  review_iff check_426e0aff018a_11 e
example : tests check_426e0aff018a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第十七条（节选）　县（市、区）人民政府兵役机关应当按照国家有关规定，组织实施初次兵役登记，对参加过初次兵役登记的适龄男性公民进行信息核验更新。
明示主体的整句履行义务
-/
def check_426e0aff018a_17 : Rule :=
  ⟨"县（市、区）人民政府兵役机关", "县（市、区）人民政府兵役机关", "", "按照国家有关规定，组织实施初次兵役登记，对参加过初次兵役登记的适龄男性公民进行信息核验更新", .duty⟩
theorem rule_426e0aff018a_17 (e : Evidence) :
    review check_426e0aff018a_17 e = outcome check_426e0aff018a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_426e0aff018a_17.context = .yes ∧ e.party check_426e0aff018a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_426e0aff018a_17.action = .yes ∧ qualification check_426e0aff018a_17 e = .yes :=
  review_iff check_426e0aff018a_17 e
example : tests check_426e0aff018a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十四条（节选）　在航道内采砂取石，必须经航务管理机构批准。
适用语境与履行义务
-/
def check_5395ba9b949f_24 : Rule :=
  ⟨"在航道内采砂取石", "在航道内采砂取石", "", "经航务管理机构批准", .duty⟩
theorem rule_5395ba9b949f_24 (e : Evidence) :
    review check_5395ba9b949f_24 e = outcome check_5395ba9b949f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5395ba9b949f_24.context = .yes ∧ e.party check_5395ba9b949f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5395ba9b949f_24.action = .yes ∧ qualification check_5395ba9b949f_24 e = .yes :=
  review_iff check_5395ba9b949f_24 e
example : tests check_5395ba9b949f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第十五条（节选）　金融监管、邮政、通信管理、气象、地震等主管部门应当结合本部门职责为消防工作提供支持和保障。
明示主体的整句履行义务
-/
def check_f0d06874fe7c_15 : Rule :=
  ⟨"金融监管、邮政、通信管理、气象、地震等主管部门", "金融监管、邮政、通信管理、气象、地震等主管部门", "", "结合本部门职责为消防工作提供支持和保障", .duty⟩
theorem rule_f0d06874fe7c_15 (e : Evidence) :
    review check_f0d06874fe7c_15 e = outcome check_f0d06874fe7c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_15.context = .yes ∧ e.party check_f0d06874fe7c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_15.action = .yes ∧ qualification check_f0d06874fe7c_15 e = .yes :=
  review_iff check_f0d06874fe7c_15 e
example : tests check_f0d06874fe7c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第九条（节选）　育种单位应当负责自育品种原原母种的保纯繁殖，提供生产部门定期更换。
明示主体的整句履行义务
-/
def check_d25c6b33b03c_9 : Rule :=
  ⟨"育种单位", "育种单位", "", "负责自育品种原原母种的保纯繁殖，提供生产部门定期更换", .duty⟩
theorem rule_d25c6b33b03c_9 (e : Evidence) :
    review check_d25c6b33b03c_9 e = outcome check_d25c6b33b03c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d25c6b33b03c_9.context = .yes ∧ e.party check_d25c6b33b03c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d25c6b33b03c_9.action = .yes ∧ qualification check_d25c6b33b03c_9 e = .yes :=
  review_iff check_d25c6b33b03c_9 e
example : tests check_d25c6b33b03c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
