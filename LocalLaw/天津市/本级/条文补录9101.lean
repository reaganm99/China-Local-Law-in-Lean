import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十一条（节选）　各单位应当按照市或者区、县人民政府义务植树主管部门的安排，组织职工参加义务植树劳动。
义务履行逐份记录核对
-/
def check_89eb8488d368_11 : Rule :=
  ⟨"各单位", .duty, "按照市或者区、县人民政府义务植树主管部门的安排，组织职工参加义务植树劳动"⟩
theorem rule_89eb8488d368_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_89eb8488d368_11 s allSeen xs = positive check_89eb8488d368_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_89eb8488d368_11 x) ∧
    (review check_89eb8488d368_11 s allSeen xs = negative check_89eb8488d368_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_89eb8488d368_11 xs = .no) :=
  ⟨positive_iff check_89eb8488d368_11 s allSeen xs, negative_iff check_89eb8488d368_11 s allSeen xs⟩
example : tests check_89eb8488d368_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第十条（节选）　街道办事处和乡、镇人民政府应当有负责计划生育工作的机构和专职人员。
义务履行逐份记录核对
-/
def check_a0fc0b3c2f55_10 : Rule :=
  ⟨"街道办事处和乡、镇人民政府", .duty, "有负责计划生育工作的机构和专职人员"⟩
theorem rule_a0fc0b3c2f55_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_a0fc0b3c2f55_10 s allSeen xs = positive check_a0fc0b3c2f55_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a0fc0b3c2f55_10 x) ∧
    (review check_a0fc0b3c2f55_10 s allSeen xs = negative check_a0fc0b3c2f55_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a0fc0b3c2f55_10 xs = .no) :=
  ⟨positive_iff check_a0fc0b3c2f55_10 s allSeen xs, negative_iff check_a0fc0b3c2f55_10 s allSeen xs⟩
example : tests check_a0fc0b3c2f55_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第十四条（节选）　常务委员会办事机构、工作机构应当将常务委员会的有关文件、刊物、资料及时送代表。
义务履行逐份记录核对
-/
def check_a6680a482672_14 : Rule :=
  ⟨"常务委员会办事机构、工作机构", .duty, "将常务委员会的有关文件、刊物、资料及时送代表"⟩
theorem rule_a6680a482672_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_a6680a482672_14 s allSeen xs = positive check_a6680a482672_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a6680a482672_14 x) ∧
    (review check_a6680a482672_14 s allSeen xs = negative check_a6680a482672_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a6680a482672_14 xs = .no) :=
  ⟨positive_iff check_a6680a482672_14 s allSeen xs, negative_iff check_a6680a482672_14 s allSeen xs⟩
example : tests check_a6680a482672_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第五条（节选）　劳动行政部门、工会、企业代表组织，可以从熟悉劳动工资、企业管理、法律、财务等人员中聘任工资集体协商指导员，推动工资集体协商工作。
可选行为逐份记录核对
-/
def check_47fa301e08d2_5 : Rule :=
  ⟨"劳动行政部门、工会、企业代表组织", .permission, "从熟悉劳动工资、企业管理、法律、财务等人员中聘任工资集体协商指导员，推动工资集体协商工作"⟩
theorem rule_47fa301e08d2_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_47fa301e08d2_5 s allSeen xs = positive check_47fa301e08d2_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_47fa301e08d2_5 x) ∧
    (review check_47fa301e08d2_5 s allSeen xs = negative check_47fa301e08d2_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_47fa301e08d2_5 xs = .no) :=
  ⟨positive_iff check_47fa301e08d2_5 s allSeen xs, negative_iff check_47fa301e08d2_5 s allSeen xs⟩
example : tests check_47fa301e08d2_5 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第十条（节选）　协商双方首席代表可以聘请工资集体协商指导员等本企业以外的专业人员，作为本方协商顾问。
可选行为逐份记录核对
-/
def check_47fa301e08d2_10 : Rule :=
  ⟨"协商双方首席代表", .permission, "聘请工资集体协商指导员等本企业以外的专业人员，作为本方协商顾问"⟩
theorem rule_47fa301e08d2_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_47fa301e08d2_10 s allSeen xs = positive check_47fa301e08d2_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_47fa301e08d2_10 x) ∧
    (review check_47fa301e08d2_10 s allSeen xs = negative check_47fa301e08d2_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_47fa301e08d2_10 xs = .no) :=
  ⟨positive_iff check_47fa301e08d2_10 s allSeen xs, negative_iff check_47fa301e08d2_10 s allSeen xs⟩
example : tests check_47fa301e08d2_10 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十七条（节选）　市和区人民政府有关部门应当及时清理规范行政许可过程中的中介服务行为，编制行政许可中介要件目录，按年度公布实施。
义务履行逐份记录核对
-/
def check_f1fa9058ea0b_37 : Rule :=
  ⟨"市和区人民政府有关部门", .duty, "及时清理规范行政许可过程中的中介服务行为，编制行政许可中介要件目录，按年度公布实施"⟩
theorem rule_f1fa9058ea0b_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1fa9058ea0b_37 s allSeen xs = positive check_f1fa9058ea0b_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1fa9058ea0b_37 x) ∧
    (review check_f1fa9058ea0b_37 s allSeen xs = negative check_f1fa9058ea0b_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1fa9058ea0b_37 xs = .no) :=
  ⟨positive_iff check_f1fa9058ea0b_37 s allSeen xs, negative_iff check_f1fa9058ea0b_37 s allSeen xs⟩
example : tests check_f1fa9058ea0b_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十四条（节选）　审判机关、检察机关应当坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益。
义务履行逐份记录核对
-/
def check_f1fa9058ea0b_44 : Rule :=
  ⟨"审判机关、检察机关", .duty, "坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益"⟩
