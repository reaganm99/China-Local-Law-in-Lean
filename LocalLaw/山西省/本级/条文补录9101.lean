import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第四十五条（节选）　省人民政府可以根据本条例制定实施性规章。
可选行为逐份记录核对
-/
def check_e0cc60f4ad96_45 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施性规章"⟩
theorem rule_e0cc60f4ad96_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_e0cc60f4ad96_45 s allSeen xs = positive check_e0cc60f4ad96_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e0cc60f4ad96_45 x) ∧
    (review check_e0cc60f4ad96_45 s allSeen xs = negative check_e0cc60f4ad96_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e0cc60f4ad96_45 xs = .no) :=
  ⟨positive_iff check_e0cc60f4ad96_45 s allSeen xs, negative_iff check_e0cc60f4ad96_45 s allSeen xs⟩
example : tests check_e0cc60f4ad96_45 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第四条（节选）　省、设区的市人民代表大会常务委员会应当为代表议案的提出和处理提供必要条件和服务。
义务履行逐份记录核对
-/
def check_fdab52b8d9b8_4 : Rule :=
  ⟨"省、设区的市人民代表大会常务委员会", .duty, "为代表议案的提出和处理提供必要条件和服务"⟩
theorem rule_fdab52b8d9b8_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_fdab52b8d9b8_4 s allSeen xs = positive check_fdab52b8d9b8_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fdab52b8d9b8_4 x) ∧
    (review check_fdab52b8d9b8_4 s allSeen xs = negative check_fdab52b8d9b8_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fdab52b8d9b8_4 xs = .no) :=
  ⟨positive_iff check_fdab52b8d9b8_4 s allSeen xs, negative_iff check_fdab52b8d9b8_4 s allSeen xs⟩
example : tests check_fdab52b8d9b8_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第七条（节选）　有关机关、组织和个人应当对代表为提出议案开展的视察、专题调研、走访等活动给予支持。
义务履行逐份记录核对
-/
def check_fdab52b8d9b8_7 : Rule :=
  ⟨"有关机关、组织和个人", .duty, "对代表为提出议案开展的视察、专题调研、走访等活动给予支持"⟩
theorem rule_fdab52b8d9b8_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_fdab52b8d9b8_7 s allSeen xs = positive check_fdab52b8d9b8_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fdab52b8d9b8_7 x) ∧
    (review check_fdab52b8d9b8_7 s allSeen xs = negative check_fdab52b8d9b8_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fdab52b8d9b8_7 xs = .no) :=
  ⟨positive_iff check_fdab52b8d9b8_7 s allSeen xs, negative_iff check_fdab52b8d9b8_7 s allSeen xs⟩
example : tests check_fdab52b8d9b8_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十三条（节选）　常务委员会可以接受由省人民代表大会选举的全国人民代表大会代表和国家机关工作人员或者由它任命的国家机关工作人员的辞职。
可选行为逐份记录核对
-/
def check_091aa65d4696_13 : Rule :=
  ⟨"常务委员会", .permission, "接受由省人民代表大会选举的全国人民代表大会代表和国家机关工作人员或者由它任命的国家机关工作人员的辞职"⟩
theorem rule_091aa65d4696_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_091aa65d4696_13 s allSeen xs = positive check_091aa65d4696_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_091aa65d4696_13 x) ∧
    (review check_091aa65d4696_13 s allSeen xs = negative check_091aa65d4696_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_091aa65d4696_13 xs = .no) :=
  ⟨positive_iff check_091aa65d4696_13 s allSeen xs, negative_iff check_091aa65d4696_13 s allSeen xs⟩
example : tests check_091aa65d4696_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十九条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院应当在决议规定的期限内，将决议执行的情况向常务委员会报告。
义务履行逐份记录核对
-/
def check_b7c33371cae0_39 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院", .duty, "在决议规定的期限内，将决议执行的情况向常务委员会报告"⟩
theorem rule_b7c33371cae0_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7c33371cae0_39 s allSeen xs = positive check_b7c33371cae0_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7c33371cae0_39 x) ∧
    (review check_b7c33371cae0_39 s allSeen xs = negative check_b7c33371cae0_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7c33371cae0_39 xs = .no) :=
  ⟨positive_iff check_b7c33371cae0_39 s allSeen xs, negative_iff check_b7c33371cae0_39 s allSeen xs⟩
