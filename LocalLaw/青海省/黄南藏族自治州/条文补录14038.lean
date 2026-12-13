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
第三条（节选）　传统村落保护发展应当坚持政府引导、规划先行、保护优先、社会参与、合理利用、活态传承、兼顾发展的原则。
适用语境与履行义务
-/
def check_7bc50d582a7c_3 : Rule :=
  ⟨"传统村落保护发展", "传统村落保护发展", "", "坚持政府引导、规划先行、保护优先、社会参与、合理利用、活态传承、兼顾发展的原则", .duty⟩
theorem rule_7bc50d582a7c_3 (e : Evidence) :
    review check_7bc50d582a7c_3 e = outcome check_7bc50d582a7c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bc50d582a7c_3.context = .yes ∧ e.party check_7bc50d582a7c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bc50d582a7c_3.action = .yes ∧ qualification check_7bc50d582a7c_3 e = .yes :=
  review_iff check_7bc50d582a7c_3 e
example : tests check_7bc50d582a7c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十一条（节选）　州、县（市）人民政府应当建立传统村落保护状况动态监测系统和传统村落保护发展评估制度，建立县（市）、乡（镇）、村交叉检查监督机制，定期对传统村落保护发展情况进行监测、评估和监督检查。
适用语境与履行义务
-/
def check_7bc50d582a7c_31 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "建立传统村落保护状况动态监测系统和传统村落保护发展评估制度，建立县（市）、乡（镇）、村交叉检查监督机制，定期对传统村落保护发展情况进行监测、评估和监督检查", .duty⟩
theorem rule_7bc50d582a7c_31 (e : Evidence) :
    review check_7bc50d582a7c_31 e = outcome check_7bc50d582a7c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bc50d582a7c_31.context = .yes ∧ e.party check_7bc50d582a7c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bc50d582a7c_31.action = .yes ∧ qualification check_7bc50d582a7c_31 e = .yes :=
  review_iff check_7bc50d582a7c_31 e
example : tests check_7bc50d582a7c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三条（节选）　历史文化名城保护应当遵循政府主导、社会参与，科学规划、分类管理，严格保护、合理利用，共建共享、协调发展的原则，坚持整体保护与重点保护相结合，保持和延续历史文化名城的传统格局、历史风貌，维护历史文化遗产的真实性和完整性。
适用语境与履行义务
-/
def check_a2c899b65792_3 : Rule :=
  ⟨"历史文化名城保护", "历史文化名城保护", "", "遵循政府主导、社会参与，科学规划、分类管理，严格保护、合理利用，共建共享、协调发展的原则，坚持整体保护与重点保护相结合，保持和延续历史文化名城的传统格局、历史风貌，维护历史文化遗产的真实性和完整性", .duty⟩
theorem rule_a2c899b65792_3 (e : Evidence) :
    review check_a2c899b65792_3 e = outcome check_a2c899b65792_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c899b65792_3.context = .yes ∧ e.party check_a2c899b65792_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c899b65792_3.action = .yes ∧ qualification check_a2c899b65792_3 e = .yes :=
  review_iff check_a2c899b65792_3 e
example : tests check_a2c899b65792_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二十八条（节选）　州、市人民政府及其有关部门，应当加强历史文化资源的搜集、记录、整理、研究、展示和传播，保护和传承传统节日、特色民俗、民间艺术、传统技艺、传统口头文学等，培育经典的传统文化品牌。
适用语境与履行义务
-/
def check_a2c899b65792_28 : Rule :=
  ⟨"州、市人民政府及其有关部门", "州、市人民政府及其有关部门", "", "加强历史文化资源的搜集、记录、整理、研究、展示和传播，保护和传承传统节日、特色民俗、民间艺术、传统技艺、传统口头文学等，培育经典的传统文化品牌", .duty⟩
theorem rule_a2c899b65792_28 (e : Evidence) :
    review check_a2c899b65792_28 e = outcome check_a2c899b65792_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c899b65792_28.context = .yes ∧ e.party check_a2c899b65792_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c899b65792_28.action = .yes ∧ qualification check_a2c899b65792_28 e = .yes :=
  review_iff check_a2c899b65792_28 e
