import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第八条（节选）　中小企业应当依法经营，完善法人治理结构，遵守劳动用工、安全生产、职业卫生、社会保障、资源环境、质量标准、知识产权、财政税收等方面的法律、法规，遵循诚信原则，不得损害劳动者合法权益和社会公共利益。
先义务后禁止分句核对
-/
def check_b953d58365b5_8 : Rule :=
  ⟨⟨"中小企业", .must, "依法经营，完善法人治理结构，遵守劳动用工、安全生产、职业卫生、社会保障、资源环境、质量标准、知识产权、财政税收等方面的法律、法规，遵循诚信原则"⟩, ⟨"中小企业", .mustNot, "损害劳动者合法权益和社会公共利益"⟩⟩
theorem rule_b953d58365b5_8 (e : Evidence) :
    review check_b953d58365b5_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b953d58365b5_8.first = .yes ∧ e.happened true check_b953d58365b5_8.first = desired .must) ∧
      (e.applies false check_b953d58365b5_8.second = .yes ∧ e.happened false check_b953d58365b5_8.second = desired .mustNot) :=
  both_iff check_b953d58365b5_8 e
example : tests check_b953d58365b5_8 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第五条（节选）　县级以上地方各级人民代表大会常务委员会应当为代表建议、批评和意见工作提供必要的条件；县级以上地方各级人民代表大会常务委员会代表工作机构应当为代表建议、批评和意见工作提供服务保障。
两项义务分句核对
-/
def check_69e05ddb7c53_5 : Rule :=
  ⟨⟨"县级以上地方各级人民代表大会常务委员会", .must, "为代表建议、批评和意见工作提供必要的条件"⟩, ⟨"县级以上地方各级人民代表大会常务委员会代表工作机构", .must, "为代表建议、批评和意见工作提供服务保障"⟩⟩
theorem rule_69e05ddb7c53_5 (e : Evidence) :
    review check_69e05ddb7c53_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_69e05ddb7c53_5.first = .yes ∧ e.happened true check_69e05ddb7c53_5.first = desired .must) ∧
      (e.applies false check_69e05ddb7c53_5.second = .yes ∧ e.happened false check_69e05ddb7c53_5.second = desired .must) :=
  both_iff check_69e05ddb7c53_5 e
example : tests check_69e05ddb7c53_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第六条（节选）　民政部门应当将登记情况告知负责审查的宗教事务部门。宗教事务部门应当将准予登记的情况，报上一级宗教事务部门备案。
两项义务分句核对
-/
def check_6d7e5fd787dc_6 : Rule :=
  ⟨⟨"民政部门", .must, "将登记情况告知负责审查的宗教事务部门"⟩, ⟨"宗教事务部门", .must, "将准予登记的情况，报上一级宗教事务部门备案"⟩⟩
theorem rule_6d7e5fd787dc_6 (e : Evidence) :
    review check_6d7e5fd787dc_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6d7e5fd787dc_6.first = .yes ∧ e.happened true check_6d7e5fd787dc_6.first = desired .must) ∧
      (e.applies false check_6d7e5fd787dc_6.second = .yes ∧ e.happened false check_6d7e5fd787dc_6.second = desired .must) :=
  both_iff check_6d7e5fd787dc_6 e
example : tests check_6d7e5fd787dc_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第二十一条（节选）　台湾同胞投资企业应当保障工会组织的正常活动。台湾同胞投资企业应当依法与职工签订劳动合同，保障职工合法权益。
两项义务分句核对
-/
def check_287fae14f6aa_21 : Rule :=
  ⟨⟨"台湾同胞投资企业", .must, "保障工会组织的正常活动"⟩, ⟨"台湾同胞投资企业", .must, "依法与职工签订劳动合同，保障职工合法权益"⟩⟩
theorem rule_287fae14f6aa_21 (e : Evidence) :
    review check_287fae14f6aa_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_287fae14f6aa_21.first = .yes ∧ e.happened true check_287fae14f6aa_21.first = desired .must) ∧
      (e.applies false check_287fae14f6aa_21.second = .yes ∧ e.happened false check_287fae14f6aa_21.second = desired .must) :=
  both_iff check_287fae14f6aa_21 e