example : tests check_b7c33371cae0_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第十六条（节选）　工会应当对职工方协商代表进行法律法规、经济社会发展状况、劳动力市场情况、企业管理、财务管理、协商技巧等业务培训。
义务履行逐份记录核对
-/
def check_fa111cf5f5b2_16 : Rule :=
  ⟨"工会", .duty, "对职工方协商代表进行法律法规、经济社会发展状况、劳动力市场情况、企业管理、财务管理、协商技巧等业务培训"⟩
theorem rule_fa111cf5f5b2_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_fa111cf5f5b2_16 s allSeen xs = positive check_fa111cf5f5b2_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fa111cf5f5b2_16 x) ∧
    (review check_fa111cf5f5b2_16 s allSeen xs = negative check_fa111cf5f5b2_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fa111cf5f5b2_16 xs = .no) :=
  ⟨positive_iff check_fa111cf5f5b2_16 s allSeen xs, negative_iff check_fa111cf5f5b2_16 s allSeen xs⟩
example : tests check_fa111cf5f5b2_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三十二条（节选）　双方首席代表应向企业职工代表大会或全体职工报告集体合同的履行情况。
义务履行逐份记录核对
-/
def check_ba35a0ef2261_32 : Rule :=
  ⟨"双方首席代表", .duty, "向企业职工代表大会或全体职工报告集体合同的履行情况"⟩
theorem rule_ba35a0ef2261_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_ba35a0ef2261_32 s allSeen xs = positive check_ba35a0ef2261_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ba35a0ef2261_32 x) ∧
    (review check_ba35a0ef2261_32 s allSeen xs = negative check_ba35a0ef2261_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ba35a0ef2261_32 xs = .no) :=
  ⟨positive_iff check_ba35a0ef2261_32 s allSeen xs, negative_iff check_ba35a0ef2261_32 s allSeen xs⟩
example : tests check_ba35a0ef2261_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第二十五条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府应当配套中小奶牛养殖场标准化、牧场化改造资金，建设优质奶源基地。
义务履行逐份记录核对
-/
def check_a060a236c9e1_25 : Rule :=
  ⟨"雁门关农牧交错带内设区的市、县（市、区）人民政府", .duty, "配套中小奶牛养殖场标准化、牧场化改造资金，建设优质奶源基地"⟩
theorem rule_a060a236c9e1_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_a060a236c9e1_25 s allSeen xs = positive check_a060a236c9e1_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a060a236c9e1_25 x) ∧
    (review check_a060a236c9e1_25 s allSeen xs = negative check_a060a236c9e1_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a060a236c9e1_25 xs = .no) :=
  ⟨positive_iff check_a060a236c9e1_25 s allSeen xs, negative_iff check_a060a236c9e1_25 s allSeen xs⟩
example : tests check_a060a236c9e1_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第二十四条（节选）　税务机关应当公布并落实国家对农民专业合作社的相关税收优惠政策，为农民专业合作社办理税务手续提供便利。
义务履行逐份记录核对
-/
def check_ea300d78147b_24 : Rule :=
  ⟨"税务机关", .duty, "公布并落实国家对农民专业合作社的相关税收优惠政策，为农民专业合作社办理税务手续提供便利"⟩
theorem rule_ea300d78147b_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_ea300d78147b_24 s allSeen xs = positive check_ea300d78147b_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ea300d78147b_24 x) ∧
    (review check_ea300d78147b_24 s allSeen xs = negative check_ea300d78147b_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ea300d78147b_24 xs = .no) :=
  ⟨positive_iff check_ea300d78147b_24 s allSeen xs, negative_iff check_ea300d78147b_24 s allSeen xs⟩
example : tests check_ea300d78147b_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第四十四条（节选）　司法行政部门、审计机关、税务机关应当为企业、高等院校、研究开发机构、社会组织及科研人员的创新活动，提供政策咨询服务。
义务履行逐份记录核对
-/
def check_2a89dd8dc4c4_44 : Rule :=
  ⟨"司法行政部门、审计机关、税务机关", .duty, "为企业、高等院校、研究开发机构、社会组织及科研人员的创新活动，提供政策咨询服务"⟩
