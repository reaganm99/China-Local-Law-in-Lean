import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第三十二条（节选）　有关部门应当通过电子证照共享服务系统、电子印章系统，实现电子证照、电子印章的互认互通。
义务履行逐份记录核对
-/
def check_b9ee649dd88f_32 : Rule :=
  ⟨"有关部门", .duty, "通过电子证照共享服务系统、电子印章系统，实现电子证照、电子印章的互认互通"⟩
theorem rule_b9ee649dd88f_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_b9ee649dd88f_32 s allSeen xs = positive check_b9ee649dd88f_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b9ee649dd88f_32 x) ∧
    (review check_b9ee649dd88f_32 s allSeen xs = negative check_b9ee649dd88f_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b9ee649dd88f_32 xs = .no) :=
  ⟨positive_iff check_b9ee649dd88f_32 s allSeen xs, negative_iff check_b9ee649dd88f_32 s allSeen xs⟩
example : tests check_b9ee649dd88f_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第二十五条（节选）　体育、农业农村等部门应当在农民丰收节、传统节日和农闲季节，组织开展与农村生产劳动和文化生活相适应的全民健身活动。
义务履行逐份记录核对
-/
def check_ee8c890a4a03_25 : Rule :=
  ⟨"体育、农业农村等部门", .duty, "在农民丰收节、传统节日和农闲季节，组织开展与农村生产劳动和文化生活相适应的全民健身活动"⟩
theorem rule_ee8c890a4a03_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_ee8c890a4a03_25 s allSeen xs = positive check_ee8c890a4a03_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ee8c890a4a03_25 x) ∧
    (review check_ee8c890a4a03_25 s allSeen xs = negative check_ee8c890a4a03_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ee8c890a4a03_25 xs = .no) :=
  ⟨positive_iff check_ee8c890a4a03_25 s allSeen xs, negative_iff check_ee8c890a4a03_25 s allSeen xs⟩
example : tests check_ee8c890a4a03_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第二十一条（节选）　镇人民政府、街道办事处应当实现社区养老服务设施与社区服务中心以及社区卫生、文化、体育等设施的功能衔接，统筹发挥社区公共服务设施的养老服务功能。
义务履行逐份记录核对
-/
def check_ad080f2d3d6f_21 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, "实现社区养老服务设施与社区服务中心以及社区卫生、文化、体育等设施的功能衔接，统筹发挥社区公共服务设施的养老服务功能"⟩
theorem rule_ad080f2d3d6f_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_ad080f2d3d6f_21 s allSeen xs = positive check_ad080f2d3d6f_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ad080f2d3d6f_21 x) ∧
    (review check_ad080f2d3d6f_21 s allSeen xs = negative check_ad080f2d3d6f_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ad080f2d3d6f_21 xs = .no) :=
  ⟨positive_iff check_ad080f2d3d6f_21 s allSeen xs, negative_iff check_ad080f2d3d6f_21 s allSeen xs⟩
example : tests check_ad080f2d3d6f_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第三十七条（节选）　建设工程开工前,建设单位应当到供水企业查明地下供水管网情况。
义务履行逐份记录核对
-/
def check_4b925ffb6665_37 : Rule :=
  ⟨"建设工程开工前,建设单位", .duty, "到供水企业查明地下供水管网情况"⟩
theorem rule_4b925ffb6665_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_4b925ffb6665_37 s allSeen xs = positive check_4b925ffb6665_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4b925ffb6665_37 x) ∧
    (review check_4b925ffb6665_37 s allSeen xs = negative check_4b925ffb6665_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4b925ffb6665_37 xs = .no) :=
  ⟨positive_iff check_4b925ffb6665_37 s allSeen xs, negative_iff check_4b925ffb6665_37 s allSeen xs⟩
example : tests check_4b925ffb6665_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第十四条（节选）　用水单位应加强用水计量的管理,建立健全用水统计制度,定期向市节水办或区(市)节水行政主管部门报送规定的报表、资料。
义务履行逐份记录核对
-/
def check_4d2331ec7b76_14 : Rule :=
  ⟨"用水单位", .duty, "加强用水计量的管理,建立健全用水统计制度,定期向市节水办或区(市)节水行政主管部门报送规定的报表、资料"⟩
theorem rule_4d2331ec7b76_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_4d2331ec7b76_14 s allSeen xs = positive check_4d2331ec7b76_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4d2331ec7b76_14 x) ∧
    (review check_4d2331ec7b76_14 s allSeen xs = negative check_4d2331ec7b76_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4d2331ec7b76_14 xs = .no) :=
  ⟨positive_iff check_4d2331ec7b76_14 s allSeen xs, negative_iff check_4d2331ec7b76_14 s allSeen xs⟩
example : tests check_4d2331ec7b76_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第九条（节选）　规划部门应当在规划条件中明确配套幼儿园的规模、用地面积。
义务履行逐份记录核对
-/
def check_a2ace94286c2_9 : Rule :=
  ⟨"规划部门", .duty, "在规划条件中明确配套幼儿园的规模、用地面积"⟩
