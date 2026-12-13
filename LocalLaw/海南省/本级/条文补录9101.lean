import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第五十一条（节选）　省人民政府可以根据本条例制定促进海南国际旅游岛建设发展单项规章。
可选行为逐份记录核对
-/
def check_9227e2f3ffe9_51 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定促进海南国际旅游岛建设发展单项规章"⟩
theorem rule_9227e2f3ffe9_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_9227e2f3ffe9_51 s allSeen xs = positive check_9227e2f3ffe9_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9227e2f3ffe9_51 x) ∧
    (review check_9227e2f3ffe9_51 s allSeen xs = negative check_9227e2f3ffe9_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9227e2f3ffe9_51 xs = .no) :=
  ⟨positive_iff check_9227e2f3ffe9_51 s allSeen xs, negative_iff check_9227e2f3ffe9_51 s allSeen xs⟩
example : tests check_9227e2f3ffe9_51 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第五条（节选）　乡镇人民代表大会应当维护社会主义法治统一，保证宪法、法律、法规在本行政区域的实施。
义务履行逐份记录核对
-/
def check_3763467d367c_5 : Rule :=
  ⟨"乡镇人民代表大会", .duty, "维护社会主义法治统一，保证宪法、法律、法规在本行政区域的实施"⟩
theorem rule_3763467d367c_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_3763467d367c_5 s allSeen xs = positive check_3763467d367c_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3763467d367c_5 x) ∧
    (review check_3763467d367c_5 s allSeen xs = negative check_3763467d367c_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3763467d367c_5 xs = .no) :=
  ⟨positive_iff check_3763467d367c_5 s allSeen xs, negative_iff check_3763467d367c_5 s allSeen xs⟩
example : tests check_3763467d367c_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第九条（节选）　有关代表团或者有关专门委员会应当将答复质询案的情况向主席团报告。
义务履行逐份记录核对
-/
def check_f3291d371061_9 : Rule :=
  ⟨"有关代表团或者有关专门委员会", .duty, "将答复质询案的情况向主席团报告"⟩
theorem rule_f3291d371061_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_f3291d371061_9 s allSeen xs = positive check_f3291d371061_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f3291d371061_9 x) ∧
    (review check_f3291d371061_9 s allSeen xs = negative check_f3291d371061_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f3291d371061_9 xs = .no) :=
  ⟨positive_iff check_f3291d371061_9 s allSeen xs, negative_iff check_f3291d371061_9 s allSeen xs⟩
example : tests check_f3291d371061_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第五条（节选）　省人大常委会联系省人大代表，可以通过走访、座谈、调研、邀请列席会议或者参加活动、接待来信来访以及电话、网络等方式进行。
可选行为逐份记录核对
-/
def check_fcd7e591397f_5 : Rule :=
  ⟨"省人大常委会联系省人大代表", .permission, "通过走访、座谈、调研、邀请列席会议或者参加活动、接待来信来访以及电话、网络等方式进行"⟩
theorem rule_fcd7e591397f_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_fcd7e591397f_5 s allSeen xs = positive check_fcd7e591397f_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fcd7e591397f_5 x) ∧
    (review check_fcd7e591397f_5 s allSeen xs = negative check_fcd7e591397f_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fcd7e591397f_5 xs = .no) :=
  ⟨positive_iff check_fcd7e591397f_5 s allSeen xs, negative_iff check_fcd7e591397f_5 s allSeen xs⟩
example : tests check_fcd7e591397f_5 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第十一条（节选）　省人大常委会应当根据情况适时组织省人大代表听取有关工作情况报告或者有关讲座等，组织代表开展有关学习、考察等活动。
义务履行逐份记录核对
-/
def check_fcd7e591397f_11 : Rule :=
  ⟨"省人大常委会", .duty, "根据情况适时组织省人大代表听取有关工作情况报告或者有关讲座等，组织代表开展有关学习、考察等活动"⟩