example : tests check_a2c899b65792_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第二十六条（节选）　自治州、县（市）人民政府应当加强对安全生产工作的领导，及时协调、解决安全生产监督管理中的重大问题。
适用语境与履行义务
-/
def check_f6c8d4063a37_26 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强对安全生产工作的领导，及时协调、解决安全生产监督管理中的重大问题", .duty⟩
theorem rule_f6c8d4063a37_26 (e : Evidence) :
    review check_f6c8d4063a37_26 e = outcome check_f6c8d4063a37_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_26.context = .yes ∧ e.party check_f6c8d4063a37_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_26.action = .yes ∧ qualification check_f6c8d4063a37_26 e = .yes :=
  review_iff check_f6c8d4063a37_26 e
example : tests check_f6c8d4063a37_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第二十九条（节选）　评估结果应当作为重大决策的重要依据。
适用语境与履行义务
-/
def check_f6c8d4063a37_29 : Rule :=
  ⟨"评估结果", "评估结果", "", "作为重大决策的重要依据", .duty⟩
theorem rule_f6c8d4063a37_29 (e : Evidence) :
    review check_f6c8d4063a37_29 e = outcome check_f6c8d4063a37_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_29.context = .yes ∧ e.party check_f6c8d4063a37_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_29.action = .yes ∧ qualification check_f6c8d4063a37_29 e = .yes :=
  review_iff check_f6c8d4063a37_29 e
example : tests check_f6c8d4063a37_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第四十五条（节选）　自治州、县（市）人民代表大会常务委员会应当加强对平安建设法律法规实施情况的监督。
适用语境与履行义务
-/
def check_f6c8d4063a37_45 : Rule :=
  ⟨"自治州、县（市）人民代表大会常务委员会", "自治州、县（市）人民代表大会常务委员会", "", "加强对平安建设法律法规实施情况的监督", .duty⟩
theorem rule_f6c8d4063a37_45 (e : Evidence) :
    review check_f6c8d4063a37_45 e = outcome check_f6c8d4063a37_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_45.context = .yes ∧ e.party check_f6c8d4063a37_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_45.action = .yes ∧ qualification check_f6c8d4063a37_45 e = .yes :=
  review_iff check_f6c8d4063a37_45 e
example : tests check_f6c8d4063a37_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十一条（节选）　水资源的监督性监测不得收费。
适用语境与禁止行为
-/
def check_77c69c4c8cf1_41 : Rule :=
  ⟨"水资源的监督性监测", "水资源的监督性监测", "", "收费", .ban⟩
theorem rule_77c69c4c8cf1_41 (e : Evidence) :
    review check_77c69c4c8cf1_41 e = outcome check_77c69c4c8cf1_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_77c69c4c8cf1_41.context = .yes ∧ e.party check_77c69c4c8cf1_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77c69c4c8cf1_41.action = .yes ∧ qualification check_77c69c4c8cf1_41 e = .yes :=
  review_iff check_77c69c4c8cf1_41 e
example : tests check_77c69c4c8cf1_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十三条（节选）　取用地下水或者建设地下水工程的单位或者个人应当对其取水点的水位、水质进行动态监测，定期向州、县（市）人民政府水行政主管部门报告监测结果。
适用语境与履行义务
-/
def check_77c69c4c8cf1_43 : Rule :=
  ⟨"取用地下水或者建设地下水工程的单位或者个人", "取用地下水或者建设地下水工程的单位或者个人", "", "对其取水点的水位、水质进行动态监测，定期向州、县（市）人民政府水行政主管部门报告监测结果", .duty⟩
theorem rule_77c69c4c8cf1_43 (e : Evidence) :
    review check_77c69c4c8cf1_43 e = outcome check_77c69c4c8cf1_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_77c69c4c8cf1_43.context = .yes ∧ e.party check_77c69c4c8cf1_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77c69c4c8cf1_43.action = .yes ∧ qualification check_77c69c4c8cf1_43 e = .yes :=
  review_iff check_77c69c4c8cf1_43 e
