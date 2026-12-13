import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第三条（节选）　省人大人事委员会和人大常委会、地区人大工委工作机构和办事机构应当为代表建议、批评和意见的提出和办理工作提供服务。
义务履行逐份记录核对
-/
def check_9ec88050963a_3 : Rule :=
  ⟨"省人大人事委员会和人大常委会、地区人大工委工作机构和办事机构", .duty, "为代表建议、批评和意见的提出和办理工作提供服务"⟩
theorem rule_9ec88050963a_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ec88050963a_3 s allSeen xs = positive check_9ec88050963a_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ec88050963a_3 x) ∧
    (review check_9ec88050963a_3 s allSeen xs = negative check_9ec88050963a_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ec88050963a_3 xs = .no) :=
  ⟨positive_iff check_9ec88050963a_3 s allSeen xs, negative_iff check_9ec88050963a_3 s allSeen xs⟩
example : tests check_9ec88050963a_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第十一条（节选）　省人民代表大会及其常务委员会，应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
义务履行逐份记录核对
-/
def check_56ec4f7d4708_11 : Rule :=
  ⟨"省人民代表大会及其常务委员会", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性"⟩
theorem rule_56ec4f7d4708_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_56ec4f7d4708_11 s allSeen xs = positive check_56ec4f7d4708_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_56ec4f7d4708_11 x) ∧
    (review check_56ec4f7d4708_11 s allSeen xs = negative check_56ec4f7d4708_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_56ec4f7d4708_11 xs = .no) :=
  ⟨positive_iff check_56ec4f7d4708_11 s allSeen xs, negative_iff check_56ec4f7d4708_11 s allSeen xs⟩
example : tests check_56ec4f7d4708_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八十八条（节选）　但执行机关应当向常务委员会及时报告。
义务履行逐份记录核对
-/
def check_56ec4f7d4708_88 : Rule :=
  ⟨"但执行机关", .duty, "向常务委员会及时报告"⟩
theorem rule_56ec4f7d4708_88 (s allSeen : Fact) (xs : List Entry) :
    (review check_56ec4f7d4708_88 s allSeen xs = positive check_56ec4f7d4708_88.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_56ec4f7d4708_88 x) ∧
    (review check_56ec4f7d4708_88 s allSeen xs = negative check_56ec4f7d4708_88.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_56ec4f7d4708_88 xs = .no) :=
  ⟨positive_iff check_56ec4f7d4708_88 s allSeen xs, negative_iff check_56ec4f7d4708_88 s allSeen xs⟩
example : tests check_56ec4f7d4708_88 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十三条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院可以向省人大常委会提出对本条例第六条至第九条所列国家机关工作人员的撤职案。
可选行为逐份记录核对
-/
def check_95416d903dba_13 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院", .permission, "向省人大常委会提出对本条例第六条至第九条所列国家机关工作人员的撤职案"⟩
theorem rule_95416d903dba_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_95416d903dba_13 s allSeen xs = positive check_95416d903dba_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_95416d903dba_13 x) ∧
    (review check_95416d903dba_13 s allSeen xs = negative check_95416d903dba_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_95416d903dba_13 xs = .no) :=
  ⟨positive_iff check_95416d903dba_13 s allSeen xs, negative_iff check_95416d903dba_13 s allSeen xs⟩
example : tests check_95416d903dba_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第三十七条（节选）　常务委员会办公厅应当在常务委员会举行会议前，将专项工作报告、调研报告及时送交常务委员会组成人员。
义务履行逐份记录核对
-/
def check_7e6495edd671_37 : Rule :=
  ⟨"常务委员会办公厅", .duty, "在常务委员会举行会议前，将专项工作报告、调研报告及时送交常务委员会组成人员"⟩
theorem rule_7e6495edd671_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_7e6495edd671_37 s allSeen xs = positive check_7e6495edd671_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7e6495edd671_37 x) ∧
    (review check_7e6495edd671_37 s allSeen xs = negative check_7e6495edd671_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7e6495edd671_37 xs = .no) :=
  ⟨positive_iff check_7e6495edd671_37 s allSeen xs, negative_iff check_7e6495edd671_37 s allSeen xs⟩
example : tests check_7e6495edd671_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十九条（节选）　常务委员会组成人员应当在会前深入了解议题相关情况，听取有关方面意见，做好发言准备。
义务履行逐份记录核对
-/
def check_7e6495edd671_49 : Rule :=
  ⟨"常务委员会组成人员", .duty, "在会前深入了解议题相关情况，听取有关方面意见，做好发言准备"⟩
theorem rule_7e6495edd671_49 (s allSeen : Fact) (xs : List Entry) :
    (review check_7e6495edd671_49 s allSeen xs = positive check_7e6495edd671_49.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7e6495edd671_49 x) ∧
    (review check_7e6495edd671_49 s allSeen xs = negative check_7e6495edd671_49.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7e6495edd671_49 xs = .no) :=
  ⟨positive_iff check_7e6495edd671_49 s allSeen xs, negative_iff check_7e6495edd671_49 s allSeen xs⟩
