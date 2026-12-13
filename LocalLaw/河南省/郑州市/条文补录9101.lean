import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二十三条（节选）　市不动产登记机构应当组建专家库，选聘法律、土地管理、建筑工程、测绘、规划、信息技术等领域的专家，为不动产登记提供专业技术咨询服务。
义务履行逐份记录核对
-/
def check_6aed884532a2_23 : Rule :=
  ⟨"市不动产登记机构", .duty, "组建专家库，选聘法律、土地管理、建筑工程、测绘、规划、信息技术等领域的专家，为不动产登记提供专业技术咨询服务"⟩
theorem rule_6aed884532a2_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_6aed884532a2_23 s allSeen xs = positive check_6aed884532a2_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6aed884532a2_23 x) ∧
    (review check_6aed884532a2_23 s allSeen xs = negative check_6aed884532a2_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6aed884532a2_23 xs = .no) :=
  ⟨positive_iff check_6aed884532a2_23 s allSeen xs, negative_iff check_6aed884532a2_23 s allSeen xs⟩
example : tests check_6aed884532a2_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第四条（节选）　财政、审计、税务、工商行政等有关部门应在各自职责范围内，共同做好基本养老保险工作。
义务履行逐份记录核对
-/
def check_4f0a86bc985c_4 : Rule :=
  ⟨"财政、审计、税务、工商行政等有关部门", .duty, "在各自职责范围内，共同做好基本养老保险工作"⟩
theorem rule_4f0a86bc985c_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_4f0a86bc985c_4 s allSeen xs = positive check_4f0a86bc985c_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4f0a86bc985c_4 x) ∧
    (review check_4f0a86bc985c_4 s allSeen xs = negative check_4f0a86bc985c_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4f0a86bc985c_4 xs = .no) :=
  ⟨positive_iff check_4f0a86bc985c_4 s allSeen xs, negative_iff check_4f0a86bc985c_4 s allSeen xs⟩
example : tests check_4f0a86bc985c_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第十八条（节选）　住房租赁企业、房地产经纪机构应当具备与经营规模相适应的自有资金、从业人员、管理能力；
义务履行逐份记录核对
-/
def check_607d4feb01b4_18 : Rule :=
  ⟨"住房租赁企业、房地产经纪机构", .duty, "具备与经营规模相适应的自有资金、从业人员、管理能力"⟩
theorem rule_607d4feb01b4_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_607d4feb01b4_18 s allSeen xs = positive check_607d4feb01b4_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_607d4feb01b4_18 x) ∧
    (review check_607d4feb01b4_18 s allSeen xs = negative check_607d4feb01b4_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_607d4feb01b4_18 xs = .no) :=
  ⟨positive_iff check_607d4feb01b4_18 s allSeen xs, negative_iff check_607d4feb01b4_18 s allSeen xs⟩
example : tests check_607d4feb01b4_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二十六条（节选）　农业、林业、畜牧、水务、气象等部门，应根据本市农业投资计划编制本行业的农业资金使用计划，按规定管理、使用农业资金，监督检查有关农业投资项目的资金使用情况。
义务履行逐份记录核对
-/
def check_d4abce5eb44e_26 : Rule :=
  ⟨"农业、林业、畜牧、水务、气象等部门", .duty, "根据本市农业投资计划编制本行业的农业资金使用计划，按规定管理、使用农业资金，监督检查有关农业投资项目的资金使用情况"⟩
theorem rule_d4abce5eb44e_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_d4abce5eb44e_26 s allSeen xs = positive check_d4abce5eb44e_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d4abce5eb44e_26 x) ∧
    (review check_d4abce5eb44e_26 s allSeen xs = negative check_d4abce5eb44e_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d4abce5eb44e_26 xs = .no) :=
  ⟨positive_iff check_d4abce5eb44e_26 s allSeen xs, negative_iff check_d4abce5eb44e_26 s allSeen xs⟩
example : tests check_d4abce5eb44e_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二十一条（节选）　村民委员会、村民小组应建立资产登记制度，并确定专人管理。
义务履行逐份记录核对
-/
def check_ca8aee5d1914_21 : Rule :=
  ⟨"村民委员会、村民小组", .duty, "建立资产登记制度，并确定专人管理"⟩
theorem rule_ca8aee5d1914_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_ca8aee5d1914_21 s allSeen xs = positive check_ca8aee5d1914_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ca8aee5d1914_21 x) ∧
    (review check_ca8aee5d1914_21 s allSeen xs = negative check_ca8aee5d1914_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ca8aee5d1914_21 xs = .no) :=
  ⟨positive_iff check_ca8aee5d1914_21 s allSeen xs, negative_iff check_ca8aee5d1914_21 s allSeen xs⟩