theorem rule_fcd7e591397f_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_fcd7e591397f_11 s allSeen xs = positive check_fcd7e591397f_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fcd7e591397f_11 x) ∧
    (review check_fcd7e591397f_11 s allSeen xs = negative check_fcd7e591397f_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fcd7e591397f_11 xs = .no) :=
  ⟨positive_iff check_fcd7e591397f_11 s allSeen xs, negative_iff check_fcd7e591397f_11 s allSeen xs⟩
example : tests check_fcd7e591397f_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第十九条（节选）　省人大常委会应当在海南人大网站设立代表工作专栏，为联系省人大代表提供信息交流平台。
义务履行逐份记录核对
-/
def check_fcd7e591397f_19 : Rule :=
  ⟨"省人大常委会", .duty, "在海南人大网站设立代表工作专栏，为联系省人大代表提供信息交流平台"⟩
theorem rule_fcd7e591397f_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_fcd7e591397f_19 s allSeen xs = positive check_fcd7e591397f_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fcd7e591397f_19 x) ∧
    (review check_fcd7e591397f_19 s allSeen xs = negative check_fcd7e591397f_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fcd7e591397f_19 xs = .no) :=
  ⟨positive_iff check_fcd7e591397f_19 s allSeen xs, negative_iff check_fcd7e591397f_19 s allSeen xs⟩
example : tests check_fcd7e591397f_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第二十六条（节选）　县级以下一定区域内或者行业内若干小微企业，可以通过选举代表联合建立区域性、行业性职工代表大会制度。
可选行为逐份记录核对
-/
def check_3d9a3046d31d_26 : Rule :=
  ⟨"县级以下一定区域内或者行业内若干小微企业", .permission, "通过选举代表联合建立区域性、行业性职工代表大会制度"⟩
theorem rule_3d9a3046d31d_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_3d9a3046d31d_26 s allSeen xs = positive check_3d9a3046d31d_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3d9a3046d31d_26 x) ∧
    (review check_3d9a3046d31d_26 s allSeen xs = negative check_3d9a3046d31d_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3d9a3046d31d_26 xs = .no) :=
  ⟨positive_iff check_3d9a3046d31d_26 s allSeen xs, negative_iff check_3d9a3046d31d_26 s allSeen xs⟩
example : tests check_3d9a3046d31d_26 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第三十八条（节选）　水行政主管部门、市政设施行政主管部门和有关单位应当互相配合，积极维护城市防洪设施完好。
义务履行逐份记录核对
-/
def check_814bb514de71_38 : Rule :=
  ⟨"水行政主管部门、市政设施行政主管部门和有关单位", .duty, "互相配合，积极维护城市防洪设施完好"⟩
theorem rule_814bb514de71_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_814bb514de71_38 s allSeen xs = positive check_814bb514de71_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_814bb514de71_38 x) ∧
    (review check_814bb514de71_38 s allSeen xs = negative check_814bb514de71_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_814bb514de71_38 xs = .no) :=
  ⟨positive_iff check_814bb514de71_38 s allSeen xs, negative_iff check_814bb514de71_38 s allSeen xs⟩
example : tests check_814bb514de71_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第九条（节选）　用人单位应当每月自行向社会保险费征收机构申报并缴纳失业保险费。
义务履行逐份记录核对
-/
def check_5be887f8ce9a_9 : Rule :=
  ⟨"用人单位", .duty, "每月自行向社会保险费征收机构申报并缴纳失业保险费"⟩
theorem rule_5be887f8ce9a_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_5be887f8ce9a_9 s allSeen xs = positive check_5be887f8ce9a_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5be887f8ce9a_9 x) ∧
    (review check_5be887f8ce9a_9 s allSeen xs = negative check_5be887f8ce9a_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5be887f8ce9a_9 xs = .no) :=
  ⟨positive_iff check_5be887f8ce9a_9 s allSeen xs, negative_iff check_5be887f8ce9a_9 s allSeen xs⟩