theorem rule_2a89dd8dc4c4_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_2a89dd8dc4c4_44 s allSeen xs = positive check_2a89dd8dc4c4_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2a89dd8dc4c4_44 x) ∧
    (review check_2a89dd8dc4c4_44 s allSeen xs = negative check_2a89dd8dc4c4_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2a89dd8dc4c4_44 xs = .no) :=
  ⟨positive_iff check_2a89dd8dc4c4_44 s allSeen xs, negative_iff check_2a89dd8dc4c4_44 s allSeen xs⟩
example : tests check_2a89dd8dc4c4_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第九条（节选）　省人民代表大会及其常务委员会和设区的市的人民代表大会及其常务委员会，应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
义务履行逐份记录核对
-/
def check_5801dd930fe3_9 : Rule :=
  ⟨"省人民代表大会及其常务委员会和设区的市的人民代表大会及其常务委员会", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性"⟩
theorem rule_5801dd930fe3_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_5801dd930fe3_9 s allSeen xs = positive check_5801dd930fe3_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5801dd930fe3_9 x) ∧
    (review check_5801dd930fe3_9 s allSeen xs = negative check_5801dd930fe3_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5801dd930fe3_9 xs = .no) :=
  ⟨positive_iff check_5801dd930fe3_9 s allSeen xs, negative_iff check_5801dd930fe3_9 s allSeen xs⟩
example : tests check_5801dd930fe3_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第八十二条（节选）　省人民代表大会常务委员会法制工作委员会，可以对省人民代表大会及其常务委员会制定的法规有关具体问题的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_5801dd930fe3_82 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作委员会", .permission, "对省人民代表大会及其常务委员会制定的法规有关具体问题的询问予以答复，并报常务委员会备案"⟩
theorem rule_5801dd930fe3_82 (s allSeen : Fact) (xs : List Entry) :
    (review check_5801dd930fe3_82 s allSeen xs = positive check_5801dd930fe3_82.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5801dd930fe3_82 x) ∧
    (review check_5801dd930fe3_82 s allSeen xs = negative check_5801dd930fe3_82.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5801dd930fe3_82 xs = .no) :=
  ⟨positive_iff check_5801dd930fe3_82 s allSeen xs, negative_iff check_5801dd930fe3_82 s allSeen xs⟩
example : tests check_5801dd930fe3_82 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十七条（节选）　外商投资企业工会应当教育职工尊重投资者的合法权益，增进中外职工之间的团结，合作共事。
义务履行逐份记录核对
-/
def check_0fb94d727ff2_27 : Rule :=
  ⟨"外商投资企业工会", .duty, "教育职工尊重投资者的合法权益，增进中外职工之间的团结，合作共事"⟩
theorem rule_0fb94d727ff2_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_0fb94d727ff2_27 s allSeen xs = positive check_0fb94d727ff2_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0fb94d727ff2_27 x) ∧
    (review check_0fb94d727ff2_27 s allSeen xs = negative check_0fb94d727ff2_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0fb94d727ff2_27 xs = .no) :=
  ⟨positive_iff check_0fb94d727ff2_27 s allSeen xs, negative_iff check_0fb94d727ff2_27 s allSeen xs⟩
example : tests check_0fb94d727ff2_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第四条（节选）　用人单位工会及女职工组织应当协助和督促本单位做好女职工劳动保护工作。
义务履行逐份记录核对
-/
def check_3dd6d638f74d_4 : Rule :=
  ⟨"用人单位工会及女职工组织", .duty, "协助和督促本单位做好女职工劳动保护工作"⟩
theorem rule_3dd6d638f74d_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_3dd6d638f74d_4 s allSeen xs = positive check_3dd6d638f74d_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3dd6d638f74d_4 x) ∧
    (review check_3dd6d638f74d_4 s allSeen xs = negative check_3dd6d638f74d_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3dd6d638f74d_4 xs = .no) :=
  ⟨positive_iff check_3dd6d638f74d_4 s allSeen xs, negative_iff check_3dd6d638f74d_4 s allSeen xs⟩
example : tests check_3dd6d638f74d_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第二条（节选）　居民委员会应协助不设区的市、市辖区的人民政府以及街道办事处开展工作。
义务履行逐份记录核对
-/
def check_01a905e14c02_2 : Rule :=
  ⟨"居民委员会", .duty, "协助不设区的市、市辖区的人民政府以及街道办事处开展工作"⟩