theorem rule_f1fa9058ea0b_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1fa9058ea0b_44 s allSeen xs = positive check_f1fa9058ea0b_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1fa9058ea0b_44 x) ∧
    (review check_f1fa9058ea0b_44 s allSeen xs = negative check_f1fa9058ea0b_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1fa9058ea0b_44 xs = .no) :=
  ⟨positive_iff check_f1fa9058ea0b_44 s allSeen xs, negative_iff check_f1fa9058ea0b_44 s allSeen xs⟩
example : tests check_f1fa9058ea0b_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十五条（节选）　工商、知识产权等行政管理部门应当为中小企业申请商标注册或者国内外专利提供指导和服务，依法保护中小企业的知识产权。
义务履行逐份记录核对
-/
def check_fd08311c2ccb_25 : Rule :=
  ⟨"工商、知识产权等行政管理部门", .duty, "为中小企业申请商标注册或者国内外专利提供指导和服务，依法保护中小企业的知识产权"⟩
theorem rule_fd08311c2ccb_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_fd08311c2ccb_25 s allSeen xs = positive check_fd08311c2ccb_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fd08311c2ccb_25 x) ∧
    (review check_fd08311c2ccb_25 s allSeen xs = negative check_fd08311c2ccb_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fd08311c2ccb_25 xs = .no) :=
  ⟨positive_iff check_fd08311c2ccb_25 s allSeen xs, negative_iff check_fd08311c2ccb_25 s allSeen xs⟩
example : tests check_fd08311c2ccb_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四十三条（节选）　本市居民应当正确处理矛盾纠纷，依法理性表达诉求和维护权益。
义务履行逐份记录核对
-/
def check_11b3d906f18f_43 : Rule :=
  ⟨"本市居民", .duty, "正确处理矛盾纠纷，依法理性表达诉求和维护权益"⟩
theorem rule_11b3d906f18f_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_11b3d906f18f_43 s allSeen xs = positive check_11b3d906f18f_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_11b3d906f18f_43 x) ∧
    (review check_11b3d906f18f_43 s allSeen xs = negative check_11b3d906f18f_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_11b3d906f18f_43 xs = .no) :=
  ⟨positive_iff check_11b3d906f18f_43 s allSeen xs, negative_iff check_11b3d906f18f_43 s allSeen xs⟩
example : tests check_11b3d906f18f_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十二条（节选）　公共文化设施管理单位应当利用信息化、数字化等技术手段，加强数字图书馆、数字博物馆、数字文化馆等建设，为公众提供丰富、便捷、高效的数字文化产品和服务。
义务履行逐份记录核对
-/
def check_41fc1e2ce7db_32 : Rule :=
  ⟨"公共文化设施管理单位", .duty, "利用信息化、数字化等技术手段，加强数字图书馆、数字博物馆、数字文化馆等建设，为公众提供丰富、便捷、高效的数字文化产品和服务"⟩
theorem rule_41fc1e2ce7db_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_41fc1e2ce7db_32 s allSeen xs = positive check_41fc1e2ce7db_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_41fc1e2ce7db_32 x) ∧
    (review check_41fc1e2ce7db_32 s allSeen xs = negative check_41fc1e2ce7db_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_41fc1e2ce7db_32 xs = .no) :=
  ⟨positive_iff check_41fc1e2ce7db_32 s allSeen xs, negative_iff check_41fc1e2ce7db_32 s allSeen xs⟩
example : tests check_41fc1e2ce7db_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第五十条（节选）　文化主管部门和其他有关部门应当引导、扶持、规范民间文艺团队健康发展，为参与公共文化服务活动的民间文艺团队提供排练场地、业务指导、艺术培训、信息咨询等支持。
义务履行逐份记录核对
-/
def check_41fc1e2ce7db_50 : Rule :=
  ⟨"文化主管部门和其他有关部门", .duty, "引导、扶持、规范民间文艺团队健康发展，为参与公共文化服务活动的民间文艺团队提供排练场地、业务指导、艺术培训、信息咨询等支持"⟩
theorem rule_41fc1e2ce7db_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_41fc1e2ce7db_50 s allSeen xs = positive check_41fc1e2ce7db_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_41fc1e2ce7db_50 x) ∧
    (review check_41fc1e2ce7db_50 s allSeen xs = negative check_41fc1e2ce7db_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_41fc1e2ce7db_50 xs = .no) :=
  ⟨positive_iff check_41fc1e2ce7db_50 s allSeen xs, negative_iff check_41fc1e2ce7db_50 s allSeen xs⟩
example : tests check_41fc1e2ce7db_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第十二条（节选）　商务楼宇的所有者或者管理者以及居民住宅小区的物业企业应当为公共电信基础设施的运营者使用商务楼宇和居民住宅小区内的电信管线等电信设施提供平等的接入和使用条件。
义务履行逐份记录核对
-/
def check_ee90328799ee_12 : Rule :=
  ⟨"商务楼宇的所有者或者管理者以及居民住宅小区的物业企业", .duty, "为公共电信基础设施的运营者使用商务楼宇和居民住宅小区内的电信管线等电信设施提供平等的接入和使用条件"⟩
theorem rule_ee90328799ee_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_ee90328799ee_12 s allSeen xs = positive check_ee90328799ee_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ee90328799ee_12 x) ∧
    (review check_ee90328799ee_12 s allSeen xs = negative check_ee90328799ee_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ee90328799ee_12 xs = .no) :=
  ⟨positive_iff check_ee90328799ee_12 s allSeen xs, negative_iff check_ee90328799ee_12 s allSeen xs⟩