example : tests check_77c69c4c8cf1_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第八条（节选）　占用期满，用地单位和个人应当恢复草原植被并按期退还。
适用语境与履行义务
-/
def check_d4116681597b_8 : Rule :=
  ⟨"占用期满", "用地单位和个人", "", "恢复草原植被并按期退还", .duty⟩
theorem rule_d4116681597b_8 (e : Evidence) :
    review check_d4116681597b_8 e = outcome check_d4116681597b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4116681597b_8.context = .yes ∧ e.party check_d4116681597b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4116681597b_8.action = .yes ∧ qualification check_d4116681597b_8 e = .yes :=
  review_iff check_d4116681597b_8 e
example : tests check_d4116681597b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当配合文化和旅游主管部门做好辖区内非物质文化遗产保护工作。
适用语境与履行义务
-/
def check_dd80a416f643_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "", "配合文化和旅游主管部门做好辖区内非物质文化遗产保护工作", .duty⟩
theorem rule_dd80a416f643_7 (e : Evidence) :
    review check_dd80a416f643_7 e = outcome check_dd80a416f643_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd80a416f643_7.context = .yes ∧ e.party check_dd80a416f643_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd80a416f643_7.action = .yes ∧ qualification check_dd80a416f643_7 e = .yes :=
  review_iff check_dd80a416f643_7 e
example : tests check_dd80a416f643_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第十二条（节选）　对通过调查或者其他途径发现的濒临消失的非物质文化遗产项目，县（市）人民政府文化和旅游主管部门应当及时记录和收集有关资料、实物，并采取有效措施及时进行保护。
适用语境与履行义务
-/
def check_dd80a416f643_12 : Rule :=
  ⟨"对通过调查或者其他途径发现的濒临消失的非物质文化遗产项目", "县（市）人民政府文化和旅游主管部门", "", "及时记录和收集有关资料、实物，并采取有效措施及时进行保护", .duty⟩
theorem rule_dd80a416f643_12 (e : Evidence) :
    review check_dd80a416f643_12 e = outcome check_dd80a416f643_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd80a416f643_12.context = .yes ∧ e.party check_dd80a416f643_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd80a416f643_12.action = .yes ∧ qualification check_dd80a416f643_12 e = .yes :=
  review_iff check_dd80a416f643_12 e
example : tests check_dd80a416f643_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第十六条（节选）　自治州、县（市）人民政府文化和旅游主管部门应当建立本级非物质文化遗产代表性项目代表性传承人档案。
适用语境与履行义务
-/
def check_dd80a416f643_16 : Rule :=
  ⟨"自治州、县（市）人民政府文化和旅游主管部门", "自治州、县（市）人民政府文化和旅游主管部门", "", "建立本级非物质文化遗产代表性项目代表性传承人档案", .duty⟩
theorem rule_dd80a416f643_16 (e : Evidence) :
    review check_dd80a416f643_16 e = outcome check_dd80a416f643_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd80a416f643_16.context = .yes ∧ e.party check_dd80a416f643_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd80a416f643_16.action = .yes ∧ qualification check_dd80a416f643_16 e = .yes :=
  review_iff check_dd80a416f643_16 e
example : tests check_dd80a416f643_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十七条（节选）　自治州、县（市）人民政府文化和旅游主管部门应当支持、指导非物质文化遗产代表性传承人、项目保护单位等，开展非物质文化遗产原创性产品的申请商标注册、专利、著作权登记。
适用语境与履行义务
-/
def check_dd80a416f643_27 : Rule :=
  ⟨"自治州、县（市）人民政府文化和旅游主管部门", "自治州、县（市）人民政府文化和旅游主管部门", "", "支持、指导非物质文化遗产代表性传承人、项目保护单位等，开展非物质文化遗产原创性产品的申请商标注册、专利、著作权登记", .duty⟩
theorem rule_dd80a416f643_27 (e : Evidence) :
    review check_dd80a416f643_27 e = outcome check_dd80a416f643_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd80a416f643_27.context = .yes ∧ e.party check_dd80a416f643_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd80a416f643_27.action = .yes ∧ qualification check_dd80a416f643_27 e = .yes :=
  review_iff check_dd80a416f643_27 e