example : tests check_7e6495edd671_49 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第十二条（节选）　代表团可以分设若干代表小组，代表团团长或者副团长组织代表小组会议推选小组召集人。
可选行为逐份记录核对
-/
def check_812790524f39_12 : Rule :=
  ⟨"代表团", .permission, "分设若干代表小组，代表团团长或者副团长组织代表小组会议推选小组召集人"⟩
theorem rule_812790524f39_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_812790524f39_12 s allSeen xs = positive check_812790524f39_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_812790524f39_12 x) ∧
    (review check_812790524f39_12 s allSeen xs = negative check_812790524f39_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_812790524f39_12 xs = .no) :=
  ⟨positive_iff check_812790524f39_12 s allSeen xs, negative_iff check_812790524f39_12 s allSeen xs⟩
example : tests check_812790524f39_12 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第五条（节选）　企业、事业单位应当支持和保障职工通过职工代表大会行使民主管理权利。
义务履行逐份记录核对
-/
def check_6093593b1cdf_5 : Rule :=
  ⟨"企业、事业单位", .duty, "支持和保障职工通过职工代表大会行使民主管理权利"⟩
theorem rule_6093593b1cdf_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_6093593b1cdf_5 s allSeen xs = positive check_6093593b1cdf_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6093593b1cdf_5 x) ∧
    (review check_6093593b1cdf_5 s allSeen xs = negative check_6093593b1cdf_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6093593b1cdf_5 xs = .no) :=
  ⟨positive_iff check_6093593b1cdf_5 s allSeen xs, negative_iff check_6093593b1cdf_5 s allSeen xs⟩
example : tests check_6093593b1cdf_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第八十四条（节选）　监察机关、检察机关应当对损害营商环境的行为依法履行监督职责，及时查处损害营商环境的案件。
义务履行逐份记录核对
-/
def check_d525f3e32ae3_84 : Rule :=
  ⟨"监察机关、检察机关", .duty, "对损害营商环境的行为依法履行监督职责，及时查处损害营商环境的案件"⟩
theorem rule_d525f3e32ae3_84 (s allSeen : Fact) (xs : List Entry) :
    (review check_d525f3e32ae3_84 s allSeen xs = positive check_d525f3e32ae3_84.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d525f3e32ae3_84 x) ∧
    (review check_d525f3e32ae3_84 s allSeen xs = negative check_d525f3e32ae3_84.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d525f3e32ae3_84 xs = .no) :=
  ⟨positive_iff check_d525f3e32ae3_84 s allSeen xs, negative_iff check_d525f3e32ae3_84 s allSeen xs⟩
example : tests check_d525f3e32ae3_84 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第十三条（节选）　体育活动经营者和专业人员，应当在核定项目范围内从事体育经营活动。
义务履行逐份记录核对
-/
def check_cb96892ab8e8_13 : Rule :=
  ⟨"体育活动经营者和专业人员", .duty, "在核定项目范围内从事体育经营活动"⟩
theorem rule_cb96892ab8e8_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_cb96892ab8e8_13 s allSeen xs = positive check_cb96892ab8e8_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cb96892ab8e8_13 x) ∧
    (review check_cb96892ab8e8_13 s allSeen xs = negative check_cb96892ab8e8_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cb96892ab8e8_13 xs = .no) :=
  ⟨positive_iff check_cb96892ab8e8_13 s allSeen xs, negative_iff check_cb96892ab8e8_13 s allSeen xs⟩
example : tests check_cb96892ab8e8_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第二十六条（节选）　水泥、预拌混凝土和预拌砂浆的生产、运输、中转单位以及工程建设和施工单位，应当配置与生产、运输、中转相适应的设施、设备，保证散装水泥、预拌混凝土和预拌砂浆的有效使用。
义务履行逐份记录核对
-/
def check_7511d632e827_26 : Rule :=
  ⟨"水泥、预拌混凝土和预拌砂浆的生产、运输、中转单位以及工程建设和施工单位", .duty, "配置与生产、运输、中转相适应的设施、设备，保证散装水泥、预拌混凝土和预拌砂浆的有效使用"⟩
theorem rule_7511d632e827_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_7511d632e827_26 s allSeen xs = positive check_7511d632e827_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7511d632e827_26 x) ∧
    (review check_7511d632e827_26 s allSeen xs = negative check_7511d632e827_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7511d632e827_26 xs = .no) :=
  ⟨positive_iff check_7511d632e827_26 s allSeen xs, negative_iff check_7511d632e827_26 s allSeen xs⟩