example : tests check_ee90328799ee_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第十三条（节选）　村集体经济组织可以组织农民以土地承包经营权为主要出资方式，设立农民专业合作社，实行农业集约化、规模化生产经营。
可选行为逐份记录核对
-/
def check_d0155772349b_13 : Rule :=
  ⟨"村集体经济组织", .permission, "组织农民以土地承包经营权为主要出资方式，设立农民专业合作社，实行农业集约化、规模化生产经营"⟩
theorem rule_d0155772349b_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_d0155772349b_13 s allSeen xs = positive check_d0155772349b_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d0155772349b_13 x) ∧
    (review check_d0155772349b_13 s allSeen xs = negative check_d0155772349b_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d0155772349b_13 xs = .no) :=
  ⟨positive_iff check_d0155772349b_13 s allSeen xs, negative_iff check_d0155772349b_13 s allSeen xs⟩
example : tests check_d0155772349b_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第十九条（节选）　农业行政管理部门应当对农民专业合作社负责人、财会人员和辅导员定期免费进行相关法律、法规、政策和经营管理知识等培训。
义务履行逐份记录核对
-/
def check_d0155772349b_19 : Rule :=
  ⟨"农业行政管理部门", .duty, "对农民专业合作社负责人、财会人员和辅导员定期免费进行相关法律、法规、政策和经营管理知识等培训"⟩
theorem rule_d0155772349b_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_d0155772349b_19 s allSeen xs = positive check_d0155772349b_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d0155772349b_19 x) ∧
    (review check_d0155772349b_19 s allSeen xs = negative check_d0155772349b_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d0155772349b_19 xs = .no) :=
  ⟨positive_iff check_d0155772349b_19 s allSeen xs, negative_iff check_d0155772349b_19 s allSeen xs⟩
example : tests check_d0155772349b_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第十四条（节选）　机关、人民团体、企业事业单位、居民组织或者村民组织应当主动与有关选举机构联系有关选举事宜，设专人配合选举机构做好有关工作。
义务履行逐份记录核对
-/
def check_6c08b68ed8d9_14 : Rule :=
  ⟨"机关、人民团体、企业事业单位、居民组织或者村民组织", .duty, "主动与有关选举机构联系有关选举事宜，设专人配合选举机构做好有关工作"⟩
theorem rule_6c08b68ed8d9_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_6c08b68ed8d9_14 s allSeen xs = positive check_6c08b68ed8d9_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6c08b68ed8d9_14 x) ∧
    (review check_6c08b68ed8d9_14 s allSeen xs = negative check_6c08b68ed8d9_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6c08b68ed8d9_14 xs = .no) :=
  ⟨positive_iff check_6c08b68ed8d9_14 s allSeen xs, negative_iff check_6c08b68ed8d9_14 s allSeen xs⟩
example : tests check_6c08b68ed8d9_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第二十六条（节选）　房地产行政管理部门应当对历史风貌建筑的修缮、保养予以督促和指导。
义务履行逐份记录核对
-/
def check_69180cb24895_26 : Rule :=
  ⟨"房地产行政管理部门", .duty, "对历史风貌建筑的修缮、保养予以督促和指导"⟩
theorem rule_69180cb24895_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_69180cb24895_26 s allSeen xs = positive check_69180cb24895_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_69180cb24895_26 x) ∧
    (review check_69180cb24895_26 s allSeen xs = negative check_69180cb24895_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_69180cb24895_26 xs = .no) :=
  ⟨positive_iff check_69180cb24895_26 s allSeen xs, negative_iff check_69180cb24895_26 s allSeen xs⟩
example : tests check_69180cb24895_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第十六条（节选）　入网餐饮服务经营者应当在餐品浏览页面标注餐品份量、规格、建议用餐人数等信息。
义务履行逐份记录核对
-/
def check_6a6e1f1f0643_16 : Rule :=
  ⟨"入网餐饮服务经营者", .duty, "在餐品浏览页面标注餐品份量、规格、建议用餐人数等信息"⟩
theorem rule_6a6e1f1f0643_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_6a6e1f1f0643_16 s allSeen xs = positive check_6a6e1f1f0643_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6a6e1f1f0643_16 x) ∧
    (review check_6a6e1f1f0643_16 s allSeen xs = negative check_6a6e1f1f0643_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6a6e1f1f0643_16 xs = .no) :=
  ⟨positive_iff check_6a6e1f1f0643_16 s allSeen xs, negative_iff check_6a6e1f1f0643_16 s allSeen xs⟩
example : tests check_6a6e1f1f0643_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十六条（节选）　任何单位和个人有权对食品浪费行为进行劝阻，或者向有关部门投诉举报。
权利行使逐份记录核对
-/
def check_6a6e1f1f0643_26 : Rule :=
  ⟨"任何单位和个人", .right, "对食品浪费行为进行劝阻，或者向有关部门投诉举报"⟩
theorem rule_6a6e1f1f0643_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_6a6e1f1f0643_26 s allSeen xs = positive check_6a6e1f1f0643_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6a6e1f1f0643_26 x) ∧
    (review check_6a6e1f1f0643_26 s allSeen xs = negative check_6a6e1f1f0643_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6a6e1f1f0643_26 xs = .no) :=
  ⟨positive_iff check_6a6e1f1f0643_26 s allSeen xs, negative_iff check_6a6e1f1f0643_26 s allSeen xs⟩
example : tests check_6a6e1f1f0643_26 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第十三条（节选）　学校应当在容易发生人员拥挤的通道、场所，设置疏导标志，合理安排疏散时间和通行顺序；
义务履行逐份记录核对
-/
def check_3812ede41d41_13 : Rule :=
  ⟨"学校", .duty, "在容易发生人员拥挤的通道、场所，设置疏导标志，合理安排疏散时间和通行顺序"⟩