example : tests check_dd80a416f643_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第三十条（节选）　自治州、县（市）人民政府应当鼓励和支持公民、法人和其他组织依法设立非物质文化遗产展示、传承场所或者传承基地，为非物质文化遗产保护创造条件。
适用语境与履行义务
-/
def check_dd80a416f643_30 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "鼓励和支持公民、法人和其他组织依法设立非物质文化遗产展示、传承场所或者传承基地，为非物质文化遗产保护创造条件", .duty⟩
theorem rule_dd80a416f643_30 (e : Evidence) :
    review check_dd80a416f643_30 e = outcome check_dd80a416f643_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd80a416f643_30.context = .yes ∧ e.party check_dd80a416f643_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd80a416f643_30.action = .yes ∧ qualification check_dd80a416f643_30 e = .yes :=
  review_iff check_dd80a416f643_30 e
example : tests check_dd80a416f643_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第三十一条（节选）　自治州、县（市）人民政府及相关部门应当积极推进非物质文化遗产的合理利用。
适用语境与履行义务
-/
def check_dd80a416f643_31 : Rule :=
  ⟨"自治州、县（市）人民政府及相关部门", "自治州、县（市）人民政府及相关部门", "", "积极推进非物质文化遗产的合理利用", .duty⟩
theorem rule_dd80a416f643_31 (e : Evidence) :
    review check_dd80a416f643_31 e = outcome check_dd80a416f643_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd80a416f643_31.context = .yes ∧ e.party check_dd80a416f643_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd80a416f643_31.action = .yes ∧ qualification check_dd80a416f643_31 e = .yes :=
  review_iff check_dd80a416f643_31 e
example : tests check_dd80a416f643_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第四条（节选）　自治州、县（市）人民政府应当将黄河支流生态环境保护和流域高质量发展工作纳入国民经济和社会发展规划，所需经费纳入本级财政预算。
适用语境与履行义务
-/
def check_9b4c7cf3796f_4 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将黄河支流生态环境保护和流域高质量发展工作纳入国民经济和社会发展规划，所需经费纳入本级财政预算", .duty⟩
theorem rule_9b4c7cf3796f_4 (e : Evidence) :
    review check_9b4c7cf3796f_4 e = outcome check_9b4c7cf3796f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_4.context = .yes ∧ e.party check_9b4c7cf3796f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_4.action = .yes ∧ qualification check_9b4c7cf3796f_4 e = .yes :=
  review_iff check_9b4c7cf3796f_4 e
example : tests check_9b4c7cf3796f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第七条（节选）　村（社区）责任河长湖长应当依法开展黄河支流保护宣传、日常巡查、配合相关部门现场执法和纠纷调查处理协查等工作。
适用语境与履行义务
-/
def check_9b4c7cf3796f_7 : Rule :=
  ⟨"村（社区）责任河长湖长", "村（社区）责任河长湖长", "", "依法开展黄河支流保护宣传、日常巡查、配合相关部门现场执法和纠纷调查处理协查等工作", .duty⟩
theorem rule_9b4c7cf3796f_7 (e : Evidence) :
    review check_9b4c7cf3796f_7 e = outcome check_9b4c7cf3796f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_7.context = .yes ∧ e.party check_9b4c7cf3796f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_7.action = .yes ∧ qualification check_9b4c7cf3796f_7 e = .yes :=
  review_iff check_9b4c7cf3796f_7 e
example : tests check_9b4c7cf3796f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第八条（节选）　自治州人民政府应当建立健全地区和部门之间黄河支流保护和管理信息共享机制，共享水资源、生态环境、自然资源、水土保持、防洪安全、行政执法等信息，形成工作合力。
适用语境与履行义务
-/
def check_9b4c7cf3796f_8 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "建立健全地区和部门之间黄河支流保护和管理信息共享机制，共享水资源、生态环境、自然资源、水土保持、防洪安全、行政执法等信息，形成工作合力", .duty⟩
theorem rule_9b4c7cf3796f_8 (e : Evidence) :
    review check_9b4c7cf3796f_8 e = outcome check_9b4c7cf3796f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_8.context = .yes ∧ e.party check_9b4c7cf3796f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_8.action = .yes ∧ qualification check_9b4c7cf3796f_8 e = .yes :=
  review_iff check_9b4c7cf3796f_8 e