example : tests check_7511d632e827_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第二十九条（节选）　预拌混凝土、预拌砂浆生产企业和水泥制品企业，应当全部使用散装水泥。
义务履行逐份记录核对
-/
def check_7511d632e827_29 : Rule :=
  ⟨"预拌混凝土、预拌砂浆生产企业和水泥制品企业", .duty, "全部使用散装水泥"⟩
theorem rule_7511d632e827_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_7511d632e827_29 s allSeen xs = positive check_7511d632e827_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7511d632e827_29 x) ∧
    (review check_7511d632e827_29 s allSeen xs = negative check_7511d632e827_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7511d632e827_29 xs = .no) :=
  ⟨positive_iff check_7511d632e827_29 s allSeen xs, negative_iff check_7511d632e827_29 s allSeen xs⟩
example : tests check_7511d632e827_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第十八条（节选）　交通、市政等部门应当在高速公路、干线公路、城市道路等交通线路上，设置标准化的旅游交通标识牌、重要景区（点）指示牌。
义务履行逐份记录核对
-/
def check_1d49744e4d96_18 : Rule :=
  ⟨"交通、市政等部门", .duty, "在高速公路、干线公路、城市道路等交通线路上，设置标准化的旅游交通标识牌、重要景区（点）指示牌"⟩
theorem rule_1d49744e4d96_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_1d49744e4d96_18 s allSeen xs = positive check_1d49744e4d96_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1d49744e4d96_18 x) ∧
    (review check_1d49744e4d96_18 s allSeen xs = negative check_1d49744e4d96_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1d49744e4d96_18 xs = .no) :=
  ⟨positive_iff check_1d49744e4d96_18 s allSeen xs, negative_iff check_1d49744e4d96_18 s allSeen xs⟩
example : tests check_1d49744e4d96_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第二十三条（节选）　市、县人民政府绿化委员会办公室应当将本行政区域每年义务植树完成情况报上一级人民政府绿化委员会办公室。
义务履行逐份记录核对
-/
def check_b4b01a578af5_23 : Rule :=
  ⟨"市、县人民政府绿化委员会办公室", .duty, "将本行政区域每年义务植树完成情况报上一级人民政府绿化委员会办公室"⟩
theorem rule_b4b01a578af5_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_b4b01a578af5_23 s allSeen xs = positive check_b4b01a578af5_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b4b01a578af5_23 x) ∧
    (review check_b4b01a578af5_23 s allSeen xs = negative check_b4b01a578af5_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b4b01a578af5_23 xs = .no) :=
  ⟨positive_iff check_b4b01a578af5_23 s allSeen xs, negative_iff check_b4b01a578af5_23 s allSeen xs⟩
example : tests check_b4b01a578af5_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第三十六条（节选）　省交通主管部门应加强对收费公路的管理。
义务履行逐份记录核对
-/
def check_847340ced319_36 : Rule :=
  ⟨"省交通主管部门", .duty, "加强对收费公路的管理"⟩
theorem rule_847340ced319_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_847340ced319_36 s allSeen xs = positive check_847340ced319_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_847340ced319_36 x) ∧
    (review check_847340ced319_36 s allSeen xs = negative check_847340ced319_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_847340ced319_36 xs = .no) :=
  ⟨positive_iff check_847340ced319_36 s allSeen xs, negative_iff check_847340ced319_36 s allSeen xs⟩
example : tests check_847340ced319_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第十七条（节选）　有关部门、金融机构应当予以协助。
义务履行逐份记录核对
-/
def check_b8a8b0246b34_17 : Rule :=
  ⟨"有关部门、金融机构", .duty, "予以协助"⟩
theorem rule_b8a8b0246b34_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_b8a8b0246b34_17 s allSeen xs = positive check_b8a8b0246b34_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b8a8b0246b34_17 x) ∧
    (review check_b8a8b0246b34_17 s allSeen xs = negative check_b8a8b0246b34_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b8a8b0246b34_17 xs = .no) :=
  ⟨positive_iff check_b8a8b0246b34_17 s allSeen xs, negative_iff check_b8a8b0246b34_17 s allSeen xs⟩
example : tests check_b8a8b0246b34_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第十九条（节选）　内部审计机构或者人员应当拟订当年审计项目计划，报单位负责人批准后实施。
义务履行逐份记录核对
-/
def check_b8a8b0246b34_19 : Rule :=
  ⟨"内部审计机构或者人员", .duty, "拟订当年审计项目计划，报单位负责人批准后实施"⟩
theorem rule_b8a8b0246b34_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_b8a8b0246b34_19 s allSeen xs = positive check_b8a8b0246b34_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b8a8b0246b34_19 x) ∧
    (review check_b8a8b0246b34_19 s allSeen xs = negative check_b8a8b0246b34_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b8a8b0246b34_19 xs = .no) :=
  ⟨positive_iff check_b8a8b0246b34_19 s allSeen xs, negative_iff check_b8a8b0246b34_19 s allSeen xs⟩