theorem rule_a2ace94286c2_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_a2ace94286c2_9 s allSeen xs = positive check_a2ace94286c2_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a2ace94286c2_9 x) ∧
    (review check_a2ace94286c2_9 s allSeen xs = negative check_a2ace94286c2_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a2ace94286c2_9 xs = .no) :=
  ⟨positive_iff check_a2ace94286c2_9 s allSeen xs, negative_iff check_a2ace94286c2_9 s allSeen xs⟩
example : tests check_a2ace94286c2_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第四十五条（节选）　市、区（市）教育行政部门应当均衡配置幼儿园保育教育资源，在培养培训、岗位设置等方面对农村地区和薄弱幼儿园给予扶持。
义务履行逐份记录核对
-/
def check_a2ace94286c2_45 : Rule :=
  ⟨"市、区（市）教育行政部门", .duty, "均衡配置幼儿园保育教育资源，在培养培训、岗位设置等方面对农村地区和薄弱幼儿园给予扶持"⟩
theorem rule_a2ace94286c2_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_a2ace94286c2_45 s allSeen xs = positive check_a2ace94286c2_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a2ace94286c2_45 x) ∧
    (review check_a2ace94286c2_45 s allSeen xs = negative check_a2ace94286c2_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a2ace94286c2_45 xs = .no) :=
  ⟨positive_iff check_a2ace94286c2_45 s allSeen xs, negative_iff check_a2ace94286c2_45 s allSeen xs⟩
example : tests check_a2ace94286c2_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第四条（节选）　教师有权依法参加和组织工会,维护自身合法权益。
权利行使逐份记录核对
-/
def check_95d79d4d917f_4 : Rule :=
  ⟨"教师", .right, "依法参加和组织工会,维护自身合法权益"⟩
theorem rule_95d79d4d917f_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_95d79d4d917f_4 s allSeen xs = positive check_95d79d4d917f_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_95d79d4d917f_4 x) ∧
    (review check_95d79d4d917f_4 s allSeen xs = negative check_95d79d4d917f_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_95d79d4d917f_4 xs = .no) :=
  ⟨positive_iff check_95d79d4d917f_4 s allSeen xs, negative_iff check_95d79d4d917f_4 s allSeen xs⟩
example : tests check_95d79d4d917f_4 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第九条（节选）　市、区(市)人民政府应当根据教育事业发展实际需要,在编制财政预算时逐步提高教师继续教育经费人均标准。
义务履行逐份记录核对
-/
def check_95d79d4d917f_9 : Rule :=
  ⟨"市、区(市)人民政府", .duty, "根据教育事业发展实际需要,在编制财政预算时逐步提高教师继续教育经费人均标准"⟩
theorem rule_95d79d4d917f_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_95d79d4d917f_9 s allSeen xs = positive check_95d79d4d917f_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_95d79d4d917f_9 x) ∧
    (review check_95d79d4d917f_9 s allSeen xs = negative check_95d79d4d917f_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_95d79d4d917f_9 xs = .no) :=
  ⟨positive_iff check_95d79d4d917f_9 s allSeen xs, negative_iff check_95d79d4d917f_9 s allSeen xs⟩
example : tests check_95d79d4d917f_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第十七条（节选）　审计机关有权对国有资本占控股地位或者主导地位的企业投资的建设项目，使用由政府部门管理的国外援助、贷款资金或者社会捐赠资金投资的建设项目，依法进行审计监督。
权利行使逐份记录核对
-/
def check_f4da8b1917eb_17 : Rule :=
  ⟨"审计机关", .right, "对国有资本占控股地位或者主导地位的企业投资的建设项目，使用由政府部门管理的国外援助、贷款资金或者社会捐赠资金投资的建设项目，依法进行审计监督"⟩
theorem rule_f4da8b1917eb_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_f4da8b1917eb_17 s allSeen xs = positive check_f4da8b1917eb_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f4da8b1917eb_17 x) ∧
    (review check_f4da8b1917eb_17 s allSeen xs = negative check_f4da8b1917eb_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f4da8b1917eb_17 xs = .no) :=
  ⟨positive_iff check_f4da8b1917eb_17 s allSeen xs, negative_iff check_f4da8b1917eb_17 s allSeen xs⟩
example : tests check_f4da8b1917eb_17 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第四十条（节选）　审计机关可以根据审计工作需要，通过购买服务等方式，聘请有关专业技术人员或者委托有关专业机构等参与审计工作。
可选行为逐份记录核对
-/
def check_f4da8b1917eb_40 : Rule :=
  ⟨"审计机关", .permission, "根据审计工作需要，通过购买服务等方式，聘请有关专业技术人员或者委托有关专业机构等参与审计工作"⟩