theorem rule_3812ede41d41_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_3812ede41d41_13 s allSeen xs = positive check_3812ede41d41_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3812ede41d41_13 x) ∧
    (review check_3812ede41d41_13 s allSeen xs = negative check_3812ede41d41_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3812ede41d41_13 xs = .no) :=
  ⟨positive_iff check_3812ede41d41_13 s allSeen xs, negative_iff check_3812ede41d41_13 s allSeen xs⟩
example : tests check_3812ede41d41_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三十四条（节选）　区、县教育行政部门应当均衡配置本行政区域内学校的师资力量，配齐各科教师，在岗位设置、骨干教师配备等方面向农村地区学校和相对薄弱学校倾斜。
义务履行逐份记录核对
-/
def check_a5d0d9d206bc_34 : Rule :=
  ⟨"区、县教育行政部门", .duty, "均衡配置本行政区域内学校的师资力量，配齐各科教师，在岗位设置、骨干教师配备等方面向农村地区学校和相对薄弱学校倾斜"⟩
theorem rule_a5d0d9d206bc_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_a5d0d9d206bc_34 s allSeen xs = positive check_a5d0d9d206bc_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a5d0d9d206bc_34 x) ∧
    (review check_a5d0d9d206bc_34 s allSeen xs = negative check_a5d0d9d206bc_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a5d0d9d206bc_34 xs = .no) :=
  ⟨positive_iff check_a5d0d9d206bc_34 s allSeen xs, negative_iff check_a5d0d9d206bc_34 s allSeen xs⟩
example : tests check_a5d0d9d206bc_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四条（节选）　本市各级人民代表大会代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_05ecc0f8c64e_4 : Rule :=
  ⟨"本市各级人民代表大会代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_05ecc0f8c64e_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_05ecc0f8c64e_4 s allSeen xs = positive check_05ecc0f8c64e_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_05ecc0f8c64e_4 x) ∧
    (review check_05ecc0f8c64e_4 s allSeen xs = negative check_05ecc0f8c64e_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_05ecc0f8c64e_4 xs = .no) :=
  ⟨positive_iff check_05ecc0f8c64e_4 s allSeen xs, negative_iff check_05ecc0f8c64e_4 s allSeen xs⟩
example : tests check_05ecc0f8c64e_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第十六条（节选）　村民委员会和村集体经济组织应当推动、帮助村农业技术推广服务组织、农业科技示范户和农民技术人员开展工作。
义务履行逐份记录核对
-/
def check_dbe5e9489fa4_16 : Rule :=
  ⟨"村民委员会和村集体经济组织", .duty, "推动、帮助村农业技术推广服务组织、农业科技示范户和农民技术人员开展工作"⟩
theorem rule_dbe5e9489fa4_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_dbe5e9489fa4_16 s allSeen xs = positive check_dbe5e9489fa4_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dbe5e9489fa4_16 x) ∧
    (review check_dbe5e9489fa4_16 s allSeen xs = negative check_dbe5e9489fa4_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dbe5e9489fa4_16 xs = .no) :=
  ⟨positive_iff check_dbe5e9489fa4_16 s allSeen xs, negative_iff check_dbe5e9489fa4_16 s allSeen xs⟩
example : tests check_dbe5e9489fa4_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十条（节选）　各级国家农业技术推广机构应当利用试验示范基地，通过现场会、科技示范户应用示范带动等多种形式，促进农业新品种、新技术、新装备的普及应用。
义务履行逐份记录核对
-/
def check_dbe5e9489fa4_20 : Rule :=
  ⟨"各级国家农业技术推广机构", .duty, "利用试验示范基地，通过现场会、科技示范户应用示范带动等多种形式，促进农业新品种、新技术、新装备的普及应用"⟩
theorem rule_dbe5e9489fa4_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_dbe5e9489fa4_20 s allSeen xs = positive check_dbe5e9489fa4_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dbe5e9489fa4_20 x) ∧
    (review check_dbe5e9489fa4_20 s allSeen xs = negative check_dbe5e9489fa4_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dbe5e9489fa4_20 xs = .no) :=
  ⟨positive_iff check_dbe5e9489fa4_20 s allSeen xs, negative_iff check_dbe5e9489fa4_20 s allSeen xs⟩
example : tests check_dbe5e9489fa4_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十三条（节选）　市和区农业技术推广部门及国家农业技术推广机构应当有计划地组织农业技术推广人员的技术培训。
义务履行逐份记录核对
-/
def check_dbe5e9489fa4_33 : Rule :=
  ⟨"市和区农业技术推广部门及国家农业技术推广机构", .duty, "有计划地组织农业技术推广人员的技术培训"⟩
theorem rule_dbe5e9489fa4_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_dbe5e9489fa4_33 s allSeen xs = positive check_dbe5e9489fa4_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dbe5e9489fa4_33 x) ∧
    (review check_dbe5e9489fa4_33 s allSeen xs = negative check_dbe5e9489fa4_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dbe5e9489fa4_33 xs = .no) :=
  ⟨positive_iff check_dbe5e9489fa4_33 s allSeen xs, negative_iff check_dbe5e9489fa4_33 s allSeen xs⟩
example : tests check_dbe5e9489fa4_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第十七条（节选）　广播、电影、电视、报刊等新闻单位应当报道老年事业的成就，反映老年人的生活，进行维护老年人合法权益的法制宣传。
义务履行逐份记录核对
-/
def check_cfb3ec064d78_17 : Rule :=
  ⟨"广播、电影、电视、报刊等新闻单位", .duty, "报道老年事业的成就，反映老年人的生活，进行维护老年人合法权益的法制宣传"⟩