example : tests check_287fae14f6aa_21 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第十四条（节选）　父母或者其他监护人应当接受学校的家庭教育指导，参加学校的家长学校、家长委员会等组织开展的家庭教育活动。父母或者其他监护人应当主动与学校以及相关教育机构沟通，了解未成年人的学习、生活情况，配合学校以及其他教育机构对未成年人进行教育。
两项义务分句核对
-/
def check_54b4d3be4eb1_14 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "接受学校的家庭教育指导，参加学校的家长学校、家长委员会等组织开展的家庭教育活动"⟩, ⟨"父母或者其他监护人", .must, "主动与学校以及相关教育机构沟通，了解未成年人的学习、生活情况，配合学校以及其他教育机构对未成年人进行教育"⟩⟩
theorem rule_54b4d3be4eb1_14 (e : Evidence) :
    review check_54b4d3be4eb1_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_54b4d3be4eb1_14.first = .yes ∧ e.happened true check_54b4d3be4eb1_14.first = desired .must) ∧
      (e.applies false check_54b4d3be4eb1_14.second = .yes ∧ e.happened false check_54b4d3be4eb1_14.second = desired .must) :=
  both_iff check_54b4d3be4eb1_14 e
example : tests check_54b4d3be4eb1_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第四条（节选）　旅游经营者应当依法经营，遵循自愿、平等、公平、诚信的原则，不得损害旅游者的合法权益。
先义务后禁止分句核对
-/
def check_eaf6eb99cbef_4 : Rule :=
  ⟨⟨"旅游经营者", .must, "依法经营，遵循自愿、平等、公平、诚信的原则"⟩, ⟨"旅游经营者", .mustNot, "损害旅游者的合法权益"⟩⟩
theorem rule_eaf6eb99cbef_4 (e : Evidence) :
    review check_eaf6eb99cbef_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_eaf6eb99cbef_4.first = .yes ∧ e.happened true check_eaf6eb99cbef_4.first = desired .must) ∧
      (e.applies false check_eaf6eb99cbef_4.second = .yes ∧ e.happened false check_eaf6eb99cbef_4.second = desired .mustNot) :=
  both_iff check_eaf6eb99cbef_4 e
example : tests check_eaf6eb99cbef_4 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第十条（节选）　国家机关、事业单位应当结合各自实际开展社会科学普及活动。工会、共青团、妇联等人民团体应当按照本地区社会科学普及规划和工作计划，根据工作对象的特点开展社会科学普及活动。
两项义务分句核对
-/
def check_3812f88f3c4d_10 : Rule :=
  ⟨⟨"国家机关、事业单位", .must, "结合各自实际开展社会科学普及活动"⟩, ⟨"工会、共青团、妇联等人民团体", .must, "按照本地区社会科学普及规划和工作计划，根据工作对象的特点开展社会科学普及活动"⟩⟩
theorem rule_3812f88f3c4d_10 (e : Evidence) :
    review check_3812f88f3c4d_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3812f88f3c4d_10.first = .yes ∧ e.happened true check_3812f88f3c4d_10.first = desired .must) ∧
      (e.applies false check_3812f88f3c4d_10.second = .yes ∧ e.happened false check_3812f88f3c4d_10.second = desired .must) :=
  both_iff check_3812f88f3c4d_10 e
example : tests check_3812f88f3c4d_10 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第十六条（节选）　税务机关、有关部门和单位应当加强税费法律、法规和政策的宣传普及，增强全社会依法纳税缴费意识。税务机关应当无偿为纳税人、缴费人提供税费咨询和办税缴费辅导，无偿组织税费申报、优惠政策等培训。
两项义务分句核对
-/
def check_10edd4804f41_16 : Rule :=
  ⟨⟨"税务机关、有关部门和单位", .must, "加强税费法律、法规和政策的宣传普及，增强全社会依法纳税缴费意识"⟩, ⟨"税务机关", .must, "无偿为纳税人、缴费人提供税费咨询和办税缴费辅导，无偿组织税费申报、优惠政策等培训"⟩⟩
theorem rule_10edd4804f41_16 (e : Evidence) :
    review check_10edd4804f41_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_10edd4804f41_16.first = .yes ∧ e.happened true check_10edd4804f41_16.first = desired .must) ∧
      (e.applies false check_10edd4804f41_16.second = .yes ∧ e.happened false check_10edd4804f41_16.second = desired .must) :=
  both_iff check_10edd4804f41_16 e
example : tests check_10edd4804f41_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