theorem rule_f4da8b1917eb_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_f4da8b1917eb_40 s allSeen xs = positive check_f4da8b1917eb_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f4da8b1917eb_40 x) ∧
    (review check_f4da8b1917eb_40 s allSeen xs = negative check_f4da8b1917eb_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f4da8b1917eb_40 xs = .no) :=
  ⟨positive_iff check_f4da8b1917eb_40 s allSeen xs, negative_iff check_f4da8b1917eb_40 s allSeen xs⟩
example : tests check_f4da8b1917eb_40 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第三十四条（节选）　相关区人民政府、风景区管理机构应当依照风景区规划扶持风景区以及外围保护地带内的集体经济组织和村（居）民，利用资源、环境条件发展生态农业、生态林业和旅游服务业。
义务履行逐份记录核对
-/
def check_2825c2053589_34 : Rule :=
  ⟨"相关区人民政府、风景区管理机构", .duty, "依照风景区规划扶持风景区以及外围保护地带内的集体经济组织和村（居）民，利用资源、环境条件发展生态农业、生态林业和旅游服务业"⟩
theorem rule_2825c2053589_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_2825c2053589_34 s allSeen xs = positive check_2825c2053589_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2825c2053589_34 x) ∧
    (review check_2825c2053589_34 s allSeen xs = negative check_2825c2053589_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2825c2053589_34 xs = .no) :=
  ⟨positive_iff check_2825c2053589_34 s allSeen xs, negative_iff check_2825c2053589_34 s allSeen xs⟩
example : tests check_2825c2053589_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十八条（节选）　相关单位和人员应当给予便利。
义务履行逐份记录核对
-/
def check_99d386e0fb91_48 : Rule :=
  ⟨"相关单位和人员", .duty, "给予便利"⟩
theorem rule_99d386e0fb91_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_99d386e0fb91_48 s allSeen xs = positive check_99d386e0fb91_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99d386e0fb91_48 x) ∧
    (review check_99d386e0fb91_48 s allSeen xs = negative check_99d386e0fb91_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99d386e0fb91_48 xs = .no) :=
  ⟨positive_iff check_99d386e0fb91_48 s allSeen xs, negative_iff check_99d386e0fb91_48 s allSeen xs⟩
example : tests check_99d386e0fb91_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第十二条（节选）　职业学校可以根据产业发展和人才需求状况设置、调整专业，并按照规定向有关部门备案。
可选行为逐份记录核对
-/
def check_7b4a8b7eb0a5_12 : Rule :=
  ⟨"职业学校", .permission, "根据产业发展和人才需求状况设置、调整专业，并按照规定向有关部门备案"⟩
theorem rule_7b4a8b7eb0a5_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_7b4a8b7eb0a5_12 s allSeen xs = positive check_7b4a8b7eb0a5_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7b4a8b7eb0a5_12 x) ∧
    (review check_7b4a8b7eb0a5_12 s allSeen xs = negative check_7b4a8b7eb0a5_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7b4a8b7eb0a5_12 xs = .no) :=
  ⟨positive_iff check_7b4a8b7eb0a5_12 s allSeen xs, negative_iff check_7b4a8b7eb0a5_12 s allSeen xs⟩
example : tests check_7b4a8b7eb0a5_12 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第五十二条（节选）　市生态环境、海洋发展部门应当依据国家有关标准和规范，定期组织对胶州湾的海洋环境、海洋生态进行调查与评价，并按照规定发布相关质量公报或者专项通报。
义务履行逐份记录核对
-/
def check_d42550b1628a_52 : Rule :=
  ⟨"市生态环境、海洋发展部门", .duty, "依据国家有关标准和规范，定期组织对胶州湾的海洋环境、海洋生态进行调查与评价，并按照规定发布相关质量公报或者专项通报"⟩
theorem rule_d42550b1628a_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_d42550b1628a_52 s allSeen xs = positive check_d42550b1628a_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d42550b1628a_52 x) ∧
    (review check_d42550b1628a_52 s allSeen xs = negative check_d42550b1628a_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d42550b1628a_52 xs = .no) :=
  ⟨positive_iff check_d42550b1628a_52 s allSeen xs, negative_iff check_d42550b1628a_52 s allSeen xs⟩
example : tests check_d42550b1628a_52 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第二十八条（节选）　财政部门、预算部门应当将绩效评价结果作为改进预算管理和安排以后年度预算的重要依据。
义务履行逐份记录核对
-/
def check_a4cb8e30f921_28 : Rule :=
  ⟨"财政部门、预算部门", .duty, "将绩效评价结果作为改进预算管理和安排以后年度预算的重要依据"⟩
theorem rule_a4cb8e30f921_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_a4cb8e30f921_28 s allSeen xs = positive check_a4cb8e30f921_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a4cb8e30f921_28 x) ∧
    (review check_a4cb8e30f921_28 s allSeen xs = negative check_a4cb8e30f921_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a4cb8e30f921_28 xs = .no) :=
  ⟨positive_iff check_a4cb8e30f921_28 s allSeen xs, negative_iff check_a4cb8e30f921_28 s allSeen xs⟩
example : tests check_a4cb8e30f921_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