theorem rule_cfb3ec064d78_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_cfb3ec064d78_17 s allSeen xs = positive check_cfb3ec064d78_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cfb3ec064d78_17 x) ∧
    (review check_cfb3ec064d78_17 s allSeen xs = negative check_cfb3ec064d78_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cfb3ec064d78_17 xs = .no) :=
  ⟨positive_iff check_cfb3ec064d78_17 s allSeen xs, negative_iff check_cfb3ec064d78_17 s allSeen xs⟩
example : tests check_cfb3ec064d78_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十二条（节选）　父母或者其他监护人应当树立家庭是第一个课堂、家长是第一任老师的责任意识，承担对未成年人实施家庭教育的主体责任，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯。
义务履行逐份记录核对
-/
def check_c3fd5a83cc88_12 : Rule :=
  ⟨"父母或者其他监护人", .duty, "树立家庭是第一个课堂、家长是第一任老师的责任意识，承担对未成年人实施家庭教育的主体责任，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯"⟩
theorem rule_c3fd5a83cc88_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_c3fd5a83cc88_12 s allSeen xs = positive check_c3fd5a83cc88_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c3fd5a83cc88_12 x) ∧
    (review check_c3fd5a83cc88_12 s allSeen xs = negative check_c3fd5a83cc88_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c3fd5a83cc88_12 xs = .no) :=
  ⟨positive_iff check_c3fd5a83cc88_12 s allSeen xs, negative_iff check_c3fd5a83cc88_12 s allSeen xs⟩
example : tests check_c3fd5a83cc88_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十一条（节选）　学校应当关注未成年人思想动态和心理状况，适时开展有针对性的心理健康教育；
义务履行逐份记录核对
-/
def check_c3fd5a83cc88_31 : Rule :=
  ⟨"学校", .duty, "关注未成年人思想动态和心理状况，适时开展有针对性的心理健康教育"⟩
theorem rule_c3fd5a83cc88_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_c3fd5a83cc88_31 s allSeen xs = positive check_c3fd5a83cc88_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c3fd5a83cc88_31 x) ∧
    (review check_c3fd5a83cc88_31 s allSeen xs = negative check_c3fd5a83cc88_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c3fd5a83cc88_31 xs = .no) :=
  ⟨positive_iff check_c3fd5a83cc88_31 s allSeen xs, negative_iff check_c3fd5a83cc88_31 s allSeen xs⟩
example : tests check_c3fd5a83cc88_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第七条（节选）　市场监督管理部门应当为市场主体提供登记咨询、引导、协助办理等服务。
义务履行逐份记录核对
-/
def check_7ca75783b055_7 : Rule :=
  ⟨"市场监督管理部门", .duty, "为市场主体提供登记咨询、引导、协助办理等服务"⟩
theorem rule_7ca75783b055_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_7ca75783b055_7 s allSeen xs = positive check_7ca75783b055_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7ca75783b055_7 x) ∧
    (review check_7ca75783b055_7 s allSeen xs = negative check_7ca75783b055_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7ca75783b055_7 xs = .no) :=
  ⟨positive_iff check_7ca75783b055_7 s allSeen xs, negative_iff check_7ca75783b055_7 s allSeen xs⟩
example : tests check_7ca75783b055_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十六条（节选）　工会、共青团、妇联、残联等人民团体应当结合各自职责和工作特点，通过多种方式做好平安建设相关工作，依法维护职工、未成年人、妇女、残疾人等的合法权益。
义务履行逐份记录核对
-/
def check_28bde0b0a6f8_16 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体", .duty, "结合各自职责和工作特点，通过多种方式做好平安建设相关工作，依法维护职工、未成年人、妇女、残疾人等的合法权益"⟩
theorem rule_28bde0b0a6f8_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_28bde0b0a6f8_16 s allSeen xs = positive check_28bde0b0a6f8_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_28bde0b0a6f8_16 x) ∧
    (review check_28bde0b0a6f8_16 s allSeen xs = negative check_28bde0b0a6f8_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_28bde0b0a6f8_16 xs = .no) :=
  ⟨positive_iff check_28bde0b0a6f8_16 s allSeen xs, negative_iff check_28bde0b0a6f8_16 s allSeen xs⟩
example : tests check_28bde0b0a6f8_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第三十八条（节选）　施工起重机械和整体提升脚手架、模板等自升式架设设施安装单位，应当一并负责其调试、附着、顶升、下降和拆卸。
义务履行逐份记录核对
-/
def check_a0e88c5e36be_38 : Rule :=
  ⟨"施工起重机械和整体提升脚手架、模板等自升式架设设施安装单位", .duty, "一并负责其调试、附着、顶升、下降和拆卸"⟩
theorem rule_a0e88c5e36be_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_a0e88c5e36be_38 s allSeen xs = positive check_a0e88c5e36be_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a0e88c5e36be_38 x) ∧
    (review check_a0e88c5e36be_38 s allSeen xs = negative check_a0e88c5e36be_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a0e88c5e36be_38 xs = .no) :=
  ⟨positive_iff check_a0e88c5e36be_38 s allSeen xs, negative_iff check_a0e88c5e36be_38 s allSeen xs⟩
example : tests check_a0e88c5e36be_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第七条（节选）　工会、共青团、妇联等人民团体应当在各自的工作范围内做好相应的志愿服务工作。
义务履行逐份记录核对
-/
def check_b53dc4842997_7 : Rule :=
  ⟨"工会、共青团、妇联等人民团体", .duty, "在各自的工作范围内做好相应的志愿服务工作"⟩