example : tests check_5be887f8ce9a_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第三十条（节选）　省人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_5be887f8ce9a_30 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_5be887f8ce9a_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_5be887f8ce9a_30 s allSeen xs = positive check_5be887f8ce9a_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5be887f8ce9a_30 x) ∧
    (review check_5be887f8ce9a_30 s allSeen xs = negative check_5be887f8ce9a_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5be887f8ce9a_30 xs = .no) :=
  ⟨positive_iff check_5be887f8ce9a_30 s allSeen xs, negative_iff check_5be887f8ce9a_30 s allSeen xs⟩
example : tests check_5be887f8ce9a_30 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二十五条（节选）　各级人民政府及有关部门和有关办学单位、学校和其他教育机构应当对在教育教学工作中取得优异成绩或者做出突出贡献的教师给予表彰奖励。
义务履行逐份记录核对
-/
def check_bc78baa2e6bb_25 : Rule :=
  ⟨"各级人民政府及有关部门和有关办学单位、学校和其他教育机构", .duty, "对在教育教学工作中取得优异成绩或者做出突出贡献的教师给予表彰奖励"⟩
theorem rule_bc78baa2e6bb_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc78baa2e6bb_25 s allSeen xs = positive check_bc78baa2e6bb_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc78baa2e6bb_25 x) ∧
    (review check_bc78baa2e6bb_25 s allSeen xs = negative check_bc78baa2e6bb_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc78baa2e6bb_25 xs = .no) :=
  ⟨positive_iff check_bc78baa2e6bb_25 s allSeen xs, negative_iff check_bc78baa2e6bb_25 s allSeen xs⟩
example : tests check_bc78baa2e6bb_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二十七条（节选）　各级人民政府教育督导机构，应当将执行《教师法》和本办法的情况作为对下级人民政府和学校进行督导评估的重要内容。
义务履行逐份记录核对
-/
def check_bc78baa2e6bb_27 : Rule :=
  ⟨"各级人民政府教育督导机构", .duty, "将执行《教师法》和本办法的情况作为对下级人民政府和学校进行督导评估的重要内容"⟩
theorem rule_bc78baa2e6bb_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc78baa2e6bb_27 s allSeen xs = positive check_bc78baa2e6bb_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc78baa2e6bb_27 x) ∧
    (review check_bc78baa2e6bb_27 s allSeen xs = negative check_bc78baa2e6bb_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc78baa2e6bb_27 xs = .no) :=
  ⟨positive_iff check_bc78baa2e6bb_27 s allSeen xs, negative_iff check_bc78baa2e6bb_27 s allSeen xs⟩
example : tests check_bc78baa2e6bb_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三十二条（节选）　建设单位可以在招标文件中载明或者在合同中约定以审计结果作为竣工结算的依据。
可选行为逐份记录核对
-/
def check_c1ad6430e66b_32 : Rule :=
  ⟨"建设单位", .permission, "在招标文件中载明或者在合同中约定以审计结果作为竣工结算的依据"⟩
theorem rule_c1ad6430e66b_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_c1ad6430e66b_32 s allSeen xs = positive check_c1ad6430e66b_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c1ad6430e66b_32 x) ∧
    (review check_c1ad6430e66b_32 s allSeen xs = negative check_c1ad6430e66b_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c1ad6430e66b_32 xs = .no) :=
  ⟨positive_iff check_c1ad6430e66b_32 s allSeen xs, negative_iff check_c1ad6430e66b_32 s allSeen xs⟩
example : tests check_c1ad6430e66b_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第五十三条（节选）　有关管理部门应当将审计结论报告归入被审计对象本人档案。
义务履行逐份记录核对
-/
def check_c1ad6430e66b_53 : Rule :=
  ⟨"有关管理部门", .duty, "将审计结论报告归入被审计对象本人档案"⟩
theorem rule_c1ad6430e66b_53 (s allSeen : Fact) (xs : List Entry) :
    (review check_c1ad6430e66b_53 s allSeen xs = positive check_c1ad6430e66b_53.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c1ad6430e66b_53 x) ∧
    (review check_c1ad6430e66b_53 s allSeen xs = negative check_c1ad6430e66b_53.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c1ad6430e66b_53 xs = .no) :=
  ⟨positive_iff check_c1ad6430e66b_53 s allSeen xs, negative_iff check_c1ad6430e66b_53 s allSeen xs⟩