example : tests check_ca8aee5d1914_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二十三条（节选）　村民委员会、村民小组财会人员应当在每个会计年度终结，将财会资料分类整理，及时归档。
义务履行逐份记录核对
-/
def check_ca8aee5d1914_23 : Rule :=
  ⟨"村民委员会、村民小组财会人员", .duty, "在每个会计年度终结，将财会资料分类整理，及时归档"⟩
theorem rule_ca8aee5d1914_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_ca8aee5d1914_23 s allSeen xs = positive check_ca8aee5d1914_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ca8aee5d1914_23 x) ∧
    (review check_ca8aee5d1914_23 s allSeen xs = negative check_ca8aee5d1914_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ca8aee5d1914_23 xs = .no) :=
  ⟨positive_iff check_ca8aee5d1914_23 s allSeen xs, negative_iff check_ca8aee5d1914_23 s allSeen xs⟩
example : tests check_ca8aee5d1914_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二十五条（节选）　村民委员会、村民小组应成立民主理财组织，负责财务监督工作。
义务履行逐份记录核对
-/
def check_ca8aee5d1914_25 : Rule :=
  ⟨"村民委员会、村民小组", .duty, "成立民主理财组织，负责财务监督工作"⟩
theorem rule_ca8aee5d1914_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_ca8aee5d1914_25 s allSeen xs = positive check_ca8aee5d1914_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ca8aee5d1914_25 x) ∧
    (review check_ca8aee5d1914_25 s allSeen xs = negative check_ca8aee5d1914_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ca8aee5d1914_25 xs = .no) :=
  ⟨positive_iff check_ca8aee5d1914_25 s allSeen xs, negative_iff check_ca8aee5d1914_25 s allSeen xs⟩
example : tests check_ca8aee5d1914_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第三十三条（节选）　城乡规划主管部门、土地管理部门不得在建设用地规划许可证和国有土地使用权出让合同中擅自变更已经确定的规划条件。
禁止行为逐份记录核对
-/
def check_61601bbe5521_33 : Rule :=
  ⟨"城乡规划主管部门、土地管理部门", .ban, "在建设用地规划许可证和国有土地使用权出让合同中擅自变更已经确定的规划条件"⟩
theorem rule_61601bbe5521_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_61601bbe5521_33 s allSeen xs = positive check_61601bbe5521_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_61601bbe5521_33 x) ∧
    (review check_61601bbe5521_33 s allSeen xs = negative check_61601bbe5521_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_61601bbe5521_33 xs = .no) :=
  ⟨positive_iff check_61601bbe5521_33 s allSeen xs, negative_iff check_61601bbe5521_33 s allSeen xs⟩
example : tests check_61601bbe5521_33 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二十条（节选）　出租人应按照约定向承租人提供公有房屋。
义务履行逐份记录核对
-/
def check_412aa4014a8c_20 : Rule :=
  ⟨"出租人", .duty, "按照约定向承租人提供公有房屋"⟩
theorem rule_412aa4014a8c_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_412aa4014a8c_20 s allSeen xs = positive check_412aa4014a8c_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_412aa4014a8c_20 x) ∧
    (review check_412aa4014a8c_20 s allSeen xs = negative check_412aa4014a8c_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_412aa4014a8c_20 xs = .no) :=
  ⟨positive_iff check_412aa4014a8c_20 s allSeen xs, negative_iff check_412aa4014a8c_20 s allSeen xs⟩
example : tests check_412aa4014a8c_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二十条（节选）　房地产转让当事人应按国家和省有关规定交纳税、费。
义务履行逐份记录核对
-/
def check_1f60d6f30c91_20 : Rule :=
  ⟨"房地产转让当事人", .duty, "按国家和省有关规定交纳税、费"⟩
theorem rule_1f60d6f30c91_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f60d6f30c91_20 s allSeen xs = positive check_1f60d6f30c91_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f60d6f30c91_20 x) ∧
    (review check_1f60d6f30c91_20 s allSeen xs = negative check_1f60d6f30c91_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f60d6f30c91_20 xs = .no) :=
  ⟨positive_iff check_1f60d6f30c91_20 s allSeen xs, negative_iff check_1f60d6f30c91_20 s allSeen xs⟩