theorem rule_b53dc4842997_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_b53dc4842997_7 s allSeen xs = positive check_b53dc4842997_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b53dc4842997_7 x) ∧
    (review check_b53dc4842997_7 s allSeen xs = negative check_b53dc4842997_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b53dc4842997_7 xs = .no) :=
  ⟨positive_iff check_b53dc4842997_7 s allSeen xs, negative_iff check_b53dc4842997_7 s allSeen xs⟩
example : tests check_b53dc4842997_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第二十一条（节选）　房屋所有人应当委托房屋安全鉴定机构对超过设计使用年限的房屋进行鉴定。
义务履行逐份记录核对
-/
def check_e762b438bbcc_21 : Rule :=
  ⟨"房屋所有人", .duty, "委托房屋安全鉴定机构对超过设计使用年限的房屋进行鉴定"⟩
theorem rule_e762b438bbcc_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_e762b438bbcc_21 s allSeen xs = positive check_e762b438bbcc_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e762b438bbcc_21 x) ∧
    (review check_e762b438bbcc_21 s allSeen xs = negative check_e762b438bbcc_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e762b438bbcc_21 xs = .no) :=
  ⟨positive_iff check_e762b438bbcc_21 s allSeen xs, negative_iff check_e762b438bbcc_21 s allSeen xs⟩
example : tests check_e762b438bbcc_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第五十一条（节选）　文化和旅游部门应当加强与政务服务便民热线的工作衔接，及时接收办理政务服务便民热线转办的涉及旅游领域的咨询、求助、意见建议和举报、投诉等各类诉求。
义务履行逐份记录核对
-/
def check_5945dc7423fb_51 : Rule :=
  ⟨"文化和旅游部门", .duty, "加强与政务服务便民热线的工作衔接，及时接收办理政务服务便民热线转办的涉及旅游领域的咨询、求助、意见建议和举报、投诉等各类诉求"⟩
theorem rule_5945dc7423fb_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_5945dc7423fb_51 s allSeen xs = positive check_5945dc7423fb_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5945dc7423fb_51 x) ∧
    (review check_5945dc7423fb_51 s allSeen xs = negative check_5945dc7423fb_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5945dc7423fb_51 xs = .no) :=
  ⟨positive_iff check_5945dc7423fb_51 s allSeen xs, negative_iff check_5945dc7423fb_51 s allSeen xs⟩
example : tests check_5945dc7423fb_51 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十四条（节选）　机关、团体、企业事业单位和其他组织应当重点加强与先进制造研发、国际航运、金融创新、科技创新、民生保障、政务服务、文化传承等相关的档案的收集、整理和归档。
义务履行逐份记录核对
-/
def check_a01d2347a516_24 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", .duty, "重点加强与先进制造研发、国际航运、金融创新、科技创新、民生保障、政务服务、文化传承等相关的档案的收集、整理和归档"⟩
theorem rule_a01d2347a516_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_a01d2347a516_24 s allSeen xs = positive check_a01d2347a516_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a01d2347a516_24 x) ∧
    (review check_a01d2347a516_24 s allSeen xs = negative check_a01d2347a516_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a01d2347a516_24 xs = .no) :=
  ⟨positive_iff check_a01d2347a516_24 s allSeen xs, negative_iff check_a01d2347a516_24 s allSeen xs⟩
example : tests check_a01d2347a516_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第三十二条（节选）　县级以上人民政府教育督导机构，应当对同级人民政府有关部门、下级人民政府及其有关部门履行民办教育工作职责的情况和民办学校的办学情况进行督导，督导结果依照有关规定向社会公布。
义务履行逐份记录核对
-/
def check_34d0618c519f_32 : Rule :=
  ⟨"县级以上人民政府教育督导机构", .duty, "对同级人民政府有关部门、下级人民政府及其有关部门履行民办教育工作职责的情况和民办学校的办学情况进行督导，督导结果依照有关规定向社会公布"⟩
theorem rule_34d0618c519f_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_34d0618c519f_32 s allSeen xs = positive check_34d0618c519f_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_34d0618c519f_32 x) ∧
    (review check_34d0618c519f_32 s allSeen xs = negative check_34d0618c519f_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_34d0618c519f_32 xs = .no) :=
  ⟨positive_iff check_34d0618c519f_32 s allSeen xs, negative_iff check_34d0618c519f_32 s allSeen xs⟩
example : tests check_34d0618c519f_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第三十二条（节选）　饮食服务、单位食堂等厨余垃圾产生单位应当单独收集厨余垃圾，就地处理或者委托具备资质条件的生活垃圾收集、运输、处理单位进行集中处理；
义务履行逐份记录核对
-/
def check_97e8557f0368_32 : Rule :=
  ⟨"饮食服务、单位食堂等厨余垃圾产生单位", .duty, "单独收集厨余垃圾，就地处理或者委托具备资质条件的生活垃圾收集、运输、处理单位进行集中处理"⟩
theorem rule_97e8557f0368_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_97e8557f0368_32 s allSeen xs = positive check_97e8557f0368_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97e8557f0368_32 x) ∧
    (review check_97e8557f0368_32 s allSeen xs = negative check_97e8557f0368_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97e8557f0368_32 xs = .no) :=
  ⟨positive_iff check_97e8557f0368_32 s allSeen xs, negative_iff check_97e8557f0368_32 s allSeen xs⟩
example : tests check_97e8557f0368_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第四十八条（节选）　市和区人民政府及其相关部门、乡镇人民政府、街道办事处应当支持、鼓励志愿服务组织和志愿者开展生活垃圾源头减量和分类投放的宣传、引导、示范等活动。
义务履行逐份记录核对
-/
def check_97e8557f0368_48 : Rule :=
  ⟨"市和区人民政府及其相关部门、乡镇人民政府、街道办事处", .duty, "支持、鼓励志愿服务组织和志愿者开展生活垃圾源头减量和分类投放的宣传、引导、示范等活动"⟩
