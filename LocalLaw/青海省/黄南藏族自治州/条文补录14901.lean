import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十五条（节选）　州人民政府应当建立州、县（市）级传统村落保护警示机制。
明示主体的整句履行义务
-/
def check_7bc50d582a7c_35 : Rule :=
  ⟨"州人民政府", "州人民政府", "", "建立州、县（市）级传统村落保护警示机制", .duty⟩
theorem rule_7bc50d582a7c_35 (e : Evidence) :
    review check_7bc50d582a7c_35 e = outcome check_7bc50d582a7c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bc50d582a7c_35.context = .yes ∧ e.party check_7bc50d582a7c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bc50d582a7c_35.action = .yes ∧ qualification check_7bc50d582a7c_35 e = .yes :=
  review_iff check_7bc50d582a7c_35 e
example : tests check_7bc50d582a7c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二十三条（节选）　市人民政府应当完善历史文化名城应急管理工作，提升自然灾害、火灾预防、响应和恢复能力，加强应急演练，最大限度减少历史文化资源损失。
明示主体的整句履行义务
-/
def check_a2c899b65792_23 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "完善历史文化名城应急管理工作，提升自然灾害、火灾预防、响应和恢复能力，加强应急演练，最大限度减少历史文化资源损失", .duty⟩
theorem rule_a2c899b65792_23 (e : Evidence) :
    review check_a2c899b65792_23 e = outcome check_a2c899b65792_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c899b65792_23.context = .yes ∧ e.party check_a2c899b65792_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c899b65792_23.action = .yes ∧ qualification check_a2c899b65792_23 e = .yes :=
  review_iff check_a2c899b65792_23 e
example : tests check_a2c899b65792_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二十九条（节选）　市人民政府应当完善历史文化名城供电、供水、供气、供热、通讯、道路、消防、生活垃圾、厕所、地下管网、污水处理等基础设施和公共服务设施建设，改善居（村）民生活居住和经营条件，为历史文化名城保护、利用创造条件。
明示主体的整句履行义务
-/
def check_a2c899b65792_29 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "完善历史文化名城供电、供水、供气、供热、通讯、道路、消防、生活垃圾、厕所、地下管网、污水处理等基础设施和公共服务设施建设，改善居（村）民生活居住和经营条件，为历史文化名城保护、利用创造条件", .duty⟩
theorem rule_a2c899b65792_29 (e : Evidence) :
    review check_a2c899b65792_29 e = outcome check_a2c899b65792_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c899b65792_29.context = .yes ∧ e.party check_a2c899b65792_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c899b65792_29.action = .yes ∧ qualification check_a2c899b65792_29 e = .yes :=
  review_iff check_a2c899b65792_29 e
example : tests check_a2c899b65792_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十一条（节选）　卫生健康部门应当会同司法行政等部门健全医疗纠纷预防和处置制度，加强医疗领域专业调解队伍建设，引导医患双方依法解决医疗纠纷。
明示主体的整句履行义务
-/
def check_f6c8d4063a37_31 : Rule :=
  ⟨"卫生健康部门", "卫生健康部门", "", "会同司法行政等部门健全医疗纠纷预防和处置制度，加强医疗领域专业调解队伍建设，引导医患双方依法解决医疗纠纷", .duty⟩
theorem rule_f6c8d4063a37_31 (e : Evidence) :
    review check_f6c8d4063a37_31 e = outcome check_f6c8d4063a37_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_31.context = .yes ∧ e.party check_f6c8d4063a37_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_31.action = .yes ∧ qualification check_f6c8d4063a37_31 e = .yes :=
  review_iff check_f6c8d4063a37_31 e
example : tests check_f6c8d4063a37_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二十一条（节选）　自治州、县人民政府应当重视草原生态监管和执法队伍建设，加强草原专业技术人才培养和使用。
明示主体的整句履行义务
-/
def check_d4116681597b_21 : Rule :=
  ⟨"自治州、县人民政府", "自治州、县人民政府", "", "重视草原生态监管和执法队伍建设，加强草原专业技术人才培养和使用", .duty⟩
theorem rule_d4116681597b_21 (e : Evidence) :
    review check_d4116681597b_21 e = outcome check_d4116681597b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4116681597b_21.context = .yes ∧ e.party check_d4116681597b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4116681597b_21.action = .yes ∧ qualification check_d4116681597b_21 e = .yes :=
  review_iff check_d4116681597b_21 e
example : tests check_d4116681597b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