theorem rule_01a905e14c02_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_01a905e14c02_2 s allSeen xs = positive check_01a905e14c02_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01a905e14c02_2 x) ∧
    (review check_01a905e14c02_2 s allSeen xs = negative check_01a905e14c02_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01a905e14c02_2 xs = .no) :=
  ⟨positive_iff check_01a905e14c02_2 s allSeen xs, negative_iff check_01a905e14c02_2 s allSeen xs⟩
example : tests check_01a905e14c02_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第七条（节选）　教师有权对学校教育教学、管理工作和教育行政部门的工作提出意见和建议，并通过教职工代表大会或者其他形式，参与学校的民主管理。
权利行使逐份记录核对
-/
def check_5f6d882f3b18_7 : Rule :=
  ⟨"教师", .right, "对学校教育教学、管理工作和教育行政部门的工作提出意见和建议，并通过教职工代表大会或者其他形式，参与学校的民主管理"⟩
theorem rule_5f6d882f3b18_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f6d882f3b18_7 s allSeen xs = positive check_5f6d882f3b18_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f6d882f3b18_7 x) ∧
    (review check_5f6d882f3b18_7 s allSeen xs = negative check_5f6d882f3b18_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f6d882f3b18_7 xs = .no) :=
  ⟨positive_iff check_5f6d882f3b18_7 s allSeen xs, negative_iff check_5f6d882f3b18_7 s allSeen xs⟩
example : tests check_5f6d882f3b18_7 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第十二条（节选）　各级人民政府应加强教师培训基地和各级教师进修学校建设，设立教师培训专项经费。
义务履行逐份记录核对
-/
def check_5f6d882f3b18_12 : Rule :=
  ⟨"各级人民政府", .duty, "加强教师培训基地和各级教师进修学校建设，设立教师培训专项经费"⟩
theorem rule_5f6d882f3b18_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f6d882f3b18_12 s allSeen xs = positive check_5f6d882f3b18_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f6d882f3b18_12 x) ∧
    (review check_5f6d882f3b18_12 s allSeen xs = negative check_5f6d882f3b18_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f6d882f3b18_12 xs = .no) :=
  ⟨positive_iff check_5f6d882f3b18_12 s allSeen xs, negative_iff check_5f6d882f3b18_12 s allSeen xs⟩
example : tests check_5f6d882f3b18_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第十七条（节选）　县级以上人民政府及其有关部门、学校和其他教育机构应保证教师享受国家规定的各项津贴和补贴。
义务履行逐份记录核对
-/
def check_5f6d882f3b18_17 : Rule :=
  ⟨"县级以上人民政府及其有关部门、学校和其他教育机构", .duty, "保证教师享受国家规定的各项津贴和补贴"⟩
theorem rule_5f6d882f3b18_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f6d882f3b18_17 s allSeen xs = positive check_5f6d882f3b18_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f6d882f3b18_17 x) ∧
    (review check_5f6d882f3b18_17 s allSeen xs = negative check_5f6d882f3b18_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f6d882f3b18_17 xs = .no) :=
  ⟨positive_iff check_5f6d882f3b18_17 s allSeen xs, negative_iff check_5f6d882f3b18_17 s allSeen xs⟩
example : tests check_5f6d882f3b18_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十条（节选）　各级人民政府应划拨专款和多渠道筹措资金加快教师住房建设，逐步使教师家庭人均住房面积达到或超过当地居民的人均住房水平。
义务履行逐份记录核对
-/
def check_5f6d882f3b18_20 : Rule :=
  ⟨"各级人民政府", .duty, "划拨专款和多渠道筹措资金加快教师住房建设，逐步使教师家庭人均住房面积达到或超过当地居民的人均住房水平"⟩
theorem rule_5f6d882f3b18_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f6d882f3b18_20 s allSeen xs = positive check_5f6d882f3b18_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f6d882f3b18_20 x) ∧
    (review check_5f6d882f3b18_20 s allSeen xs = negative check_5f6d882f3b18_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f6d882f3b18_20 xs = .no) :=
  ⟨positive_iff check_5f6d882f3b18_20 s allSeen xs, negative_iff check_5f6d882f3b18_20 s allSeen xs⟩