example : tests check_1f60d6f30c91_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第二十一条（节选）　市、县（市）、区教育部门、妇女联合会等部门和单位应当采取鼓励措施，定期组织具有教育、心理、法律、社会工作等专业知识或者实践经验的社会工作者、志愿者积极参加家庭教育指导服务活动，促进家庭教育专业化、规范化。
义务履行逐份记录核对
-/
def check_b447e5185fd3_21 : Rule :=
  ⟨"市、县（市）、区教育部门、妇女联合会等部门和单位", .duty, "采取鼓励措施，定期组织具有教育、心理、法律、社会工作等专业知识或者实践经验的社会工作者、志愿者积极参加家庭教育指导服务活动，促进家庭教育专业化、规范化"⟩
theorem rule_b447e5185fd3_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_b447e5185fd3_21 s allSeen xs = positive check_b447e5185fd3_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b447e5185fd3_21 x) ∧
    (review check_b447e5185fd3_21 s allSeen xs = negative check_b447e5185fd3_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b447e5185fd3_21 xs = .no) :=
  ⟨positive_iff check_b447e5185fd3_21 s allSeen xs, negative_iff check_b447e5185fd3_21 s allSeen xs⟩
example : tests check_b447e5185fd3_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第三十条（节选）　乡村集体企业工会应当支持和组织职工参加民主管理和民主监督。
义务履行逐份记录核对
-/
def check_f4fa7755f77a_30 : Rule :=
  ⟨"乡村集体企业工会", .duty, "支持和组织职工参加民主管理和民主监督"⟩
theorem rule_f4fa7755f77a_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_f4fa7755f77a_30 s allSeen xs = positive check_f4fa7755f77a_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f4fa7755f77a_30 x) ∧
    (review check_f4fa7755f77a_30 s allSeen xs = negative check_f4fa7755f77a_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f4fa7755f77a_30 xs = .no) :=
  ⟨positive_iff check_f4fa7755f77a_30 s allSeen xs, negative_iff check_f4fa7755f77a_30 s allSeen xs⟩
example : tests check_f4fa7755f77a_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第四十条（节选）　各级人民政府和企业、事业单位、机关应当为工会办公和开展活动，提供必要的设施和活动场所等物质条件。
义务履行逐份记录核对
-/
def check_f4fa7755f77a_40 : Rule :=
  ⟨"各级人民政府和企业、事业单位、机关", .duty, "为工会办公和开展活动，提供必要的设施和活动场所等物质条件"⟩
theorem rule_f4fa7755f77a_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_f4fa7755f77a_40 s allSeen xs = positive check_f4fa7755f77a_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f4fa7755f77a_40 x) ∧
    (review check_f4fa7755f77a_40 s allSeen xs = negative check_f4fa7755f77a_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f4fa7755f77a_40 xs = .no) :=
  ⟨positive_iff check_f4fa7755f77a_40 s allSeen xs, negative_iff check_f4fa7755f77a_40 s allSeen xs⟩
example : tests check_f4fa7755f77a_40 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第二十六条（节选）　用人（工）单位应当核实聘用劳动者的身份，建立用人（工）档案，如实记录劳动用工情况。
义务履行逐份记录核对
-/
def check_3cff60a6dfe5_26 : Rule :=
  ⟨"用人（工）单位", .duty, "核实聘用劳动者的身份，建立用人（工）档案，如实记录劳动用工情况"⟩
theorem rule_3cff60a6dfe5_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_3cff60a6dfe5_26 s allSeen xs = positive check_3cff60a6dfe5_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3cff60a6dfe5_26 x) ∧
    (review check_3cff60a6dfe5_26 s allSeen xs = negative check_3cff60a6dfe5_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3cff60a6dfe5_26 xs = .no) :=
  ⟨positive_iff check_3cff60a6dfe5_26 s allSeen xs, negative_iff check_3cff60a6dfe5_26 s allSeen xs⟩
example : tests check_3cff60a6dfe5_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二十三条（节选）　市、县（市、区）湿地保护管理部门应当在湿地保护范围设立保护标志。
义务履行逐份记录核对
-/
def check_2f7b9219ebfa_23 : Rule :=
  ⟨"市、县（市、区）湿地保护管理部门", .duty, "在湿地保护范围设立保护标志"⟩