example : tests check_b8a8b0246b34_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第五条（节选）　村民委员会应当在乡（镇）人民政府的指导下，协助做好本村村道的建设、养护和保护的相关工作。
义务履行逐份记录核对
-/
def check_9f51e910a6a9_5 : Rule :=
  ⟨"村民委员会", .duty, "在乡（镇）人民政府的指导下，协助做好本村村道的建设、养护和保护的相关工作"⟩
theorem rule_9f51e910a6a9_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_9f51e910a6a9_5 s allSeen xs = positive check_9f51e910a6a9_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9f51e910a6a9_5 x) ∧
    (review check_9f51e910a6a9_5 s allSeen xs = negative check_9f51e910a6a9_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9f51e910a6a9_5 xs = .no) :=
  ⟨positive_iff check_9f51e910a6a9_5 s allSeen xs, negative_iff check_9f51e910a6a9_5 s allSeen xs⟩
example : tests check_9f51e910a6a9_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第三十三条（节选）　县（市、区）、乡（镇、街道办事处）农村经济服务机构应当通过集体资产信息化管理，为农村集体经济组织登记管理、成员备案、资产和股权管理等提供服务。
义务履行逐份记录核对
-/
def check_dfdb2f762c2a_33 : Rule :=
  ⟨"县（市、区）、乡（镇、街道办事处）农村经济服务机构", .duty, "通过集体资产信息化管理，为农村集体经济组织登记管理、成员备案、资产和股权管理等提供服务"⟩
theorem rule_dfdb2f762c2a_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_dfdb2f762c2a_33 s allSeen xs = positive check_dfdb2f762c2a_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dfdb2f762c2a_33 x) ∧
    (review check_dfdb2f762c2a_33 s allSeen xs = negative check_dfdb2f762c2a_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dfdb2f762c2a_33 xs = .no) :=
  ⟨positive_iff check_dfdb2f762c2a_33 s allSeen xs, negative_iff check_dfdb2f762c2a_33 s allSeen xs⟩
example : tests check_dfdb2f762c2a_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二十五条（节选）　驻在县级行政区域内的国家、省、市（地）属的企业事业单位，应参加县级人民代表大会代表的选举。
义务履行逐份记录核对
-/
def check_187968d4aeae_25 : Rule :=
  ⟨"驻在县级行政区域内的国家、省、市（地）属的企业事业单位", .duty, "参加县级人民代表大会代表的选举"⟩
theorem rule_187968d4aeae_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_187968d4aeae_25 s allSeen xs = positive check_187968d4aeae_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_187968d4aeae_25 x) ∧
    (review check_187968d4aeae_25 s allSeen xs = negative check_187968d4aeae_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_187968d4aeae_25 xs = .no) :=
  ⟨positive_iff check_187968d4aeae_25 s allSeen xs, negative_iff check_187968d4aeae_25 s allSeen xs⟩
example : tests check_187968d4aeae_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十二条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会、文学艺术界联合会、作家协会、残疾人联合会等人民团体应当按照哲学社会科学普及规划和计划，结合服务对象的特点开展哲学社会科学普及活动。
义务履行逐份记录核对
-/
def check_0f36afe8b8b3_22 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、科学技术协会、文学艺术界联合会、作家协会、残疾人联合会等人民团体", .duty, "按照哲学社会科学普及规划和计划，结合服务对象的特点开展哲学社会科学普及活动"⟩
theorem rule_0f36afe8b8b3_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_0f36afe8b8b3_22 s allSeen xs = positive check_0f36afe8b8b3_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0f36afe8b8b3_22 x) ∧
    (review check_0f36afe8b8b3_22 s allSeen xs = negative check_0f36afe8b8b3_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0f36afe8b8b3_22 xs = .no) :=
  ⟨positive_iff check_0f36afe8b8b3_22 s allSeen xs, negative_iff check_0f36afe8b8b3_22 s allSeen xs⟩
example : tests check_0f36afe8b8b3_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第四条（节选）　代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_84ad85b43a94_4 : Rule :=
  ⟨"代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_84ad85b43a94_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_84ad85b43a94_4 s allSeen xs = positive check_84ad85b43a94_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84ad85b43a94_4 x) ∧
    (review check_84ad85b43a94_4 s allSeen xs = negative check_84ad85b43a94_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84ad85b43a94_4 xs = .no) :=
  ⟨positive_iff check_84ad85b43a94_4 s allSeen xs, negative_iff check_84ad85b43a94_4 s allSeen xs⟩
example : tests check_84ad85b43a94_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第三十八条（节选）　供热单位的司炉、维修和专业技术人员，应当经有关部门培训合格后，持证上岗。
义务履行逐份记录核对
-/
def check_4e963ceef32e_38 : Rule :=
  ⟨"供热单位的司炉、维修和专业技术人员", .duty, "经有关部门培训合格后，持证上岗"⟩