example : tests check_9b4c7cf3796f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第九条（节选）　自治州人民政府可以与毗邻市州建立黄河支流保护联防联控联治机制和联席会议制度，协商解决跨区域污染、水生态修复、防洪减灾等问题。
适用语境与选择办理
-/
def check_9b4c7cf3796f_9 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "与毗邻市州建立黄河支流保护联防联控联治机制和联席会议制度，协商解决跨区域污染、水生态修复、防洪减灾等问题", .choice⟩
theorem rule_9b4c7cf3796f_9 (e : Evidence) :
    review check_9b4c7cf3796f_9 e = outcome check_9b4c7cf3796f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_9.context = .yes ∧ e.party check_9b4c7cf3796f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_9.action = .yes ∧ qualification check_9b4c7cf3796f_9 e = .yes :=
  review_iff check_9b4c7cf3796f_9 e
example : tests check_9b4c7cf3796f_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第十条（节选）　自治州、县（市）人民政府及其有关部门应当组织开展多种形式的黄河支流保护宣传教育活动，营造黄河支流保护的良好氛围。
适用语境与履行义务
-/
def check_9b4c7cf3796f_10 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "组织开展多种形式的黄河支流保护宣传教育活动，营造黄河支流保护的良好氛围", .duty⟩
theorem rule_9b4c7cf3796f_10 (e : Evidence) :
    review check_9b4c7cf3796f_10 e = outcome check_9b4c7cf3796f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_10.context = .yes ∧ e.party check_9b4c7cf3796f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_10.action = .yes ∧ qualification check_9b4c7cf3796f_10 e = .yes :=
  review_iff check_9b4c7cf3796f_10 e
example : tests check_9b4c7cf3796f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第十七条（节选）　自治州、县（市）人民政府应当实施隆务河、泽曲、洮河（青海段）、巴曲、扎毛河、羊智河、大夏河（青海段）等重点支流的堤岸修复提升、清淤疏浚、水生态建设及流域治理等工程，维持河道稳定，保障防洪安全。
适用语境与履行义务
-/
def check_9b4c7cf3796f_17 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "实施隆务河、泽曲、洮河（青海段）、巴曲、扎毛河、羊智河、大夏河（青海段）等重点支流的堤岸修复提升、清淤疏浚、水生态建设及流域治理等工程，维持河道稳定，保障防洪安全", .duty⟩
theorem rule_9b4c7cf3796f_17 (e : Evidence) :
    review check_9b4c7cf3796f_17 e = outcome check_9b4c7cf3796f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_17.context = .yes ∧ e.party check_9b4c7cf3796f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_17.action = .yes ∧ qualification check_9b4c7cf3796f_17 e = .yes :=
  review_iff check_9b4c7cf3796f_17 e
example : tests check_9b4c7cf3796f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第十八条（节选）　任何单位和个人不得向黄河支流擅自释放或者丢弃、投放外来物种和其他非本地物种。
适用语境与禁止行为
-/
def check_9b4c7cf3796f_18 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "向黄河支流擅自释放或者丢弃、投放外来物种和其他非本地物种", .ban⟩
theorem rule_9b4c7cf3796f_18 (e : Evidence) :
    review check_9b4c7cf3796f_18 e = outcome check_9b4c7cf3796f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_18.context = .yes ∧ e.party check_9b4c7cf3796f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_18.action = .yes ∧ qualification check_9b4c7cf3796f_18 e = .yes :=
  review_iff check_9b4c7cf3796f_18 e
example : tests check_9b4c7cf3796f_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二十三条（节选）　自治州、县（市）人民政府应当建立健全黄河支流防洪体系，推进黄河支流防汛抗旱联动，构建科学高效的综合性防洪减灾体系，提升防治洪涝等灾害的能力。
适用语境与履行义务
-/
def check_9b4c7cf3796f_23 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立健全黄河支流防洪体系，推进黄河支流防汛抗旱联动，构建科学高效的综合性防洪减灾体系，提升防治洪涝等灾害的能力", .duty⟩
theorem rule_9b4c7cf3796f_23 (e : Evidence) :
    review check_9b4c7cf3796f_23 e = outcome check_9b4c7cf3796f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_23.context = .yes ∧ e.party check_9b4c7cf3796f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_23.action = .yes ∧ qualification check_9b4c7cf3796f_23 e = .yes :=
  review_iff check_9b4c7cf3796f_23 e