theorem rule_2f7b9219ebfa_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_2f7b9219ebfa_23 s allSeen xs = positive check_2f7b9219ebfa_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2f7b9219ebfa_23 x) ∧
    (review check_2f7b9219ebfa_23 s allSeen xs = negative check_2f7b9219ebfa_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2f7b9219ebfa_23 xs = .no) :=
  ⟨positive_iff check_2f7b9219ebfa_23 s allSeen xs, negative_iff check_2f7b9219ebfa_23 s allSeen xs⟩
example : tests check_2f7b9219ebfa_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第五十二条（节选）　市人民政府可以根据本条例制定具体实施办法。
可选行为逐份记录核对
-/
def check_c436ee3d9097_52 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定具体实施办法"⟩
theorem rule_c436ee3d9097_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_c436ee3d9097_52 s allSeen xs = positive check_c436ee3d9097_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c436ee3d9097_52 x) ∧
    (review check_c436ee3d9097_52 s allSeen xs = negative check_c436ee3d9097_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c436ee3d9097_52 xs = .no) :=
  ⟨positive_iff check_c436ee3d9097_52 s allSeen xs, negative_iff check_c436ee3d9097_52 s allSeen xs⟩
example : tests check_c436ee3d9097_52 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第十三条（节选）　矿产资源主管部门应当严格按照有关法律、法规规定的条件、程序和权限受理和审批采矿申请，颁发《采矿许可证》。
义务履行逐份记录核对
-/
def check_6360480652f7_13 : Rule :=
  ⟨"矿产资源主管部门", .duty, "严格按照有关法律、法规规定的条件、程序和权限受理和审批采矿申请，颁发《采矿许可证》"⟩
theorem rule_6360480652f7_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_6360480652f7_13 s allSeen xs = positive check_6360480652f7_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6360480652f7_13 x) ∧
    (review check_6360480652f7_13 s allSeen xs = negative check_6360480652f7_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6360480652f7_13 xs = .no) :=
  ⟨positive_iff check_6360480652f7_13 s allSeen xs, negative_iff check_6360480652f7_13 s allSeen xs⟩
example : tests check_6360480652f7_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第四条（节选）　市、县（市）、区人民政府应加强对科学技术投入工作的领导，把科学技术投入纳入本地区国民经济和社会发展计划。
义务履行逐份记录核对
-/
def check_f1bcee1d83e9_4 : Rule :=
  ⟨"市、县（市）、区人民政府", .duty, "加强对科学技术投入工作的领导，把科学技术投入纳入本地区国民经济和社会发展计划"⟩
theorem rule_f1bcee1d83e9_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1bcee1d83e9_4 s allSeen xs = positive check_f1bcee1d83e9_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1bcee1d83e9_4 x) ∧
    (review check_f1bcee1d83e9_4 s allSeen xs = negative check_f1bcee1d83e9_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1bcee1d83e9_4 xs = .no) :=
  ⟨positive_iff check_f1bcee1d83e9_4 s allSeen xs, negative_iff check_f1bcee1d83e9_4 s allSeen xs⟩
example : tests check_f1bcee1d83e9_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第六条（节选）　市、县（市）、区人民政府及其有关部门、企业事业组织应加强对科学技术投入资金的管理，保证科学技术投入资金合理高效使用。
义务履行逐份记录核对
-/
def check_f1bcee1d83e9_6 : Rule :=
  ⟨"市、县（市）、区人民政府及其有关部门、企业事业组织", .duty, "加强对科学技术投入资金的管理，保证科学技术投入资金合理高效使用"⟩
theorem rule_f1bcee1d83e9_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1bcee1d83e9_6 s allSeen xs = positive check_f1bcee1d83e9_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1bcee1d83e9_6 x) ∧
    (review check_f1bcee1d83e9_6 s allSeen xs = negative check_f1bcee1d83e9_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1bcee1d83e9_6 xs = .no) :=
  ⟨positive_iff check_f1bcee1d83e9_6 s allSeen xs, negative_iff check_f1bcee1d83e9_6 s allSeen xs⟩
example : tests check_f1bcee1d83e9_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第九条（节选）　县（市）、区人民政府应从预算内基本建设投资中划拨一定比例的科研基本建设费，用于科研基础设施建设。
义务履行逐份记录核对
-/
def check_f1bcee1d83e9_9 : Rule :=
  ⟨"县（市）、区人民政府", .duty, "从预算内基本建设投资中划拨一定比例的科研基本建设费，用于科研基础设施建设"⟩