theorem rule_4e963ceef32e_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_4e963ceef32e_38 s allSeen xs = positive check_4e963ceef32e_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4e963ceef32e_38 x) ∧
    (review check_4e963ceef32e_38 s allSeen xs = negative check_4e963ceef32e_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4e963ceef32e_38 xs = .no) :=
  ⟨positive_iff check_4e963ceef32e_38 s allSeen xs, negative_iff check_4e963ceef32e_38 s allSeen xs⟩
example : tests check_4e963ceef32e_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第十一条（节选）　开发企业应当根据取得的资质等级承担相应的房地产开发项目（以下简称开发项目）。
义务履行逐份记录核对
-/
def check_cd1a5c8936f2_11 : Rule :=
  ⟨"开发企业", .duty, "根据取得的资质等级承担相应的房地产开发项目（以下简称开发项目）"⟩
theorem rule_cd1a5c8936f2_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_cd1a5c8936f2_11 s allSeen xs = positive check_cd1a5c8936f2_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cd1a5c8936f2_11 x) ∧
    (review check_cd1a5c8936f2_11 s allSeen xs = negative check_cd1a5c8936f2_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cd1a5c8936f2_11 xs = .no) :=
  ⟨positive_iff check_cd1a5c8936f2_11 s allSeen xs, negative_iff check_cd1a5c8936f2_11 s allSeen xs⟩
example : tests check_cd1a5c8936f2_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第二十七条（节选）　城市人民政府可以根据本条例制定具体实施办法。
可选行为逐份记录核对
-/
def check_b7c3712e1ee0_27 : Rule :=
  ⟨"城市人民政府", .permission, "根据本条例制定具体实施办法"⟩
theorem rule_b7c3712e1ee0_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7c3712e1ee0_27 s allSeen xs = positive check_b7c3712e1ee0_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7c3712e1ee0_27 x) ∧
    (review check_b7c3712e1ee0_27 s allSeen xs = negative check_b7c3712e1ee0_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7c3712e1ee0_27 xs = .no) :=
  ⟨positive_iff check_b7c3712e1ee0_27 s allSeen xs, negative_iff check_b7c3712e1ee0_27 s allSeen xs⟩
example : tests check_b7c3712e1ee0_27 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十九条（节选）　房产经营单位应保持房屋的门窗、烟囱、采暖、照明设施完好和室内上水、下水管道畅通，保证采暖期间室内的适宜温度。
义务履行逐份记录核对
-/
def check_3cb78e362f64_29 : Rule :=
  ⟨"房产经营单位", .duty, "保持房屋的门窗、烟囱、采暖、照明设施完好和室内上水、下水管道畅通，保证采暖期间室内的适宜温度"⟩
theorem rule_3cb78e362f64_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_3cb78e362f64_29 s allSeen xs = positive check_3cb78e362f64_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3cb78e362f64_29 x) ∧
    (review check_3cb78e362f64_29 s allSeen xs = negative check_3cb78e362f64_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3cb78e362f64_29 xs = .no) :=
  ⟨positive_iff check_3cb78e362f64_29 s allSeen xs, negative_iff check_3cb78e362f64_29 s allSeen xs⟩
example : tests check_3cb78e362f64_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第五十六条（节选）　重点区域内城市建成区及其周边的重污染企业，应当有计划地逐步搬迁、改造或者转型退出。
义务履行逐份记录核对
-/
def check_97badc8bd6e7_56 : Rule :=
  ⟨"重点区域内城市建成区及其周边的重污染企业", .duty, "有计划地逐步搬迁、改造或者转型退出"⟩
theorem rule_97badc8bd6e7_56 (s allSeen : Fact) (xs : List Entry) :
    (review check_97badc8bd6e7_56 s allSeen xs = positive check_97badc8bd6e7_56.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97badc8bd6e7_56 x) ∧
    (review check_97badc8bd6e7_56 s allSeen xs = negative check_97badc8bd6e7_56.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97badc8bd6e7_56 xs = .no) :=
  ⟨positive_iff check_97badc8bd6e7_56 s allSeen xs, negative_iff check_97badc8bd6e7_56 s allSeen xs⟩
example : tests check_97badc8bd6e7_56 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位应当积极培养、选拔和任用女干部,并有适当数量的妇女担任领导成员。
义务履行逐份记录核对
-/
def check_2e9ac0e0265f_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", .duty, "积极培养、选拔和任用女干部,并有适当数量的妇女担任领导成员"⟩
theorem rule_2e9ac0e0265f_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_2e9ac0e0265f_8 s allSeen xs = positive check_2e9ac0e0265f_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2e9ac0e0265f_8 x) ∧
    (review check_2e9ac0e0265f_8 s allSeen xs = negative check_2e9ac0e0265f_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2e9ac0e0265f_8 xs = .no) :=
  ⟨positive_iff check_2e9ac0e0265f_8 s allSeen xs, negative_iff check_2e9ac0e0265f_8 s allSeen xs⟩