example : tests check_5f6d882f3b18_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十六条（节选）　各级人民政府应鼓励境内外组织和个人向依法成立的教师奖励基金组织提供捐助。
义务履行逐份记录核对
-/
def check_5f6d882f3b18_26 : Rule :=
  ⟨"各级人民政府", .duty, "鼓励境内外组织和个人向依法成立的教师奖励基金组织提供捐助"⟩
theorem rule_5f6d882f3b18_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f6d882f3b18_26 s allSeen xs = positive check_5f6d882f3b18_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f6d882f3b18_26 x) ∧
    (review check_5f6d882f3b18_26 s allSeen xs = negative check_5f6d882f3b18_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f6d882f3b18_26 xs = .no) :=
  ⟨positive_iff check_5f6d882f3b18_26 s allSeen xs, negative_iff check_5f6d882f3b18_26 s allSeen xs⟩
example : tests check_5f6d882f3b18_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第二十一条（节选）　村民委员会应当坚持群众路线，实行民主决策机制和公开透明的工作原则，建立健全各项工作制度。
义务履行逐份记录核对
-/
def check_496b186005d9_21 : Rule :=
  ⟨"村民委员会", .duty, "坚持群众路线，实行民主决策机制和公开透明的工作原则，建立健全各项工作制度"⟩
theorem rule_496b186005d9_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_496b186005d9_21 s allSeen xs = positive check_496b186005d9_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_496b186005d9_21 x) ∧
    (review check_496b186005d9_21 s allSeen xs = negative check_496b186005d9_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_496b186005d9_21 xs = .no) :=
  ⟨positive_iff check_496b186005d9_21 s allSeen xs, negative_iff check_496b186005d9_21 s allSeen xs⟩
example : tests check_496b186005d9_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第二十九条（节选）　国家机关、企业事业单位、社会团体、村（居）民委员会应当将家庭教育纳入精神文明创建活动，将家庭教育情况作为创建文明家庭的重要内容。
义务履行逐份记录核对
-/
def check_0ca0daf1bf8e_29 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、村（居）民委员会", .duty, "将家庭教育纳入精神文明创建活动，将家庭教育情况作为创建文明家庭的重要内容"⟩
theorem rule_0ca0daf1bf8e_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_0ca0daf1bf8e_29 s allSeen xs = positive check_0ca0daf1bf8e_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0ca0daf1bf8e_29 x) ∧
    (review check_0ca0daf1bf8e_29 s allSeen xs = negative check_0ca0daf1bf8e_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0ca0daf1bf8e_29 xs = .no) :=
  ⟨positive_iff check_0ca0daf1bf8e_29 s allSeen xs, negative_iff check_0ca0daf1bf8e_29 s allSeen xs⟩
example : tests check_0ca0daf1bf8e_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第十五条（节选）　住房和城乡建设、交通运输、水利、煤炭、教育、文化、卫生、电力、铁路、民航等有关管理部门应当对本行业建设工程初步设计报告的抗震设防内容进行审查；
义务履行逐份记录核对
-/
def check_638e27c35494_15 : Rule :=
  ⟨"住房和城乡建设、交通运输、水利、煤炭、教育、文化、卫生、电力、铁路、民航等有关管理部门", .duty, "对本行业建设工程初步设计报告的抗震设防内容进行审查"⟩
theorem rule_638e27c35494_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_638e27c35494_15 s allSeen xs = positive check_638e27c35494_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_638e27c35494_15 x) ∧
    (review check_638e27c35494_15 s allSeen xs = negative check_638e27c35494_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_638e27c35494_15 xs = .no) :=
  ⟨positive_iff check_638e27c35494_15 s allSeen xs, negative_iff check_638e27c35494_15 s allSeen xs⟩
example : tests check_638e27c35494_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第十一条（节选）　省、市（地）以及具备发展旅游业条件的县（市、区）人民政府应当加快发展旅游教育，培养和引进旅游专业人才，提高旅游从业人员的素质。
义务履行逐份记录核对
-/
def check_d1eefdaebe9d_11 : Rule :=
  ⟨"省、市（地）以及具备发展旅游业条件的县（市、区）人民政府", .duty, "加快发展旅游教育，培养和引进旅游专业人才，提高旅游从业人员的素质"⟩