theorem rule_97e8557f0368_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_97e8557f0368_48 s allSeen xs = positive check_97e8557f0368_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97e8557f0368_48 x) ∧
    (review check_97e8557f0368_48 s allSeen xs = negative check_97e8557f0368_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97e8557f0368_48 xs = .no) :=
  ⟨positive_iff check_97e8557f0368_48 s allSeen xs, negative_iff check_97e8557f0368_48 s allSeen xs⟩
example : tests check_97e8557f0368_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第四十九条（节选）　市容环卫、再生资源回收、物业管理、餐饮、旅游、住宿、家政服务、商业零售等相关行业协会，应当将生活垃圾分类与减量等要求纳入行业自律规范，开展相关行业培训和评价，共同推进生活垃圾管理工作。
义务履行逐份记录核对
-/
def check_97e8557f0368_49 : Rule :=
  ⟨"市容环卫、再生资源回收、物业管理、餐饮、旅游、住宿、家政服务、商业零售等相关行业协会", .duty, "将生活垃圾分类与减量等要求纳入行业自律规范，开展相关行业培训和评价，共同推进生活垃圾管理工作"⟩
theorem rule_97e8557f0368_49 (s allSeen : Fact) (xs : List Entry) :
    (review check_97e8557f0368_49 s allSeen xs = positive check_97e8557f0368_49.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97e8557f0368_49 x) ∧
    (review check_97e8557f0368_49 s allSeen xs = negative check_97e8557f0368_49.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97e8557f0368_49 xs = .no) :=
  ⟨positive_iff check_97e8557f0368_49 s allSeen xs, negative_iff check_97e8557f0368_49 s allSeen xs⟩
example : tests check_97e8557f0368_49 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第五十七条（节选）　企业事业单位、社会团体以及其他组织应当在生产经营、财务管理和劳动用工管理等环节中加强自身社会信用建设，遵守行业信用规约和职业道德准则，改善商务信用环境。
义务履行逐份记录核对
-/
def check_3f085cebdfae_57 : Rule :=
  ⟨"企业事业单位、社会团体以及其他组织", .duty, "在生产经营、财务管理和劳动用工管理等环节中加强自身社会信用建设，遵守行业信用规约和职业道德准则，改善商务信用环境"⟩
theorem rule_3f085cebdfae_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_3f085cebdfae_57 s allSeen xs = positive check_3f085cebdfae_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3f085cebdfae_57 x) ∧
    (review check_3f085cebdfae_57 s allSeen xs = negative check_3f085cebdfae_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3f085cebdfae_57 xs = .no) :=
  ⟨positive_iff check_3f085cebdfae_57 s allSeen xs, negative_iff check_3f085cebdfae_57 s allSeen xs⟩
example : tests check_3f085cebdfae_57 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第十一条（节选）　学校及其他教育机构应当坚持理论联系实际，注重培养受教育者的独立思考能力、实践能力、创新能力和批判性思维，以及追求真理、崇尚创新、实事求是的科学精神。
义务履行逐份记录核对
-/
def check_31d3ab42cd18_11 : Rule :=
  ⟨"学校及其他教育机构", .duty, "坚持理论联系实际，注重培养受教育者的独立思考能力、实践能力、创新能力和批判性思维，以及追求真理、崇尚创新、实事求是的科学精神"⟩
theorem rule_31d3ab42cd18_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_31d3ab42cd18_11 s allSeen xs = positive check_31d3ab42cd18_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_31d3ab42cd18_11 x) ∧
    (review check_31d3ab42cd18_11 s allSeen xs = negative check_31d3ab42cd18_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_31d3ab42cd18_11 xs = .no) :=
  ⟨positive_iff check_31d3ab42cd18_11 s allSeen xs, negative_iff check_31d3ab42cd18_11 s allSeen xs⟩
example : tests check_31d3ab42cd18_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第五条（节选）　各级人民政府及其所属部门和企业事业组织，应当有计划地加强统计信息处理、传输技术和数据库体系的现代化建设。
义务履行逐份记录核对
-/
def check_4f213ae6c14b_5 : Rule :=
  ⟨"各级人民政府及其所属部门和企业事业组织", .duty, "有计划地加强统计信息处理、传输技术和数据库体系的现代化建设"⟩
theorem rule_4f213ae6c14b_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_4f213ae6c14b_5 s allSeen xs = positive check_4f213ae6c14b_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4f213ae6c14b_5 x) ∧
    (review check_4f213ae6c14b_5 s allSeen xs = negative check_4f213ae6c14b_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4f213ae6c14b_5 xs = .no) :=
  ⟨positive_iff check_4f213ae6c14b_5 s allSeen xs, negative_iff check_4f213ae6c14b_5 s allSeen xs⟩
example : tests check_4f213ae6c14b_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第十五条（节选）　行业主管部门应当根据人才需求预测结果，结合实际发布本行业实习与学徒岗位需求信息，引导企业根据自身条件设立相应的岗位。
义务履行逐份记录核对
-/
def check_d81165adba48_15 : Rule :=
  ⟨"行业主管部门", .duty, "根据人才需求预测结果，结合实际发布本行业实习与学徒岗位需求信息，引导企业根据自身条件设立相应的岗位"⟩
theorem rule_d81165adba48_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_d81165adba48_15 s allSeen xs = positive check_d81165adba48_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d81165adba48_15 x) ∧
    (review check_d81165adba48_15 s allSeen xs = negative check_d81165adba48_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d81165adba48_15 xs = .no) :=
  ⟨positive_iff check_d81165adba48_15 s allSeen xs, negative_iff check_d81165adba48_15 s allSeen xs⟩
