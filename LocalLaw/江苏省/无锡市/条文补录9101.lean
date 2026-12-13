import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第二十六条（节选）　销售者应当建立并执行进货检查验收制度，验明产品合格的证明和规定的其他标识。
义务履行逐份记录核对
-/
def check_c211ec5f449d_26 : Rule :=
  ⟨"销售者", .duty, "建立并执行进货检查验收制度，验明产品合格的证明和规定的其他标识"⟩
theorem rule_c211ec5f449d_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_c211ec5f449d_26 s allSeen xs = positive check_c211ec5f449d_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c211ec5f449d_26 x) ∧
    (review check_c211ec5f449d_26 s allSeen xs = negative check_c211ec5f449d_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c211ec5f449d_26 xs = .no) :=
  ⟨positive_iff check_c211ec5f449d_26 s allSeen xs, negative_iff check_c211ec5f449d_26 s allSeen xs⟩
example : tests check_c211ec5f449d_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第三十一条（节选）　行业（产业）工会以及街道（镇）、社区（村）、园区等区域工会可以与企业方的代表进行行业性、区域性工资集体协商，订立行业性或者区域性工资协议。
可选行为逐份记录核对
-/
def check_6678eb062d16_31 : Rule :=
  ⟨"行业（产业）工会以及街道（镇）、社区（村）、园区等区域工会", .permission, "与企业方的代表进行行业性、区域性工资集体协商，订立行业性或者区域性工资协议"⟩
theorem rule_6678eb062d16_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_6678eb062d16_31 s allSeen xs = positive check_6678eb062d16_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6678eb062d16_31 x) ∧
    (review check_6678eb062d16_31 s allSeen xs = negative check_6678eb062d16_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6678eb062d16_31 xs = .no) :=
  ⟨positive_iff check_6678eb062d16_31 s allSeen xs, negative_iff check_6678eb062d16_31 s allSeen xs⟩
example : tests check_6678eb062d16_31 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七十二条（节选）　市场主体有权拒绝任何形式的非法收费和摊派。
权利行使逐份记录核对
-/
def check_fdb5285a6d90_72 : Rule :=
  ⟨"市场主体", .right, "拒绝任何形式的非法收费和摊派"⟩
theorem rule_fdb5285a6d90_72 (s allSeen : Fact) (xs : List Entry) :
    (review check_fdb5285a6d90_72 s allSeen xs = positive check_fdb5285a6d90_72.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fdb5285a6d90_72 x) ∧
    (review check_fdb5285a6d90_72 s allSeen xs = negative check_fdb5285a6d90_72.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fdb5285a6d90_72 xs = .no) :=
  ⟨positive_iff check_fdb5285a6d90_72 s allSeen xs, negative_iff check_fdb5285a6d90_72 s allSeen xs⟩
example : tests check_fdb5285a6d90_72 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第十一条（节选）　有关司法机关应当认真办理。
义务履行逐份记录核对
-/
def check_1a3fe46da0c2_11 : Rule :=
  ⟨"有关司法机关", .duty, "认真办理"⟩
theorem rule_1a3fe46da0c2_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_1a3fe46da0c2_11 s allSeen xs = positive check_1a3fe46da0c2_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1a3fe46da0c2_11 x) ∧
    (review check_1a3fe46da0c2_11 s allSeen xs = negative check_1a3fe46da0c2_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1a3fe46da0c2_11 xs = .no) :=
  ⟨positive_iff check_1a3fe46da0c2_11 s allSeen xs, negative_iff check_1a3fe46da0c2_11 s allSeen xs⟩
example : tests check_1a3fe46da0c2_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第四十二条（节选）　各级人民政府及有关部门应当深入开展法治宣传教育，培育法治文化，提高农村干部和农民的法治素养；
义务履行逐份记录核对
-/
def check_11cef00b7965_42 : Rule :=
  ⟨"各级人民政府及有关部门", .duty, "深入开展法治宣传教育，培育法治文化，提高农村干部和农民的法治素养"⟩
theorem rule_11cef00b7965_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_11cef00b7965_42 s allSeen xs = positive check_11cef00b7965_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_11cef00b7965_42 x) ∧
    (review check_11cef00b7965_42 s allSeen xs = negative check_11cef00b7965_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_11cef00b7965_42 xs = .no) :=
  ⟨positive_iff check_11cef00b7965_42 s allSeen xs, negative_iff check_11cef00b7965_42 s allSeen xs⟩