theorem rule_d1eefdaebe9d_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_d1eefdaebe9d_11 s allSeen xs = positive check_d1eefdaebe9d_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d1eefdaebe9d_11 x) ∧
    (review check_d1eefdaebe9d_11 s allSeen xs = negative check_d1eefdaebe9d_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d1eefdaebe9d_11 xs = .no) :=
  ⟨positive_iff check_d1eefdaebe9d_11 s allSeen xs, negative_iff check_d1eefdaebe9d_11 s allSeen xs⟩
example : tests check_d1eefdaebe9d_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第四十二条（节选）　导游服务企业应当为旅行社提供导游服务。
义务履行逐份记录核对
-/
def check_d1eefdaebe9d_42 : Rule :=
  ⟨"导游服务企业", .duty, "为旅行社提供导游服务"⟩
theorem rule_d1eefdaebe9d_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_d1eefdaebe9d_42 s allSeen xs = positive check_d1eefdaebe9d_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d1eefdaebe9d_42 x) ∧
    (review check_d1eefdaebe9d_42 s allSeen xs = negative check_d1eefdaebe9d_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d1eefdaebe9d_42 xs = .no) :=
  ⟨positive_iff check_d1eefdaebe9d_42 s allSeen xs, negative_iff check_d1eefdaebe9d_42 s allSeen xs⟩
example : tests check_d1eefdaebe9d_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第六条（节选）　无线电管理机构及有关部门应当加强无线电知识的宣传普及，增强公众保护无线电频谱资源和维护电波秩序的意识。
义务履行逐份记录核对
-/
def check_86d81edf253f_6 : Rule :=
  ⟨"无线电管理机构及有关部门", .duty, "加强无线电知识的宣传普及，增强公众保护无线电频谱资源和维护电波秩序的意识"⟩
theorem rule_86d81edf253f_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_86d81edf253f_6 s allSeen xs = positive check_86d81edf253f_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_86d81edf253f_6 x) ∧
    (review check_86d81edf253f_6 s allSeen xs = negative check_86d81edf253f_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_86d81edf253f_6 xs = .no) :=
  ⟨positive_iff check_86d81edf253f_6 s allSeen xs, negative_iff check_86d81edf253f_6 s allSeen xs⟩
example : tests check_86d81edf253f_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第十八条（节选）　监理单位的注册执业人员应当对进入施工现场的墙体材料、保温材料、门窗、采暖制冷系统和照明设备等进行查验。
义务履行逐份记录核对
-/
def check_fe8bf1208709_18 : Rule :=
  ⟨"监理单位的注册执业人员", .duty, "对进入施工现场的墙体材料、保温材料、门窗、采暖制冷系统和照明设备等进行查验"⟩
theorem rule_fe8bf1208709_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_fe8bf1208709_18 s allSeen xs = positive check_fe8bf1208709_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fe8bf1208709_18 x) ∧
    (review check_fe8bf1208709_18 s allSeen xs = negative check_fe8bf1208709_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fe8bf1208709_18 xs = .no) :=
  ⟨positive_iff check_fe8bf1208709_18 s allSeen xs, negative_iff check_fe8bf1208709_18 s allSeen xs⟩
example : tests check_fe8bf1208709_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十条（节选）　水工程管理单位应按照国家有关水工程管理的法律、法规，实行依法管理。
义务履行逐份记录核对
-/
def check_3de1d05ccfc0_10 : Rule :=
  ⟨"水工程管理单位", .duty, "按照国家有关水工程管理的法律、法规，实行依法管理"⟩
theorem rule_3de1d05ccfc0_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_3de1d05ccfc0_10 s allSeen xs = positive check_3de1d05ccfc0_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3de1d05ccfc0_10 x) ∧
    (review check_3de1d05ccfc0_10 s allSeen xs = negative check_3de1d05ccfc0_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3de1d05ccfc0_10 xs = .no) :=
  ⟨positive_iff check_3de1d05ccfc0_10 s allSeen xs, negative_iff check_3de1d05ccfc0_10 s allSeen xs⟩
example : tests check_3de1d05ccfc0_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第十六条（节选）　省人民政府和流域内设区的市、县（市、区）人民政府，应当按照流域内生态功能区划实施退耕还林、水土保持、植树种草等生态建设工程，发展生态经济，改善生态环境。
义务履行逐份记录核对
-/
def check_e47aae4d68ce_16 : Rule :=
  ⟨"省人民政府和流域内设区的市、县（市、区）人民政府", .duty, "按照流域内生态功能区划实施退耕还林、水土保持、植树种草等生态建设工程，发展生态经济，改善生态环境"⟩