example : tests check_d81165adba48_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第二十五条（节选）　肥料经营者应当掌握肥料基本知识，并依据肥料产品说明书向肥料购买者介绍肥料的性能、使用条件和方法以及其他注意事项，并向购买者出具销售凭证。
义务履行逐份记录核对
-/
def check_f226822ee1b4_25 : Rule :=
  ⟨"肥料经营者", .duty, "掌握肥料基本知识，并依据肥料产品说明书向肥料购买者介绍肥料的性能、使用条件和方法以及其他注意事项，并向购买者出具销售凭证"⟩
theorem rule_f226822ee1b4_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_f226822ee1b4_25 s allSeen xs = positive check_f226822ee1b4_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f226822ee1b4_25 x) ∧
    (review check_f226822ee1b4_25 s allSeen xs = negative check_f226822ee1b4_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f226822ee1b4_25 xs = .no) :=
  ⟨positive_iff check_f226822ee1b4_25 s allSeen xs, negative_iff check_f226822ee1b4_25 s allSeen xs⟩
example : tests check_f226822ee1b4_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第十三条（节选）　本市法定计量检定机构的计量检定人员，必须经考核合格。
义务履行逐份记录核对
-/
def check_7a93d9ae69e7_13 : Rule :=
  ⟨"本市法定计量检定机构的计量检定人员", .duty, "经考核合格"⟩
theorem rule_7a93d9ae69e7_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_7a93d9ae69e7_13 s allSeen xs = positive check_7a93d9ae69e7_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7a93d9ae69e7_13 x) ∧
    (review check_7a93d9ae69e7_13 s allSeen xs = negative check_7a93d9ae69e7_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7a93d9ae69e7_13 xs = .no) :=
  ⟨positive_iff check_7a93d9ae69e7_13 s allSeen xs, negative_iff check_7a93d9ae69e7_13 s allSeen xs⟩
example : tests check_7a93d9ae69e7_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十条（节选）　市、区人大常委会和乡镇人民代表大会应当在每年六月至九月，听取和审议本级人民政府关于本年度上一阶段预算执行情况的报告。
义务履行逐份记录核对
-/
def check_83d7a4b95db2_20 : Rule :=
  ⟨"市、区人大常委会和乡镇人民代表大会", .duty, "在每年六月至九月，听取和审议本级人民政府关于本年度上一阶段预算执行情况的报告"⟩
theorem rule_83d7a4b95db2_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_83d7a4b95db2_20 s allSeen xs = positive check_83d7a4b95db2_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_83d7a4b95db2_20 x) ∧
    (review check_83d7a4b95db2_20 s allSeen xs = negative check_83d7a4b95db2_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_83d7a4b95db2_20 xs = .no) :=
  ⟨positive_iff check_83d7a4b95db2_20 s allSeen xs, negative_iff check_83d7a4b95db2_20 s allSeen xs⟩
example : tests check_83d7a4b95db2_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第十八条（节选）　教师应当树立良好的师德师风，发挥教师在理想信念、道德情操、行为规范等方面的引领示范作用，引导学生形成健康向上的良好心态。
义务履行逐份记录核对
-/
def check_7c815777aa26_18 : Rule :=
  ⟨"教师", .duty, "树立良好的师德师风，发挥教师在理想信念、道德情操、行为规范等方面的引领示范作用，引导学生形成健康向上的良好心态"⟩
theorem rule_7c815777aa26_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_7c815777aa26_18 s allSeen xs = positive check_7c815777aa26_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7c815777aa26_18 x) ∧
    (review check_7c815777aa26_18 s allSeen xs = negative check_7c815777aa26_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7c815777aa26_18 xs = .no) :=
  ⟨positive_iff check_7c815777aa26_18 s allSeen xs, negative_iff check_7c815777aa26_18 s allSeen xs⟩
example : tests check_7c815777aa26_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第十八条（节选）　园区内初审合格的高新技术企业可以先行享受本条例规定的优惠待遇。
可选行为逐份记录核对
-/
def check_680d457bf860_18 : Rule :=
  ⟨"园区内初审合格的高新技术企业", .permission, "先行享受本条例规定的优惠待遇"⟩
theorem rule_680d457bf860_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_680d457bf860_18 s allSeen xs = positive check_680d457bf860_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_680d457bf860_18 x) ∧
    (review check_680d457bf860_18 s allSeen xs = negative check_680d457bf860_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_680d457bf860_18 xs = .no) :=
  ⟨positive_iff check_680d457bf860_18 s allSeen xs, negative_iff check_680d457bf860_18 s allSeen xs⟩
example : tests check_680d457bf860_18 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二十六条（节选）　市交通运输主管部门、市港航管理部门和其他有关部门应当采取措施，在行政许可、信息发布等方面，为港口经营人、航运服务企业以及其他相关单位和个人提供高效、便捷的服务。
义务履行逐份记录核对
-/
def check_82fe368a224f_26 : Rule :=
  ⟨"市交通运输主管部门、市港航管理部门和其他有关部门", .duty, "采取措施，在行政许可、信息发布等方面，为港口经营人、航运服务企业以及其他相关单位和个人提供高效、便捷的服务"⟩
theorem rule_82fe368a224f_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_82fe368a224f_26 s allSeen xs = positive check_82fe368a224f_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_82fe368a224f_26 x) ∧
    (review check_82fe368a224f_26 s allSeen xs = negative check_82fe368a224f_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_82fe368a224f_26 xs = .no) :=
  ⟨positive_iff check_82fe368a224f_26 s allSeen xs, negative_iff check_82fe368a224f_26 s allSeen xs⟩
example : tests check_82fe368a224f_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