example : tests check_2e9ac0e0265f_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第十二条（节选）　各级人民政府、社会和学校应当创造条件，保证贫困、残疾和流动人口中适龄女性儿童少年完成义务教育。
义务履行逐份记录核对
-/
def check_2e9ac0e0265f_12 : Rule :=
  ⟨"各级人民政府、社会和学校", .duty, "创造条件，保证贫困、残疾和流动人口中适龄女性儿童少年完成义务教育"⟩
theorem rule_2e9ac0e0265f_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_2e9ac0e0265f_12 s allSeen xs = positive check_2e9ac0e0265f_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2e9ac0e0265f_12 x) ∧
    (review check_2e9ac0e0265f_12 s allSeen xs = negative check_2e9ac0e0265f_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2e9ac0e0265f_12 xs = .no) :=
  ⟨positive_iff check_2e9ac0e0265f_12 s allSeen xs, negative_iff check_2e9ac0e0265f_12 s allSeen xs⟩
example : tests check_2e9ac0e0265f_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第十三条（节选）　上级人民政府及其职能部门应当逐步提高财政扶贫资金、以工代赈资金、扶贫信贷资金用于民族自治地方的比例；
义务履行逐份记录核对
-/
def check_4304734b002e_13 : Rule :=
  ⟨"上级人民政府及其职能部门", .duty, "逐步提高财政扶贫资金、以工代赈资金、扶贫信贷资金用于民族自治地方的比例"⟩
theorem rule_4304734b002e_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_4304734b002e_13 s allSeen xs = positive check_4304734b002e_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4304734b002e_13 x) ∧
    (review check_4304734b002e_13 s allSeen xs = negative check_4304734b002e_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4304734b002e_13 xs = .no) :=
  ⟨positive_iff check_4304734b002e_13 s allSeen xs, negative_iff check_4304734b002e_13 s allSeen xs⟩
example : tests check_4304734b002e_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第五十五条（节选）　省、设区的市级人民政府及有关部门应当在风险可控前提下推动发展数字金融，引导和支持新一代信息技术在支付结算、信贷融资、保险业务、征信服务等金融领域融合应用，推动金融业数字化发展。
义务履行逐份记录核对
-/
def check_40d861e5aaf1_55 : Rule :=
  ⟨"省、设区的市级人民政府及有关部门", .duty, "在风险可控前提下推动发展数字金融，引导和支持新一代信息技术在支付结算、信贷融资、保险业务、征信服务等金融领域融合应用，推动金融业数字化发展"⟩
theorem rule_40d861e5aaf1_55 (s allSeen : Fact) (xs : List Entry) :
    (review check_40d861e5aaf1_55 s allSeen xs = positive check_40d861e5aaf1_55.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_40d861e5aaf1_55 x) ∧
    (review check_40d861e5aaf1_55 s allSeen xs = negative check_40d861e5aaf1_55.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_40d861e5aaf1_55 xs = .no) :=
  ⟨positive_iff check_40d861e5aaf1_55 s allSeen xs, negative_iff check_40d861e5aaf1_55 s allSeen xs⟩
example : tests check_40d861e5aaf1_55 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第三十七条（节选）　省人民政府机关事务主管部门可以根据本条例，结合工作实际，会同有关部门制定机关事务具体管理措施。
可选行为逐份记录核对
-/
def check_cfbe950072cf_37 : Rule :=
  ⟨"省人民政府机关事务主管部门", .permission, "根据本条例，结合工作实际，会同有关部门制定机关事务具体管理措施"⟩
theorem rule_cfbe950072cf_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_cfbe950072cf_37 s allSeen xs = positive check_cfbe950072cf_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cfbe950072cf_37 x) ∧
    (review check_cfbe950072cf_37 s allSeen xs = negative check_cfbe950072cf_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cfbe950072cf_37 xs = .no) :=
  ⟨positive_iff check_cfbe950072cf_37 s allSeen xs, negative_iff check_cfbe950072cf_37 s allSeen xs⟩
example : tests check_cfbe950072cf_37 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第三十二条（节选）　营利性教育培训服务经营者，应当向消费者提供经营地址、联系方式、相关资质证明、服务的数量和质量、价款或者费用、履行期限和方式等信息。
义务履行逐份记录核对
-/
def check_5f56872ff003_32 : Rule :=
  ⟨"营利性教育培训服务经营者", .duty, "向消费者提供经营地址、联系方式、相关资质证明、服务的数量和质量、价款或者费用、履行期限和方式等信息"⟩