theorem rule_e47aae4d68ce_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_e47aae4d68ce_16 s allSeen xs = positive check_e47aae4d68ce_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e47aae4d68ce_16 x) ∧
    (review check_e47aae4d68ce_16 s allSeen xs = negative check_e47aae4d68ce_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e47aae4d68ce_16 xs = .no) :=
  ⟨positive_iff check_e47aae4d68ce_16 s allSeen xs, negative_iff check_e47aae4d68ce_16 s allSeen xs⟩
example : tests check_e47aae4d68ce_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第十二条（节选）　私营企业工会应当对职工进行思想教育、法制教育和职业道德教育，引导职工树立国家主人翁精神，提高职工思想道德素质。
义务履行逐份记录核对
-/
def check_8ebf19f43179_12 : Rule :=
  ⟨"私营企业工会", .duty, "对职工进行思想教育、法制教育和职业道德教育，引导职工树立国家主人翁精神，提高职工思想道德素质"⟩
theorem rule_8ebf19f43179_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ebf19f43179_12 s allSeen xs = positive check_8ebf19f43179_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ebf19f43179_12 x) ∧
    (review check_8ebf19f43179_12 s allSeen xs = negative check_8ebf19f43179_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ebf19f43179_12 xs = .no) :=
  ⟨positive_iff check_8ebf19f43179_12 s allSeen xs, negative_iff check_8ebf19f43179_12 s allSeen xs⟩
example : tests check_8ebf19f43179_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第六条（节选）　各级人民政府应支持科协开展工作和活动，保障其依法履行职责。
义务履行逐份记录核对
-/
def check_07071f8c04c6_6 : Rule :=
  ⟨"各级人民政府", .duty, "支持科协开展工作和活动，保障其依法履行职责"⟩
theorem rule_07071f8c04c6_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_07071f8c04c6_6 s allSeen xs = positive check_07071f8c04c6_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_07071f8c04c6_6 x) ∧
    (review check_07071f8c04c6_6 s allSeen xs = negative check_07071f8c04c6_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_07071f8c04c6_6 xs = .no) :=
  ⟨positive_iff check_07071f8c04c6_6 s allSeen xs, negative_iff check_07071f8c04c6_6 s allSeen xs⟩
example : tests check_07071f8c04c6_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第六条（节选）　各级人民政府应组织人民群众开展防震减灾活动。
义务履行逐份记录核对
-/
def check_b45f786b6136_6 : Rule :=
  ⟨"各级人民政府", .duty, "组织人民群众开展防震减灾活动"⟩
theorem rule_b45f786b6136_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_b45f786b6136_6 s allSeen xs = positive check_b45f786b6136_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b45f786b6136_6 x) ∧
    (review check_b45f786b6136_6 s allSeen xs = negative check_b45f786b6136_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b45f786b6136_6 xs = .no) :=
  ⟨positive_iff check_b45f786b6136_6 s allSeen xs, negative_iff check_b45f786b6136_6 s allSeen xs⟩
example : tests check_b45f786b6136_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第十三条（节选）　各级人民政府和企业事业组织应建立健全防震减灾责任制度，并定期检查考核。
义务履行逐份记录核对
-/
def check_b45f786b6136_13 : Rule :=
  ⟨"各级人民政府和企业事业组织", .duty, "建立健全防震减灾责任制度，并定期检查考核"⟩
theorem rule_b45f786b6136_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_b45f786b6136_13 s allSeen xs = positive check_b45f786b6136_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b45f786b6136_13 x) ∧
    (review check_b45f786b6136_13 s allSeen xs = negative check_b45f786b6136_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b45f786b6136_13 xs = .no) :=
  ⟨positive_iff check_b45f786b6136_13 s allSeen xs, negative_iff check_b45f786b6136_13 s allSeen xs⟩
example : tests check_b45f786b6136_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二十三条（节选）　施工单位应按照抗震设计进行施工。
义务履行逐份记录核对
-/
def check_b45f786b6136_23 : Rule :=
  ⟨"施工单位", .duty, "按照抗震设计进行施工"⟩