example : tests check_c1ad6430e66b_53 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第三十五条（节选）　专门学校应当为父母或者其他监护人看望未成年人提供便利。
义务履行逐份记录核对
-/
def check_211c1696d7b9_35 : Rule :=
  ⟨"专门学校", .duty, "为父母或者其他监护人看望未成年人提供便利"⟩
theorem rule_211c1696d7b9_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_211c1696d7b9_35 s allSeen xs = positive check_211c1696d7b9_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_211c1696d7b9_35 x) ∧
    (review check_211c1696d7b9_35 s allSeen xs = negative check_211c1696d7b9_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_211c1696d7b9_35 xs = .no) :=
  ⟨positive_iff check_211c1696d7b9_35 s allSeen xs, negative_iff check_211c1696d7b9_35 s allSeen xs⟩
example : tests check_211c1696d7b9_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第五条（节选）　省人民政府和有关市、县、自治县人民政府应当逐年增加对松涛水库生态环境保护的资金投入。
义务履行逐份记录核对
-/
def check_112288aac7f6_5 : Rule :=
  ⟨"省人民政府和有关市、县、自治县人民政府", .duty, "逐年增加对松涛水库生态环境保护的资金投入"⟩
theorem rule_112288aac7f6_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_112288aac7f6_5 s allSeen xs = positive check_112288aac7f6_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_112288aac7f6_5 x) ∧
    (review check_112288aac7f6_5 s allSeen xs = negative check_112288aac7f6_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_112288aac7f6_5 xs = .no) :=
  ⟨positive_iff check_112288aac7f6_5 s allSeen xs, negative_iff check_112288aac7f6_5 s allSeen xs⟩
example : tests check_112288aac7f6_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第十六条（节选）　省人民政府林业主管部门、水行政主管部门和有关市、县、自治县人民政府应当在松涛水库管理和保护范围内的荒山、荒地有计划地组织植树造林，保护自然植被，防止水土流失。
义务履行逐份记录核对
-/
def check_112288aac7f6_16 : Rule :=
  ⟨"省人民政府林业主管部门、水行政主管部门和有关市、县、自治县人民政府", .duty, "在松涛水库管理和保护范围内的荒山、荒地有计划地组织植树造林，保护自然植被，防止水土流失"⟩
theorem rule_112288aac7f6_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_112288aac7f6_16 s allSeen xs = positive check_112288aac7f6_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_112288aac7f6_16 x) ∧
    (review check_112288aac7f6_16 s allSeen xs = negative check_112288aac7f6_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_112288aac7f6_16 xs = .no) :=
  ⟨positive_iff check_112288aac7f6_16 s allSeen xs, negative_iff check_112288aac7f6_16 s allSeen xs⟩
example : tests check_112288aac7f6_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第十二条（节选）　县级以上人民政府有关部门及中央、各省（自治区、直辖市）驻琼单位应当按照国家有关规定和统计调查制度，向当地人民政府统计机构提供有关统计资料。
义务履行逐份记录核对
-/
def check_e80af3bbafce_12 : Rule :=
  ⟨"县级以上人民政府有关部门及中央、各省（自治区、直辖市）驻琼单位", .duty, "按照国家有关规定和统计调查制度，向当地人民政府统计机构提供有关统计资料"⟩
theorem rule_e80af3bbafce_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_e80af3bbafce_12 s allSeen xs = positive check_e80af3bbafce_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e80af3bbafce_12 x) ∧
    (review check_e80af3bbafce_12 s allSeen xs = negative check_e80af3bbafce_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e80af3bbafce_12 xs = .no) :=
  ⟨positive_iff check_e80af3bbafce_12 s allSeen xs, negative_iff check_e80af3bbafce_12 s allSeen xs⟩
example : tests check_e80af3bbafce_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