theorem rule_5f56872ff003_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f56872ff003_32 s allSeen xs = positive check_5f56872ff003_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f56872ff003_32 x) ∧
    (review check_5f56872ff003_32 s allSeen xs = negative check_5f56872ff003_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f56872ff003_32 xs = .no) :=
  ⟨positive_iff check_5f56872ff003_32 s allSeen xs, negative_iff check_5f56872ff003_32 s allSeen xs⟩
example : tests check_5f56872ff003_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第三十一条（节选）　影视生产、发行和放映单位应当制作、发行、放映科普影视作品。
义务履行逐份记录核对
-/
def check_5fb3084b58f7_31 : Rule :=
  ⟨"影视生产、发行和放映单位", .duty, "制作、发行、放映科普影视作品"⟩
theorem rule_5fb3084b58f7_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_5fb3084b58f7_31 s allSeen xs = positive check_5fb3084b58f7_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5fb3084b58f7_31 x) ∧
    (review check_5fb3084b58f7_31 s allSeen xs = negative check_5fb3084b58f7_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5fb3084b58f7_31 xs = .no) :=
  ⟨positive_iff check_5fb3084b58f7_31 s allSeen xs, negative_iff check_5fb3084b58f7_31 s allSeen xs⟩
example : tests check_5fb3084b58f7_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四十五条（节选）　县级以上人民政府、科学技术协会和有关单位应当对在科普工作中作出突出贡献的组织和个人给予表彰和奖励。
义务履行逐份记录核对
-/
def check_5fb3084b58f7_45 : Rule :=
  ⟨"县级以上人民政府、科学技术协会和有关单位", .duty, "对在科普工作中作出突出贡献的组织和个人给予表彰和奖励"⟩
theorem rule_5fb3084b58f7_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_5fb3084b58f7_45 s allSeen xs = positive check_5fb3084b58f7_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5fb3084b58f7_45 x) ∧
    (review check_5fb3084b58f7_45 s allSeen xs = negative check_5fb3084b58f7_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5fb3084b58f7_45 xs = .no) :=
  ⟨positive_iff check_5fb3084b58f7_45 s allSeen xs, negative_iff check_5fb3084b58f7_45 s allSeen xs⟩
example : tests check_5fb3084b58f7_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第八条（节选）　省林业草原主管部门应当在有关网站向社会公示相关信息。
义务履行逐份记录核对
-/
def check_1ee7c0d77968_8 : Rule :=
  ⟨"省林业草原主管部门", .duty, "在有关网站向社会公示相关信息"⟩
theorem rule_1ee7c0d77968_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_1ee7c0d77968_8 s allSeen xs = positive check_1ee7c0d77968_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1ee7c0d77968_8 x) ∧
    (review check_1ee7c0d77968_8 s allSeen xs = negative check_1ee7c0d77968_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1ee7c0d77968_8 xs = .no) :=
  ⟨positive_iff check_1ee7c0d77968_8 s allSeen xs, negative_iff check_1ee7c0d77968_8 s allSeen xs⟩
example : tests check_1ee7c0d77968_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第十八条（节选）　职工一方和用人单位可以依据第十七条规定的事项签订集体合同，或者就其中某项内容签订专项集体合同。
可选行为逐份记录核对
-/
def check_13379cd1c1cf_18 : Rule :=
  ⟨"职工一方和用人单位", .permission, "依据第十七条规定的事项签订集体合同，或者就其中某项内容签订专项集体合同"⟩
theorem rule_13379cd1c1cf_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_13379cd1c1cf_18 s allSeen xs = positive check_13379cd1c1cf_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_13379cd1c1cf_18 x) ∧
    (review check_13379cd1c1cf_18 s allSeen xs = negative check_13379cd1c1cf_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_13379cd1c1cf_18 xs = .no) :=
  ⟨positive_iff check_13379cd1c1cf_18 s allSeen xs, negative_iff check_13379cd1c1cf_18 s allSeen xs⟩
example : tests check_13379cd1c1cf_18 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第三十二条（节选）　乡镇、街道、社区等工会组织以及县级以下区域内建筑业、采矿业、餐饮服务业等行业工会组织可以与企业方面代表订立行业性集体合同，或者订立区域性集体合同。
可选行为逐份记录核对
-/
def check_13379cd1c1cf_32 : Rule :=
  ⟨"乡镇、街道、社区等工会组织以及县级以下区域内建筑业、采矿业、餐饮服务业等行业工会组织", .permission, "与企业方面代表订立行业性集体合同，或者订立区域性集体合同"⟩
theorem rule_13379cd1c1cf_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_13379cd1c1cf_32 s allSeen xs = positive check_13379cd1c1cf_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_13379cd1c1cf_32 x) ∧
    (review check_13379cd1c1cf_32 s allSeen xs = negative check_13379cd1c1cf_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_13379cd1c1cf_32 xs = .no) :=
  ⟨positive_iff check_13379cd1c1cf_32 s allSeen xs, negative_iff check_13379cd1c1cf_32 s allSeen xs⟩