theorem rule_b45f786b6136_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_b45f786b6136_23 s allSeen xs = positive check_b45f786b6136_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b45f786b6136_23 x) ∧
    (review check_b45f786b6136_23 s allSeen xs = negative check_b45f786b6136_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b45f786b6136_23 xs = .no) :=
  ⟨positive_iff check_b45f786b6136_23 s allSeen xs, negative_iff check_b45f786b6136_23 s allSeen xs⟩
example : tests check_b45f786b6136_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二十四条（节选）　建设、地震、文物等部门应监督管理并给予技术指导。
义务履行逐份记录核对
-/
def check_b45f786b6136_24 : Rule :=
  ⟨"建设、地震、文物等部门", .duty, "监督管理并给予技术指导"⟩
theorem rule_b45f786b6136_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_b45f786b6136_24 s allSeen xs = positive check_b45f786b6136_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b45f786b6136_24 x) ∧
    (review check_b45f786b6136_24 s allSeen xs = negative check_b45f786b6136_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b45f786b6136_24 xs = .no) :=
  ⟨positive_iff check_b45f786b6136_24 s allSeen xs, negative_iff check_b45f786b6136_24 s allSeen xs⟩
example : tests check_b45f786b6136_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二十八条（节选）　各级人民政府应引导农民建造符合抗震设防要求的住房。
义务履行逐份记录核对
-/
def check_b45f786b6136_28 : Rule :=
  ⟨"各级人民政府", .duty, "引导农民建造符合抗震设防要求的住房"⟩
theorem rule_b45f786b6136_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_b45f786b6136_28 s allSeen xs = positive check_b45f786b6136_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b45f786b6136_28 x) ∧
    (review check_b45f786b6136_28 s allSeen xs = negative check_b45f786b6136_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b45f786b6136_28 xs = .no) :=
  ⟨positive_iff check_b45f786b6136_28 s allSeen xs, negative_iff check_b45f786b6136_28 s allSeen xs⟩
example : tests check_b45f786b6136_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十二条（节选）　各级人民政府应组织有关部门开展防震减灾知识的宣传教育。
义务履行逐份记录核对
-/
def check_b45f786b6136_32 : Rule :=
  ⟨"各级人民政府", .duty, "组织有关部门开展防震减灾知识的宣传教育"⟩
theorem rule_b45f786b6136_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_b45f786b6136_32 s allSeen xs = positive check_b45f786b6136_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b45f786b6136_32 x) ∧
    (review check_b45f786b6136_32 s allSeen xs = negative check_b45f786b6136_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b45f786b6136_32 xs = .no) :=
  ⟨positive_iff check_b45f786b6136_32 s allSeen xs, negative_iff check_b45f786b6136_32 s allSeen xs⟩
example : tests check_b45f786b6136_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十九条（节选）　居民应关闭户内电源、水源、气源，开展自救、互救。
义务履行逐份记录核对
-/
def check_b45f786b6136_39 : Rule :=
  ⟨"居民", .duty, "关闭户内电源、水源、气源，开展自救、互救"⟩
theorem rule_b45f786b6136_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_b45f786b6136_39 s allSeen xs = positive check_b45f786b6136_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b45f786b6136_39 x) ∧
    (review check_b45f786b6136_39 s allSeen xs = negative check_b45f786b6136_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b45f786b6136_39 xs = .no) :=
  ⟨positive_iff check_b45f786b6136_39 s allSeen xs, negative_iff check_b45f786b6136_39 s allSeen xs⟩
example : tests check_b45f786b6136_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第十条（节选）　餐饮服务经营者不得误导、诱导消费者过量点餐；
禁止行为逐份记录核对
-/
def check_d1ab33cc2c2b_10 : Rule :=
  ⟨"餐饮服务经营者", .ban, "误导、诱导消费者过量点餐"⟩
theorem rule_d1ab33cc2c2b_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_d1ab33cc2c2b_10 s allSeen xs = positive check_d1ab33cc2c2b_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d1ab33cc2c2b_10 x) ∧
    (review check_d1ab33cc2c2b_10 s allSeen xs = negative check_d1ab33cc2c2b_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d1ab33cc2c2b_10 xs = .no) :=
  ⟨positive_iff check_d1ab33cc2c2b_10 s allSeen xs, negative_iff check_d1ab33cc2c2b_10 s allSeen xs⟩
example : tests check_d1ab33cc2c2b_10 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