theorem rule_f1bcee1d83e9_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1bcee1d83e9_9 s allSeen xs = positive check_f1bcee1d83e9_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1bcee1d83e9_9 x) ∧
    (review check_f1bcee1d83e9_9 s allSeen xs = negative check_f1bcee1d83e9_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1bcee1d83e9_9 xs = .no) :=
  ⟨positive_iff check_f1bcee1d83e9_9 s allSeen xs, negative_iff check_f1bcee1d83e9_9 s allSeen xs⟩
example : tests check_f1bcee1d83e9_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第十二条（节选）　政府有关部门应在生产建设和发展资金中安排一定比例的资金，用于本系统、本行业科学技术的研究与开发、科技成果的推广与应用。
义务履行逐份记录核对
-/
def check_f1bcee1d83e9_12 : Rule :=
  ⟨"政府有关部门", .duty, "在生产建设和发展资金中安排一定比例的资金，用于本系统、本行业科学技术的研究与开发、科技成果的推广与应用"⟩
theorem rule_f1bcee1d83e9_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1bcee1d83e9_12 s allSeen xs = positive check_f1bcee1d83e9_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1bcee1d83e9_12 x) ∧
    (review check_f1bcee1d83e9_12 s allSeen xs = negative check_f1bcee1d83e9_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1bcee1d83e9_12 xs = .no) :=
  ⟨positive_iff check_f1bcee1d83e9_12 s allSeen xs, negative_iff check_f1bcee1d83e9_12 s allSeen xs⟩
example : tests check_f1bcee1d83e9_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第十五条（节选）　金融机构应按规定投放科技贷款。
义务履行逐份记录核对
-/
def check_f1bcee1d83e9_15 : Rule :=
  ⟨"金融机构", .duty, "按规定投放科技贷款"⟩
theorem rule_f1bcee1d83e9_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1bcee1d83e9_15 s allSeen xs = positive check_f1bcee1d83e9_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1bcee1d83e9_15 x) ∧
    (review check_f1bcee1d83e9_15 s allSeen xs = negative check_f1bcee1d83e9_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1bcee1d83e9_15 xs = .no) :=
  ⟨positive_iff check_f1bcee1d83e9_15 s allSeen xs, negative_iff check_f1bcee1d83e9_15 s allSeen xs⟩
example : tests check_f1bcee1d83e9_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十二条（节选）　科学技术行政部门应会同有关部门做好科技贷款项目的立项和管理工作。
义务履行逐份记录核对
-/
def check_f1bcee1d83e9_32 : Rule :=
  ⟨"科学技术行政部门", .duty, "会同有关部门做好科技贷款项目的立项和管理工作"⟩
theorem rule_f1bcee1d83e9_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1bcee1d83e9_32 s allSeen xs = positive check_f1bcee1d83e9_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1bcee1d83e9_32 x) ∧
    (review check_f1bcee1d83e9_32 s allSeen xs = negative check_f1bcee1d83e9_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1bcee1d83e9_32 xs = .no) :=
  ⟨positive_iff check_f1bcee1d83e9_32 s allSeen xs, negative_iff check_f1bcee1d83e9_32 s allSeen xs⟩
example : tests check_f1bcee1d83e9_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二十九条（节选）　科普工作者应具备相应专业技术知识或经过专业知识培训。
义务履行逐份记录核对
-/
def check_0ed205d25778_29 : Rule :=
  ⟨"科普工作者", .duty, "具备相应专业技术知识或经过专业知识培训"⟩
theorem rule_0ed205d25778_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_0ed205d25778_29 s allSeen xs = positive check_0ed205d25778_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0ed205d25778_29 x) ∧
    (review check_0ed205d25778_29 s allSeen xs = negative check_0ed205d25778_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0ed205d25778_29 xs = .no) :=
  ⟨positive_iff check_0ed205d25778_29 s allSeen xs, negative_iff check_0ed205d25778_29 s allSeen xs⟩
example : tests check_0ed205d25778_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第四十三条（节选）　有关上级主管部门和单位应当作出处理。
义务履行逐份记录核对
-/
def check_0ed205d25778_43 : Rule :=
  ⟨"有关上级主管部门和单位", .duty, "作出处理"⟩
theorem rule_0ed205d25778_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_0ed205d25778_43 s allSeen xs = positive check_0ed205d25778_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0ed205d25778_43 x) ∧
    (review check_0ed205d25778_43 s allSeen xs = negative check_0ed205d25778_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0ed205d25778_43 xs = .no) :=
  ⟨positive_iff check_0ed205d25778_43 s allSeen xs, negative_iff check_0ed205d25778_43 s allSeen xs⟩
example : tests check_0ed205d25778_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