example : tests check_13379cd1c1cf_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第十七条（节选）　相关单位和人员不得隐瞒、拒绝或者阻挠。
禁止行为逐份记录核对
-/
def check_0060519ef94d_17 : Rule :=
  ⟨"相关单位和人员", .ban, "隐瞒、拒绝或者阻挠"⟩
theorem rule_0060519ef94d_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_0060519ef94d_17 s allSeen xs = positive check_0060519ef94d_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0060519ef94d_17 x) ∧
    (review check_0060519ef94d_17 s allSeen xs = negative check_0060519ef94d_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0060519ef94d_17 xs = .no) :=
  ⟨positive_iff check_0060519ef94d_17 s allSeen xs, negative_iff check_0060519ef94d_17 s allSeen xs⟩
example : tests check_0060519ef94d_17 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第七条（节选）　省交通运输行政主管部门应当设置并公布服务、监督电话。
义务履行逐份记录核对
-/
def check_41a05fc83c29_7 : Rule :=
  ⟨"省交通运输行政主管部门", .duty, "设置并公布服务、监督电话"⟩
theorem rule_41a05fc83c29_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_41a05fc83c29_7 s allSeen xs = positive check_41a05fc83c29_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_41a05fc83c29_7 x) ∧
    (review check_41a05fc83c29_7 s allSeen xs = negative check_41a05fc83c29_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_41a05fc83c29_7 xs = .no) :=
  ⟨positive_iff check_41a05fc83c29_7 s allSeen xs, negative_iff check_41a05fc83c29_7 s allSeen xs⟩
example : tests check_41a05fc83c29_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第十六条（节选）　高速公路管理机构、高速公路经营企业应当在收费站的显著位置，设置载有收费站名称、收费单位、收费标准、收费起止年限、审批机关和监督电话等内容的公示牌，接受社会监督。
义务履行逐份记录核对
-/
def check_41a05fc83c29_16 : Rule :=
  ⟨"高速公路管理机构、高速公路经营企业", .duty, "在收费站的显著位置，设置载有收费站名称、收费单位、收费标准、收费起止年限、审批机关和监督电话等内容的公示牌，接受社会监督"⟩
theorem rule_41a05fc83c29_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_41a05fc83c29_16 s allSeen xs = positive check_41a05fc83c29_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_41a05fc83c29_16 x) ∧
    (review check_41a05fc83c29_16 s allSeen xs = negative check_41a05fc83c29_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_41a05fc83c29_16 xs = .no) :=
  ⟨positive_iff check_41a05fc83c29_16 s allSeen xs, negative_iff check_41a05fc83c29_16 s allSeen xs⟩
example : tests check_41a05fc83c29_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第二十二条（节选）　高速公路管理机构、高速公路经营企业应当在收费站入口、服务区、重点路段等区域设立电子信息显示屏，及时发布通行状况、施工作业、收费标准、气象预报等服务信息。
义务履行逐份记录核对
-/
def check_41a05fc83c29_22 : Rule :=
  ⟨"高速公路管理机构、高速公路经营企业", .duty, "在收费站入口、服务区、重点路段等区域设立电子信息显示屏，及时发布通行状况、施工作业、收费标准、气象预报等服务信息"⟩
theorem rule_41a05fc83c29_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_41a05fc83c29_22 s allSeen xs = positive check_41a05fc83c29_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_41a05fc83c29_22 x) ∧
    (review check_41a05fc83c29_22 s allSeen xs = negative check_41a05fc83c29_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_41a05fc83c29_22 xs = .no) :=
  ⟨positive_iff check_41a05fc83c29_22 s allSeen xs, negative_iff check_41a05fc83c29_22 s allSeen xs⟩
example : tests check_41a05fc83c29_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第二十九条（节选）　高速公路管理机构、高速公路经营企业应当在高速公路入口、相关跨越高速公路的设施，设置车辆限速、限载、限高、限宽、限长标志。
义务履行逐份记录核对
-/
def check_41a05fc83c29_29 : Rule :=
  ⟨"高速公路管理机构、高速公路经营企业", .duty, "在高速公路入口、相关跨越高速公路的设施，设置车辆限速、限载、限高、限宽、限长标志"⟩
theorem rule_41a05fc83c29_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_41a05fc83c29_29 s allSeen xs = positive check_41a05fc83c29_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_41a05fc83c29_29 x) ∧
    (review check_41a05fc83c29_29 s allSeen xs = negative check_41a05fc83c29_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_41a05fc83c29_29 xs = .no) :=
  ⟨positive_iff check_41a05fc83c29_29 s allSeen xs, negative_iff check_41a05fc83c29_29 s allSeen xs⟩
example : tests check_41a05fc83c29_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