example : tests check_9b4c7cf3796f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二十五条（节选）　自治州、县（市）人民政府应当结合黄河支流地方特色、区位优势等，优化产业布局，挖掘历史文化资源，推进生态保护和文化旅游融合发展，发展特色农牧业和生态畜牧业，积极融入国家清洁能源产业高地、国际生态旅游目的地、绿色有机农畜产品输出地建设，促进黄河支流生态环境保护和流域高质量发展。
适用语境与履行义务
-/
def check_9b4c7cf3796f_25 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "结合黄河支流地方特色、区位优势等，优化产业布局，挖掘历史文化资源，推进生态保护和文化旅游融合发展，发展特色农牧业和生态畜牧业，积极融入国家清洁能源产业高地、国际生态旅游目的地、绿色有机农畜产品输出地建设，促进黄河支流生态环境保护和流域高质量发展", .duty⟩
theorem rule_9b4c7cf3796f_25 (e : Evidence) :
    review check_9b4c7cf3796f_25 e = outcome check_9b4c7cf3796f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_25.context = .yes ∧ e.party check_9b4c7cf3796f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_25.action = .yes ∧ qualification check_9b4c7cf3796f_25 e = .yes :=
  review_iff check_9b4c7cf3796f_25 e
example : tests check_9b4c7cf3796f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第三十条（节选）　自治州人民政府文体旅游广电主管部门应当会同其他部门编制和实施黄河支流文化传承保护规划，开发利用、保护黄河支流文化资源，挖掘黄河支流文化内涵和时代价值，推动加快自治州黄河支流文化体系建设，提供优质公共文化服务，丰富城乡居民精神文化生活。
适用语境与履行义务
-/
def check_9b4c7cf3796f_30 : Rule :=
  ⟨"自治州人民政府文体旅游广电主管部门", "自治州人民政府文体旅游广电主管部门", "", "会同其他部门编制和实施黄河支流文化传承保护规划，开发利用、保护黄河支流文化资源，挖掘黄河支流文化内涵和时代价值，推动加快自治州黄河支流文化体系建设，提供优质公共文化服务，丰富城乡居民精神文化生活", .duty⟩
theorem rule_9b4c7cf3796f_30 (e : Evidence) :
    review check_9b4c7cf3796f_30 e = outcome check_9b4c7cf3796f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_30.context = .yes ∧ e.party check_9b4c7cf3796f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_30.action = .yes ∧ qualification check_9b4c7cf3796f_30 e = .yes :=
  review_iff check_9b4c7cf3796f_30 e
example : tests check_9b4c7cf3796f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第三十一条（节选）　自治州、县（市）人民政府文体旅游广电主管部门应当开展黄河文化资源全面调查和认定，综合运用现代信息和传媒技术对文物古迹、非物质文化遗产、古籍文献等重要文化遗产实施系统保护。
适用语境与履行义务
-/
def check_9b4c7cf3796f_31 : Rule :=
  ⟨"自治州、县（市）人民政府文体旅游广电主管部门", "自治州、县（市）人民政府文体旅游广电主管部门", "", "开展黄河文化资源全面调查和认定，综合运用现代信息和传媒技术对文物古迹、非物质文化遗产、古籍文献等重要文化遗产实施系统保护", .duty⟩
theorem rule_9b4c7cf3796f_31 (e : Evidence) :
    review check_9b4c7cf3796f_31 e = outcome check_9b4c7cf3796f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_31.context = .yes ∧ e.party check_9b4c7cf3796f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_31.action = .yes ∧ qualification check_9b4c7cf3796f_31 e = .yes :=
  review_iff check_9b4c7cf3796f_31 e
example : tests check_9b4c7cf3796f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