example : tests check_11cef00b7965_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第四十七条（节选）　镇人民政府、街道办事处应当探索建立积分制度，将乡村治理与发展乡村产业、开展农村人居环境整治、推进基础设施建设、保护生态环境、塑造文明乡风、扶贫济困等和美乡村建设的重点任务相结合，采取合理的评价标准和激励约束措施。
义务履行逐份记录核对
-/
def check_11cef00b7965_47 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, "探索建立积分制度，将乡村治理与发展乡村产业、开展农村人居环境整治、推进基础设施建设、保护生态环境、塑造文明乡风、扶贫济困等和美乡村建设的重点任务相结合，采取合理的评价标准和激励约束措施"⟩
theorem rule_11cef00b7965_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_11cef00b7965_47 s allSeen xs = positive check_11cef00b7965_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_11cef00b7965_47 x) ∧
    (review check_11cef00b7965_47 s allSeen xs = negative check_11cef00b7965_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_11cef00b7965_47 xs = .no) :=
  ⟨positive_iff check_11cef00b7965_47 s allSeen xs, negative_iff check_11cef00b7965_47 s allSeen xs⟩
example : tests check_11cef00b7965_47 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第二十九条（节选）　宜兴市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_922c826c40d6_29 : Rule :=
  ⟨"宜兴市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_922c826c40d6_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_922c826c40d6_29 s allSeen xs = positive check_922c826c40d6_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_922c826c40d6_29 x) ∧
    (review check_922c826c40d6_29 s allSeen xs = negative check_922c826c40d6_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_922c826c40d6_29 xs = .no) :=
  ⟨positive_iff check_922c826c40d6_29 s allSeen xs, negative_iff check_922c826c40d6_29 s allSeen xs⟩
example : tests check_922c826c40d6_29 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四十七条（节选）　县级市、区人民政府应当按照常住老年人口的一定比例配备养老服务顾问，为居家老年人提供政策宣传指导、养老供需对接和服务引导等服务。
义务履行逐份记录核对
-/
def check_61d4f2868fa2_47 : Rule :=
  ⟨"县级市、区人民政府", .duty, "按照常住老年人口的一定比例配备养老服务顾问，为居家老年人提供政策宣传指导、养老供需对接和服务引导等服务"⟩
theorem rule_61d4f2868fa2_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_61d4f2868fa2_47 s allSeen xs = positive check_61d4f2868fa2_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_61d4f2868fa2_47 x) ∧
    (review check_61d4f2868fa2_47 s allSeen xs = negative check_61d4f2868fa2_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_61d4f2868fa2_47 xs = .no) :=
  ⟨positive_iff check_61d4f2868fa2_47 s allSeen xs, negative_iff check_61d4f2868fa2_47 s allSeen xs⟩
example : tests check_61d4f2868fa2_47 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位和基层群众性自治组织，应当做好所属范围内的残疾人工作。
义务履行逐份记录核对
-/
def check_cd04728146cd_6 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和基层群众性自治组织", .duty, "做好所属范围内的残疾人工作"⟩
theorem rule_cd04728146cd_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_cd04728146cd_6 s allSeen xs = positive check_cd04728146cd_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cd04728146cd_6 x) ∧
    (review check_cd04728146cd_6 s allSeen xs = negative check_cd04728146cd_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cd04728146cd_6 xs = .no) :=
  ⟨positive_iff check_cd04728146cd_6 s allSeen xs, negative_iff check_cd04728146cd_6 s allSeen xs⟩
example : tests check_cd04728146cd_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第五条（节选）　发展和改革、规划、国土资源、财政、商务、水利、环境保护等部门应当按照各自的职责共同做好本条例的实施工作。
义务履行逐份记录核对
-/
def check_94962c93f18d_5 : Rule :=
  ⟨"发展和改革、规划、国土资源、财政、商务、水利、环境保护等部门", .duty, "按照各自的职责共同做好本条例的实施工作"⟩
theorem rule_94962c93f18d_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_94962c93f18d_5 s allSeen xs = positive check_94962c93f18d_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_94962c93f18d_5 x) ∧
    (review check_94962c93f18d_5 s allSeen xs = negative check_94962c93f18d_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_94962c93f18d_5 xs = .no) :=
  ⟨positive_iff check_94962c93f18d_5 s allSeen xs, negative_iff check_94962c93f18d_5 s allSeen xs⟩
example : tests check_94962c93f18d_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
