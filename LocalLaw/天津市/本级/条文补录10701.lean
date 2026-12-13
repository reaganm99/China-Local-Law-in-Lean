import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十二条（节选）　自贸试验区应当加强与北京、河北自贸试验区的政务服务合作，实现政务服务事项标准互认、结果互认、跨区域通办。
主语或事项与履行记录
-/
def check_fa197034e485_52 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强与北京、河北自贸试验区的政务服务合作，实现政务服务事项标准互认、结果互认、跨区域通办"⟩
theorem rule_fa197034e485_52 (e : Evidence) :
    review check_fa197034e485_52 e = .supports ↔ e.scope check_fa197034e485_52.lead = .yes ∧
      e.subject check_fa197034e485_52.lead = .yes ∧ frameMatches check_fa197034e485_52 e = .yes ∧ e.excepted = .no ∧
      found check_fa197034e485_52 e true = true ∧ found check_fa197034e485_52 e false = false :=
  support_iff check_fa197034e485_52 e
example : tests check_fa197034e485_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第八条（节选）　房屋等建筑物、构筑物和森林、林木等定着物应当与其所依附的土地、海域一体登记。
主语或事项与履行记录
-/
def check_33d26e8efb13_8 : Rule :=
  ⟨"房屋等建筑物、构筑物和森林、林木等定着物", .subject, "应当与其所依附的土地、海域一体登记"⟩
theorem rule_33d26e8efb13_8 (e : Evidence) :
    review check_33d26e8efb13_8 e = .supports ↔ e.scope check_33d26e8efb13_8.lead = .yes ∧
      e.subject check_33d26e8efb13_8.lead = .yes ∧ frameMatches check_33d26e8efb13_8 e = .yes ∧ e.excepted = .no ∧
      found check_33d26e8efb13_8 e true = true ∧ found check_33d26e8efb13_8 e false = false :=
  support_iff check_33d26e8efb13_8 e
example : tests check_33d26e8efb13_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第十二条（节选）　社区卫生服务中心、乡镇卫生院应当设置国医堂。
主语或事项与履行记录
-/
def check_fe8bfe3d2452_12 : Rule :=
  ⟨"社区卫生服务中心、乡镇卫生院", .subject, "应当设置国医堂"⟩
theorem rule_fe8bfe3d2452_12 (e : Evidence) :
    review check_fe8bfe3d2452_12 e = .supports ↔ e.scope check_fe8bfe3d2452_12.lead = .yes ∧
      e.subject check_fe8bfe3d2452_12.lead = .yes ∧ frameMatches check_fe8bfe3d2452_12 e = .yes ∧ e.excepted = .no ∧
      found check_fe8bfe3d2452_12 e true = true ∧ found check_fe8bfe3d2452_12 e false = false :=
  support_iff check_fe8bfe3d2452_12 e
example : tests check_fe8bfe3d2452_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第二十条（节选）　各级人民政府应当创新发展都市型休闲农业和乡村旅游业，依托本市山水林田湖海自然资源和红色文化、稻耕文化、漕运文化等文化资源，开发集生态、旅游、康养、文化于一体的休闲农业和乡村旅游，完善基础服务设施，提高服务和管理水平，提升乡村休闲旅游业发展质量和综合效益。
主语或事项与履行记录
-/
def check_a8975c7c9aa4_20 : Rule :=
  ⟨"各级人民政府", .subject, "应当创新发展都市型休闲农业和乡村旅游业，依托本市山水林田湖海自然资源和红色文化、稻耕文化、漕运文化等文化资源，开发集生态、旅游、康养、文化于一体的休闲农业和乡村旅游，完善基础服务设施，提高服务和管理水平，提升乡村休闲旅游业发展质量和综合效益"⟩
theorem rule_a8975c7c9aa4_20 (e : Evidence) :
    review check_a8975c7c9aa4_20 e = .supports ↔ e.scope check_a8975c7c9aa4_20.lead = .yes ∧
      e.subject check_a8975c7c9aa4_20.lead = .yes ∧ frameMatches check_a8975c7c9aa4_20 e = .yes ∧ e.excepted = .no ∧
      found check_a8975c7c9aa4_20 e true = true ∧ found check_a8975c7c9aa4_20 e false = false :=
  support_iff check_a8975c7c9aa4_20 e
set_option maxRecDepth 4096 in
example : tests check_a8975c7c9aa4_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第二条（节选）　听取和审议专项工作报告，应当实事求是地反映人民群众的意见和要求，客观全面地评价人民政府、监察委员会、人民法院和人民检察院的工作。
主语或事项与履行记录
-/
def check_cbb8d993db2b_2 : Rule :=
  ⟨"听取和审议专项工作报告，", .subject, "应当实事求是地反映人民群众的意见和要求，客观全面地评价人民政府、监察委员会、人民法院和人民检察院的工作"⟩
theorem rule_cbb8d993db2b_2 (e : Evidence) :
    review check_cbb8d993db2b_2 e = .supports ↔ e.scope check_cbb8d993db2b_2.lead = .yes ∧
      e.subject check_cbb8d993db2b_2.lead = .yes ∧ frameMatches check_cbb8d993db2b_2 e = .yes ∧ e.excepted = .no ∧
      found check_cbb8d993db2b_2 e true = true ∧ found check_cbb8d993db2b_2 e false = false :=
  support_iff check_cbb8d993db2b_2 e
example : tests check_cbb8d993db2b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第十四条（节选）　市和区人大常委会办公厅（室）应当在每年第一季度通过公报和门户网站向社会公布上一年度备案登记的规范性文件目录。
主语或事项与履行记录
-/
def check_0c36f6d1d318_14 : Rule :=
  ⟨"市和区人大常委会办公厅（室）", .subject, "应当在每年第一季度通过公报和门户网站向社会公布上一年度备案登记的规范性文件目录"⟩
theorem rule_0c36f6d1d318_14 (e : Evidence) :
    review check_0c36f6d1d318_14 e = .supports ↔ e.scope check_0c36f6d1d318_14.lead = .yes ∧
      e.subject check_0c36f6d1d318_14.lead = .yes ∧ frameMatches check_0c36f6d1d318_14 e = .yes ∧ e.excepted = .no ∧
      found check_0c36f6d1d318_14 e true = true ∧ found check_0c36f6d1d318_14 e false = false :=
  support_iff check_0c36f6d1d318_14 e
example : tests check_0c36f6d1d318_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第四条（节选）　执法检查应当以问题为导向，围绕法律、法规或者相关法律制度在本市实施中涉及改革发展稳定大局和人民群众切身利益、社会普遍关注的重大问题，有计划地组织实施。
主语或事项与履行记录
-/
def check_9b878f7b56ad_4 : Rule :=
  ⟨"执法检查", .subject, "应当以问题为导向，围绕法律、法规或者相关法律制度在本市实施中涉及改革发展稳定大局和人民群众切身利益、社会普遍关注的重大问题，有计划地组织实施"⟩
theorem rule_9b878f7b56ad_4 (e : Evidence) :
    review check_9b878f7b56ad_4 e = .supports ↔ e.scope check_9b878f7b56ad_4.lead = .yes ∧
      e.subject check_9b878f7b56ad_4.lead = .yes ∧ frameMatches check_9b878f7b56ad_4 e = .yes ∧ e.excepted = .no ∧
      found check_9b878f7b56ad_4 e true = true ∧ found check_9b878f7b56ad_4 e false = false :=
  support_iff check_9b878f7b56ad_4 e
example : tests check_9b878f7b56ad_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第十一条（节选）　市人大常委会讨论、决定重大事项，提议案机关负责人或者提议案人应当到会作出说明，回答询问。
主语或事项与履行记录
-/
def check_d4c2df3fc5cd_11 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，提议案机关负责人或者提议案人", .subject, "应当到会作出说明，回答询问"⟩
theorem rule_d4c2df3fc5cd_11 (e : Evidence) :
    review check_d4c2df3fc5cd_11 e = .supports ↔ e.scope check_d4c2df3fc5cd_11.lead = .yes ∧
      e.subject check_d4c2df3fc5cd_11.lead = .yes ∧ frameMatches check_d4c2df3fc5cd_11 e = .yes ∧ e.excepted = .no ∧
      found check_d4c2df3fc5cd_11 e true = true ∧ found check_d4c2df3fc5cd_11 e false = false :=
  support_iff check_d4c2df3fc5cd_11 e
example : tests check_d4c2df3fc5cd_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十一条（节选）　各级人民政府、有关部门制定涉及市场主体的创新创业、人才、产业等政策，应当依法公开，及时落实，并为市场主体提供解读、咨询服务。
主语或事项与履行记录
-/
def check_f1fa9058ea0b_11 : Rule :=
  ⟨"各级人民政府、有关部门制定涉及市场主体的创新创业、人才、产业等政策，", .subject, "应当依法公开，及时落实，并为市场主体提供解读、咨询服务"⟩
theorem rule_f1fa9058ea0b_11 (e : Evidence) :
    review check_f1fa9058ea0b_11 e = .supports ↔ e.scope check_f1fa9058ea0b_11.lead = .yes ∧
      e.subject check_f1fa9058ea0b_11.lead = .yes ∧ frameMatches check_f1fa9058ea0b_11 e = .yes ∧ e.excepted = .no ∧
      found check_f1fa9058ea0b_11 e true = true ∧ found check_f1fa9058ea0b_11 e false = false :=
  support_iff check_f1fa9058ea0b_11 e
example : tests check_f1fa9058ea0b_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第三十五条（节选）　住房公积金的增值收益应当存入市住房公积金管理中心在受委托银行开立的住房公积金增值收益专户。
主语或事项与履行记录
-/
def check_545467a8a381_35 : Rule :=
  ⟨"住房公积金的增值收益", .subject, "应当存入市住房公积金管理中心在受委托银行开立的住房公积金增值收益专户"⟩
theorem rule_545467a8a381_35 (e : Evidence) :
    review check_545467a8a381_35 e = .supports ↔ e.scope check_545467a8a381_35.lead = .yes ∧
      e.subject check_545467a8a381_35.lead = .yes ∧ frameMatches check_545467a8a381_35 e = .yes ∧ e.excepted = .no ∧
      found check_545467a8a381_35 e true = true ∧ found check_545467a8a381_35 e false = false :=
  support_iff check_545467a8a381_35 e
example : tests check_545467a8a381_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第三条（节选）　全民阅读工作应当坚持中国共产党的领导，坚持中国特色社会主义文化发展道路，坚持以人民为中心，坚持以社会主义核心价值观为引领，遵循政府主导、部门联动，社会参与、公益普惠，保障重点、共建共享的原则。
主语或事项与履行记录
-/
def check_9bfd96fc31c7_3 : Rule :=
  ⟨"全民阅读工作", .subject, "应当坚持中国共产党的领导，坚持中国特色社会主义文化发展道路，坚持以人民为中心，坚持以社会主义核心价值观为引领，遵循政府主导、部门联动，社会参与、公益普惠，保障重点、共建共享的原则"⟩
theorem rule_9bfd96fc31c7_3 (e : Evidence) :
    review check_9bfd96fc31c7_3 e = .supports ↔ e.scope check_9bfd96fc31c7_3.lead = .yes ∧
      e.subject check_9bfd96fc31c7_3.lead = .yes ∧ frameMatches check_9bfd96fc31c7_3 e = .yes ∧ e.excepted = .no ∧
      found check_9bfd96fc31c7_3 e true = true ∧ found check_9bfd96fc31c7_3 e false = false :=
  support_iff check_9bfd96fc31c7_3 e
example : tests check_9bfd96fc31c7_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十五条（节选）　各级人民政府及有关部门应当根据经济发展水平、历史文化传统和公众文化需求，丰富公共文化服务内容，不断扩大免费或者优惠的公共文化服务范围，支持开展全民阅读、全民普法、全民健身、全民科普和艺术普及等活动，增加公共文化服务总量，提高公共文化服务质量。
主语或事项与履行记录
-/
def check_41fc1e2ce7db_25 : Rule :=
  ⟨"各级人民政府及有关部门", .subject, "应当根据经济发展水平、历史文化传统和公众文化需求，丰富公共文化服务内容，不断扩大免费或者优惠的公共文化服务范围，支持开展全民阅读、全民普法、全民健身、全民科普和艺术普及等活动，增加公共文化服务总量，提高公共文化服务质量"⟩
theorem rule_41fc1e2ce7db_25 (e : Evidence) :
    review check_41fc1e2ce7db_25 e = .supports ↔ e.scope check_41fc1e2ce7db_25.lead = .yes ∧
      e.subject check_41fc1e2ce7db_25.lead = .yes ∧ frameMatches check_41fc1e2ce7db_25 e = .yes ∧ e.excepted = .no ∧
      found check_41fc1e2ce7db_25 e true = true ∧ found check_41fc1e2ce7db_25 e false = false :=
  support_iff check_41fc1e2ce7db_25 e
set_option maxRecDepth 4096 in
example : tests check_41fc1e2ce7db_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十九条（节选）　依法批准公布的历史文化名镇、名村、街区，因保护不力使其历史文化价值受到严重影响的，市人民政府应当将其列入濒危名单，予以公布，并责成所在地的区人民政府限期采取补救措施，防止情况继续恶化，并完善保护制度，加强保护工作。
前件与履行记录
-/
def check_cb0a147a2168_19 : Rule :=
  ⟨"依法批准公布的历史文化名镇、名村、街区，因保护不力使其历史文化价值受到严重影响的，市人民政府", .condition, "应当将其列入濒危名单，予以公布，并责成所在地的区人民政府限期采取补救措施，防止情况继续恶化，并完善保护制度，加强保护工作"⟩
theorem rule_cb0a147a2168_19 (e : Evidence) :
    review check_cb0a147a2168_19 e = .supports ↔ e.scope check_cb0a147a2168_19.lead = .yes ∧
      e.subject check_cb0a147a2168_19.lead = .yes ∧ frameMatches check_cb0a147a2168_19 e = .yes ∧ e.excepted = .no ∧
      found check_cb0a147a2168_19 e true = true ∧ found check_cb0a147a2168_19 e false = false :=
  support_iff check_cb0a147a2168_19 e
example : tests check_cb0a147a2168_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第九条（节选）　申请司法鉴定人登记，应当通过拟执业的司法鉴定机构向市司法行政部门提出。
主语或事项与履行记录
-/
def check_ee98dc9bc782_9 : Rule :=
  ⟨"申请司法鉴定人登记，", .subject, "应当通过拟执业的司法鉴定机构向市司法行政部门提出"⟩
theorem rule_ee98dc9bc782_9 (e : Evidence) :
    review check_ee98dc9bc782_9 e = .supports ↔ e.scope check_ee98dc9bc782_9.lead = .yes ∧
      e.subject check_ee98dc9bc782_9.lead = .yes ∧ frameMatches check_ee98dc9bc782_9 e = .yes ∧ e.excepted = .no ∧
      found check_ee98dc9bc782_9 e true = true ∧ found check_ee98dc9bc782_9 e false = false :=
  support_iff check_ee98dc9bc782_9 e
example : tests check_ee98dc9bc782_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第二十九条（节选）　房地产开发企业改变商品房买卖合同中约定的房屋设计和环境布局，应当在变更前征得购房人的书面同意。
主语或事项与履行记录
-/
def check_9e9379235293_29 : Rule :=
  ⟨"房地产开发企业改变商品房买卖合同中约定的房屋设计和环境布局，", .subject, "应当在变更前征得购房人的书面同意"⟩
theorem rule_9e9379235293_29 (e : Evidence) :
    review check_9e9379235293_29 e = .supports ↔ e.scope check_9e9379235293_29.lead = .yes ∧
      e.subject check_9e9379235293_29.lead = .yes ∧ frameMatches check_9e9379235293_29 e = .yes ∧ e.excepted = .no ∧
      found check_9e9379235293_29 e true = true ∧ found check_9e9379235293_29 e false = false :=
  support_iff check_9e9379235293_29 e
example : tests check_9e9379235293_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第三十一条（节选）　商品房销售广告中关于商品房的名称、坐落地点、结构、房型、朝向、面积、装修、设备、质量、供热、供气、供水、供电、排水、配套设施以及环境等内容的表示、图示，应当真实、准确、清楚。
主语或事项与履行记录
-/
def check_9e9379235293_31 : Rule :=
  ⟨"商品房销售广告中关于商品房的名称、坐落地点、结构、房型、朝向、面积、装修、设备、质量、供热、供气、供水、供电、排水、配套设施以及环境等内容的表示、图示，", .subject, "应当真实、准确、清楚"⟩
theorem rule_9e9379235293_31 (e : Evidence) :
    review check_9e9379235293_31 e = .supports ↔ e.scope check_9e9379235293_31.lead = .yes ∧
      e.subject check_9e9379235293_31.lead = .yes ∧ frameMatches check_9e9379235293_31 e = .yes ∧ e.excepted = .no ∧
      found check_9e9379235293_31 e true = true ∧ found check_9e9379235293_31 e false = false :=
  support_iff check_9e9379235293_31 e
example : tests check_9e9379235293_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第三十一条（节选）　图书、报刊发行单位变更名称、业务范围、地址或者兼并、合并、分立，应当向原发证机关办理有关手续。
主语或事项与履行记录
-/
def check_b45572ad6059_31 : Rule :=
  ⟨"图书、报刊发行单位变更名称、业务范围、地址或者兼并、合并、分立，", .subject, "应当向原发证机关办理有关手续"⟩
theorem rule_b45572ad6059_31 (e : Evidence) :
    review check_b45572ad6059_31 e = .supports ↔ e.scope check_b45572ad6059_31.lead = .yes ∧
      e.subject check_b45572ad6059_31.lead = .yes ∧ frameMatches check_b45572ad6059_31 e = .yes ∧ e.excepted = .no ∧
      found check_b45572ad6059_31 e true = true ∧ found check_b45572ad6059_31 e false = false :=
  support_iff check_b45572ad6059_31 e
example : tests check_b45572ad6059_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三十八条（节选）　地下建设项目施工，应当同步进行测量，同步编制竣工图。
主语或事项与履行记录
-/
def check_d03b7849f840_38 : Rule :=
  ⟨"地下建设项目施工，", .subject, "应当同步进行测量，同步编制竣工图"⟩
theorem rule_d03b7849f840_38 (e : Evidence) :
    review check_d03b7849f840_38 e = .supports ↔ e.scope check_d03b7849f840_38.lead = .yes ∧
      e.subject check_d03b7849f840_38.lead = .yes ∧ frameMatches check_d03b7849f840_38 e = .yes ∧ e.excepted = .no ∧
      found check_d03b7849f840_38 e true = true ∧ found check_d03b7849f840_38 e false = false :=
  support_iff check_d03b7849f840_38 e
example : tests check_d03b7849f840_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五十九条（节选）　地方性法规应当规定施行日期。
主语或事项与履行记录
-/
def check_2f5eb3d9452c_59 : Rule :=
  ⟨"地方性法规", .subject, "应当规定施行日期"⟩
theorem rule_2f5eb3d9452c_59 (e : Evidence) :
    review check_2f5eb3d9452c_59 e = .supports ↔ e.scope check_2f5eb3d9452c_59.lead = .yes ∧
      e.subject check_2f5eb3d9452c_59.lead = .yes ∧ frameMatches check_2f5eb3d9452c_59 e = .yes ∧ e.excepted = .no ∧
      found check_2f5eb3d9452c_59 e true = true ∧ found check_2f5eb3d9452c_59 e false = false :=
  support_iff check_2f5eb3d9452c_59 e
example : tests check_2f5eb3d9452c_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第四十二条（节选）　为居住区服务的重要的基础设施和各类公共服务设施，应当统一规划，配套建设。
主语或事项与履行记录
-/
def check_c2f1437f4504_42 : Rule :=
  ⟨"为居住区服务的重要的基础设施和各类公共服务设施，", .subject, "应当统一规划，配套建设"⟩
theorem rule_c2f1437f4504_42 (e : Evidence) :
    review check_c2f1437f4504_42 e = .supports ↔ e.scope check_c2f1437f4504_42.lead = .yes ∧
      e.subject check_c2f1437f4504_42.lead = .yes ∧ frameMatches check_c2f1437f4504_42 e = .yes ∧ e.excepted = .no ∧
      found check_c2f1437f4504_42 e true = true ∧ found check_c2f1437f4504_42 e false = false :=
  support_iff check_c2f1437f4504_42 e
example : tests check_c2f1437f4504_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第十六条（节选）　城市道路管理部门每年应当核定一定数量的经费，用于城市道路设施和桥梁设施的养护维修。
主语或事项与履行记录
-/
def check_8bb03f697d33_16 : Rule :=
  ⟨"城市道路管理部门每年", .subject, "应当核定一定数量的经费，用于城市道路设施和桥梁设施的养护维修"⟩
theorem rule_8bb03f697d33_16 (e : Evidence) :
    review check_8bb03f697d33_16 e = .supports ↔ e.scope check_8bb03f697d33_16.lead = .yes ∧
      e.subject check_8bb03f697d33_16.lead = .yes ∧ frameMatches check_8bb03f697d33_16 e = .yes ∧ e.excepted = .no ∧
      found check_8bb03f697d33_16 e true = true ∧ found check_8bb03f697d33_16 e false = false :=
  support_iff check_8bb03f697d33_16 e
example : tests check_8bb03f697d33_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第十六条（节选）　妇女联合会应当畅通诉求表达渠道，倾听妇女意见，反映妇女诉求。
主语或事项与履行记录
-/
def check_a245b9d067f2_16 : Rule :=
  ⟨"妇女联合会", .subject, "应当畅通诉求表达渠道，倾听妇女意见，反映妇女诉求"⟩
theorem rule_a245b9d067f2_16 (e : Evidence) :
    review check_a245b9d067f2_16 e = .supports ↔ e.scope check_a245b9d067f2_16.lead = .yes ∧
      e.subject check_a245b9d067f2_16.lead = .yes ∧ frameMatches check_a245b9d067f2_16 e = .yes ∧ e.excepted = .no ∧
      found check_a245b9d067f2_16 e true = true ∧ found check_a245b9d067f2_16 e false = false :=
  support_iff check_a245b9d067f2_16 e
example : tests check_a245b9d067f2_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第三条（节选）　发展学前教育，应当坚持公益性和普惠性，坚持政府主导、合理布局、社会参与、公办民办并举的原则，大力发展公办幼儿园，扶持普惠性民办幼儿园，鼓励社会力量以多种形式举办幼儿园，逐步满足适龄儿童入园需求。
主语或事项与履行记录
-/
def check_14e681cbdce0_3 : Rule :=
  ⟨"发展学前教育，", .subject, "应当坚持公益性和普惠性，坚持政府主导、合理布局、社会参与、公办民办并举的原则，大力发展公办幼儿园，扶持普惠性民办幼儿园，鼓励社会力量以多种形式举办幼儿园，逐步满足适龄儿童入园需求"⟩
theorem rule_14e681cbdce0_3 (e : Evidence) :
    review check_14e681cbdce0_3 e = .supports ↔ e.scope check_14e681cbdce0_3.lead = .yes ∧
      e.subject check_14e681cbdce0_3.lead = .yes ∧ frameMatches check_14e681cbdce0_3 e = .yes ∧ e.excepted = .no ∧
      found check_14e681cbdce0_3 e true = true ∧ found check_14e681cbdce0_3 e false = false :=
  support_iff check_14e681cbdce0_3 e
example : tests check_14e681cbdce0_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第二十二条（节选）　生产经营单位安排从业人员进行安全培训的时间，应当计入劳动时间，支付工资和必要的费用。
主语或事项与履行记录
-/
def check_7628bfb9f148_22 : Rule :=
  ⟨"生产经营单位安排从业人员进行安全培训的时间，", .subject, "应当计入劳动时间，支付工资和必要的费用"⟩
theorem rule_7628bfb9f148_22 (e : Evidence) :
    review check_7628bfb9f148_22 e = .supports ↔ e.scope check_7628bfb9f148_22.lead = .yes ∧
      e.subject check_7628bfb9f148_22.lead = .yes ∧ frameMatches check_7628bfb9f148_22 e = .yes ∧ e.excepted = .no ∧
      found check_7628bfb9f148_22 e true = true ∧ found check_7628bfb9f148_22 e false = false :=
  support_iff check_7628bfb9f148_22 e
example : tests check_7628bfb9f148_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第五十二条（节选）　外国人集体进行宗教活动，应当在市宗教事务部门认可的经依法登记的寺观教堂进行。
主语或事项与履行记录
-/
def check_8b3b780d39d7_52 : Rule :=
  ⟨"外国人集体进行宗教活动，", .subject, "应当在市宗教事务部门认可的经依法登记的寺观教堂进行"⟩
theorem rule_8b3b780d39d7_52 (e : Evidence) :
    review check_8b3b780d39d7_52 e = .supports ↔ e.scope check_8b3b780d39d7_52.lead = .yes ∧
      e.subject check_8b3b780d39d7_52.lead = .yes ∧ frameMatches check_8b3b780d39d7_52 e = .yes ∧ e.excepted = .no ∧
      found check_8b3b780d39d7_52 e true = true ∧ found check_8b3b780d39d7_52 e false = false :=
  support_iff check_8b3b780d39d7_52 e
example : tests check_8b3b780d39d7_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三十八条（节选）　学校应当把德育放在首位，寓德育于教育教学之中，加强爱国主义、优秀传统文化、诚实守信和日常行为规范教育，创新德育形式，丰富德育内容，形成学校、家庭、社会相互配合的思想道德教育体系，增强德育工作的针对性和实效性。
主语或事项与履行记录
-/
def check_a5d0d9d206bc_38 : Rule :=
  ⟨"学校", .subject, "应当把德育放在首位，寓德育于教育教学之中，加强爱国主义、优秀传统文化、诚实守信和日常行为规范教育，创新德育形式，丰富德育内容，形成学校、家庭、社会相互配合的思想道德教育体系，增强德育工作的针对性和实效性"⟩
theorem rule_a5d0d9d206bc_38 (e : Evidence) :
    review check_a5d0d9d206bc_38 e = .supports ↔ e.scope check_a5d0d9d206bc_38.lead = .yes ∧
      e.subject check_a5d0d9d206bc_38.lead = .yes ∧ frameMatches check_a5d0d9d206bc_38 e = .yes ∧ e.excepted = .no ∧
      found check_a5d0d9d206bc_38 e true = true ∧ found check_a5d0d9d206bc_38 e false = false :=
  support_iff check_a5d0d9d206bc_38 e
example : tests check_a5d0d9d206bc_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四十八条（节选）　区、县人民政府委托民办学校承担义务教育任务，应当按照委托协议拨付相应的教育经费。
主语或事项与履行记录
-/
def check_a5d0d9d206bc_48 : Rule :=
  ⟨"区、县人民政府委托民办学校承担义务教育任务，", .subject, "应当按照委托协议拨付相应的教育经费"⟩
theorem rule_a5d0d9d206bc_48 (e : Evidence) :
    review check_a5d0d9d206bc_48 e = .supports ↔ e.scope check_a5d0d9d206bc_48.lead = .yes ∧
      e.subject check_a5d0d9d206bc_48.lead = .yes ∧ frameMatches check_a5d0d9d206bc_48 e = .yes ∧ e.excepted = .no ∧
      found check_a5d0d9d206bc_48 e true = true ∧ found check_a5d0d9d206bc_48 e false = false :=
  support_iff check_a5d0d9d206bc_48 e
example : tests check_a5d0d9d206bc_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十七条（节选）　市和区人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，应当与代表联系沟通，充分听取意见，并及时通报情况。
主语或事项与履行记录
-/
def check_05ecc0f8c64e_47 : Rule :=
  ⟨"市和区人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，", .subject, "应当与代表联系沟通，充分听取意见，并及时通报情况"⟩
theorem rule_05ecc0f8c64e_47 (e : Evidence) :
    review check_05ecc0f8c64e_47 e = .supports ↔ e.scope check_05ecc0f8c64e_47.lead = .yes ∧
      e.subject check_05ecc0f8c64e_47.lead = .yes ∧ frameMatches check_05ecc0f8c64e_47 e = .yes ∧ e.excepted = .no ∧
      found check_05ecc0f8c64e_47 e true = true ∧ found check_05ecc0f8c64e_47 e false = false :=
  support_iff check_05ecc0f8c64e_47 e
example : tests check_05ecc0f8c64e_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十一条（节选）　乡镇国家农业技术推广机构人员的职称评定，应当以考核其推广工作的业务技术水平和实绩为主。
主语或事项与履行记录
-/
def check_dbe5e9489fa4_31 : Rule :=
  ⟨"乡镇国家农业技术推广机构人员的职称评定，", .subject, "应当以考核其推广工作的业务技术水平和实绩为主"⟩
theorem rule_dbe5e9489fa4_31 (e : Evidence) :
    review check_dbe5e9489fa4_31 e = .supports ↔ e.scope check_dbe5e9489fa4_31.lead = .yes ∧
      e.subject check_dbe5e9489fa4_31.lead = .yes ∧ frameMatches check_dbe5e9489fa4_31 e = .yes ∧ e.excepted = .no ∧
      found check_dbe5e9489fa4_31 e true = true ∧ found check_dbe5e9489fa4_31 e false = false :=
  support_iff check_dbe5e9489fa4_31 e
example : tests check_dbe5e9489fa4_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第九条（节选）　举行集会、游行、示威必须有负责人。
主语或事项与履行记录
-/
def check_630fae7820ff_9 : Rule :=
  ⟨"举行集会、游行、示威", .subject, "必须有负责人"⟩
theorem rule_630fae7820ff_9 (e : Evidence) :
    review check_630fae7820ff_9 e = .supports ↔ e.scope check_630fae7820ff_9.lead = .yes ∧
      e.subject check_630fae7820ff_9.lead = .yes ∧ frameMatches check_630fae7820ff_9 e = .yes ∧ e.excepted = .no ∧
      found check_630fae7820ff_9 e true = true ∧ found check_630fae7820ff_9 e false = false :=
  support_iff check_630fae7820ff_9 e
example : tests check_630fae7820ff_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十七条（节选）　实施家庭医生签约服务的医务人员，应当恪守职业道德，遵守执业规范，保护签约居民健康信息，提高执业水平，按照健康守门人和费用守门人的要求，依法依约履行职责。
主语或事项与履行记录
-/
def check_6fb6a990c229_17 : Rule :=
  ⟨"实施家庭医生签约服务的医务人员，", .subject, "应当恪守职业道德，遵守执业规范，保护签约居民健康信息，提高执业水平，按照健康守门人和费用守门人的要求，依法依约履行职责"⟩
theorem rule_6fb6a990c229_17 (e : Evidence) :
    review check_6fb6a990c229_17 e = .supports ↔ e.scope check_6fb6a990c229_17.lead = .yes ∧
      e.subject check_6fb6a990c229_17.lead = .yes ∧ frameMatches check_6fb6a990c229_17 e = .yes ∧ e.excepted = .no ∧
      found check_6fb6a990c229_17 e true = true ∧ found check_6fb6a990c229_17 e false = false :=
  support_iff check_6fb6a990c229_17 e
example : tests check_6fb6a990c229_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十五条（节选）　具备条件的学校、幼儿园应当在教育部门的指导下，为家庭教育指导服务站点开展公益性家庭教育指导服务提供师资、课程等支持。
主语或事项与履行记录
-/
def check_c3fd5a83cc88_35 : Rule :=
  ⟨"具备条件的学校、幼儿园", .subject, "应当在教育部门的指导下，为家庭教育指导服务站点开展公益性家庭教育指导服务提供师资、课程等支持"⟩
theorem rule_c3fd5a83cc88_35 (e : Evidence) :
    review check_c3fd5a83cc88_35 e = .supports ↔ e.scope check_c3fd5a83cc88_35.lead = .yes ∧
      e.subject check_c3fd5a83cc88_35.lead = .yes ∧ frameMatches check_c3fd5a83cc88_35 e = .yes ∧ e.excepted = .no ∧
      found check_c3fd5a83cc88_35 e true = true ∧ found check_c3fd5a83cc88_35 e false = false :=
  support_iff check_c3fd5a83cc88_35 e
example : tests check_c3fd5a83cc88_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第十一条（节选）　市和区、县、民族乡以及有一定数量少数民族人口的乡、镇人民代表大会中，应当有少数民族的代表。
主语或事项与履行记录
-/
def check_ff8bfe264e50_11 : Rule :=
  ⟨"市和区、县、民族乡以及有一定数量少数民族人口的乡、镇人民代表大会中，", .subject, "应当有少数民族的代表"⟩
theorem rule_ff8bfe264e50_11 (e : Evidence) :
    review check_ff8bfe264e50_11 e = .supports ↔ e.scope check_ff8bfe264e50_11.lead = .yes ∧
      e.subject check_ff8bfe264e50_11.lead = .yes ∧ frameMatches check_ff8bfe264e50_11 e = .yes ∧ e.excepted = .no ∧
      found check_ff8bfe264e50_11 e true = true ∧ found check_ff8bfe264e50_11 e false = false :=
  support_iff check_ff8bfe264e50_11 e
example : tests check_ff8bfe264e50_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第二条（节选）　在本市行政区域内进行建设工程的发包与承包，从事建设工程勘察、设计、施工、工程监理、工程咨询服务、建筑构配件和商品混凝土经营等与建筑市场有关的活动，以及实施建筑市场监督管理，应当遵守本条例。
主语或事项与履行记录
-/
def check_11269947277d_2 : Rule :=
  ⟨"在本市行政区域内进行建设工程的发包与承包，从事建设工程勘察、设计、施工、工程监理、工程咨询服务、建筑构配件和商品混凝土经营等与建筑市场有关的活动，以及实施建筑市场监督管理，", .subject, "应当遵守本条例"⟩
theorem rule_11269947277d_2 (e : Evidence) :
    review check_11269947277d_2 e = .supports ↔ e.scope check_11269947277d_2.lead = .yes ∧
      e.subject check_11269947277d_2.lead = .yes ∧ frameMatches check_11269947277d_2 e = .yes ∧ e.excepted = .no ∧
      found check_11269947277d_2 e true = true ∧ found check_11269947277d_2 e false = false :=
  support_iff check_11269947277d_2 e
example : tests check_11269947277d_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三十七条（节选）　旧楼区综合改造、房屋修缮、建筑结构改造以及外檐翻修等项目，应当同步进行相应的建筑节能改造。
主语或事项与履行记录
-/
def check_733c1a1fa6bb_37 : Rule :=
  ⟨"旧楼区综合改造、房屋修缮、建筑结构改造以及外檐翻修等项目，", .subject, "应当同步进行相应的建筑节能改造"⟩
theorem rule_733c1a1fa6bb_37 (e : Evidence) :
    review check_733c1a1fa6bb_37 e = .supports ↔ e.scope check_733c1a1fa6bb_37.lead = .yes ∧
      e.subject check_733c1a1fa6bb_37.lead = .yes ∧ frameMatches check_733c1a1fa6bb_37 e = .yes ∧ e.excepted = .no ∧
      found check_733c1a1fa6bb_37 e true = true ∧ found check_733c1a1fa6bb_37 e false = false :=
  support_iff check_733c1a1fa6bb_37 e
example : tests check_733c1a1fa6bb_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二十七条（节选）　复制、拍摄、拓印馆藏文物，必须确保文物安全。
主语或事项与履行记录
-/
def check_1168d93fa383_27 : Rule :=
  ⟨"复制、拍摄、拓印馆藏文物，", .subject, "必须确保文物安全"⟩
theorem rule_1168d93fa383_27 (e : Evidence) :
    review check_1168d93fa383_27 e = .supports ↔ e.scope check_1168d93fa383_27.lead = .yes ∧
      e.subject check_1168d93fa383_27.lead = .yes ∧ frameMatches check_1168d93fa383_27 e = .yes ∧ e.excepted = .no ∧
      found check_1168d93fa383_27 e true = true ∧ found check_1168d93fa383_27 e false = false :=
  support_iff check_1168d93fa383_27 e
example : tests check_1168d93fa383_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第五条（节选）　中国共产党在农村的基层组织在村民委员会换届选举工作中，应当发挥领导核心作用，依照宪法和有关法律、法规，支持和保障村民行使民主权利。
主语或事项与履行记录
-/
def check_86e101a0c174_5 : Rule :=
  ⟨"中国共产党在农村的基层组织在村民委员会换届选举工作中，", .subject, "应当发挥领导核心作用，依照宪法和有关法律、法规，支持和保障村民行使民主权利"⟩
theorem rule_86e101a0c174_5 (e : Evidence) :
    review check_86e101a0c174_5 e = .supports ↔ e.scope check_86e101a0c174_5.lead = .yes ∧
      e.subject check_86e101a0c174_5.lead = .yes ∧ frameMatches check_86e101a0c174_5 e = .yes ∧ e.excepted = .no ∧
      found check_86e101a0c174_5 e true = true ∧ found check_86e101a0c174_5 e false = false :=
  support_iff check_86e101a0c174_5 e
example : tests check_86e101a0c174_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第二十一条（节选）　村民委员会主任、副主任的候选人人数应当比应选名额各多一人。
主语或事项与履行记录
-/
def check_86e101a0c174_21 : Rule :=
  ⟨"村民委员会主任、副主任的候选人人数", .subject, "应当比应选名额各多一人"⟩
theorem rule_86e101a0c174_21 (e : Evidence) :
    review check_86e101a0c174_21 e = .supports ↔ e.scope check_86e101a0c174_21.lead = .yes ∧
      e.subject check_86e101a0c174_21.lead = .yes ∧ frameMatches check_86e101a0c174_21 e = .yes ∧ e.excepted = .no ∧
      found check_86e101a0c174_21 e true = true ∧ found check_86e101a0c174_21 e false = false :=
  support_iff check_86e101a0c174_21 e
example : tests check_86e101a0c174_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第二十七条（节选）　选举村民委员会，由村民选举委员会向选民发放统一的选票，选票上正式候选人名单应当以提名人数多少的顺序排列，竞选人名单以姓名笔画为序排列。
主语或事项与履行记录
-/
def check_86e101a0c174_27 : Rule :=
  ⟨"选举村民委员会，由村民选举委员会向选民发放统一的选票，选票上正式候选人名单", .subject, "应当以提名人数多少的顺序排列，竞选人名单以姓名笔画为序排列"⟩
theorem rule_86e101a0c174_27 (e : Evidence) :
    review check_86e101a0c174_27 e = .supports ↔ e.scope check_86e101a0c174_27.lead = .yes ∧
      e.subject check_86e101a0c174_27.lead = .yes ∧ frameMatches check_86e101a0c174_27 e = .yes ∧ e.excepted = .no ∧
      found check_86e101a0c174_27 e true = true ∧ found check_86e101a0c174_27 e false = false :=
  support_iff check_86e101a0c174_27 e
example : tests check_86e101a0c174_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十条（节选）　残疾人较多的企业、事业单位的职工代表大会应当有残疾职工代表。
主语或事项与履行记录
-/
def check_f1feda06fcc4_10 : Rule :=
  ⟨"残疾人较多的企业、事业单位的职工代表大会", .subject, "应当有残疾职工代表"⟩
theorem rule_f1feda06fcc4_10 (e : Evidence) :
    review check_f1feda06fcc4_10 e = .supports ↔ e.scope check_f1feda06fcc4_10.lead = .yes ∧
      e.subject check_f1feda06fcc4_10.lead = .yes ∧ frameMatches check_f1feda06fcc4_10 e = .yes ∧ e.excepted = .no ∧
      found check_f1feda06fcc4_10 e true = true ∧ found check_f1feda06fcc4_10 e false = false :=
  support_iff check_f1feda06fcc4_10 e
example : tests check_f1feda06fcc4_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第十五条（节选）　民办学校终止后，其中的捐赠财产或者信托财产，应当按照捐赠或者信托协议的约定，继续用于发展民办教育事业或者其他公益事业。
主语或事项与履行记录
-/
def check_34d0618c519f_15 : Rule :=
  ⟨"民办学校终止后，其中的捐赠财产或者信托财产，", .subject, "应当按照捐赠或者信托协议的约定，继续用于发展民办教育事业或者其他公益事业"⟩
theorem rule_34d0618c519f_15 (e : Evidence) :
    review check_34d0618c519f_15 e = .supports ↔ e.scope check_34d0618c519f_15.lead = .yes ∧
      e.subject check_34d0618c519f_15.lead = .yes ∧ frameMatches check_34d0618c519f_15 e = .yes ∧ e.excepted = .no ∧
      found check_34d0618c519f_15 e true = true ∧ found check_34d0618c519f_15 e false = false :=
  support_iff check_34d0618c519f_15 e
example : tests check_34d0618c519f_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第十八条（节选）　民办学校聘任的校长应当具有五年以上的教育、教学经验，年龄适当放宽，一般不超过七十周岁。
主语或事项与履行记录
-/
def check_34d0618c519f_18 : Rule :=
  ⟨"民办学校聘任的校长", .subject, "应当具有五年以上的教育、教学经验，年龄适当放宽，一般不超过七十周岁"⟩
theorem rule_34d0618c519f_18 (e : Evidence) :
    review check_34d0618c519f_18 e = .supports ↔ e.scope check_34d0618c519f_18.lead = .yes ∧
      e.subject check_34d0618c519f_18.lead = .yes ∧ frameMatches check_34d0618c519f_18 e = .yes ∧ e.excepted = .no ∧
      found check_34d0618c519f_18 e true = true ∧ found check_34d0618c519f_18 e false = false :=
  support_iff check_34d0618c519f_18 e
example : tests check_34d0618c519f_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第四十条（节选）　民办学校用水、用电、用气、采暖、通信等公共服务价格，应当与公办学校执行统一标准。
主语或事项与履行记录
-/
def check_34d0618c519f_40 : Rule :=
  ⟨"民办学校用水、用电、用气、采暖、通信等公共服务价格，", .subject, "应当与公办学校执行统一标准"⟩
theorem rule_34d0618c519f_40 (e : Evidence) :
    review check_34d0618c519f_40 e = .supports ↔ e.scope check_34d0618c519f_40.lead = .yes ∧
      e.subject check_34d0618c519f_40.lead = .yes ∧ frameMatches check_34d0618c519f_40 e = .yes ∧ e.excepted = .no ∧
      found check_34d0618c519f_40 e true = true ∧ found check_34d0618c519f_40 e false = false :=
  support_iff check_34d0618c519f_40 e
example : tests check_34d0618c519f_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第八条（节选）　民营经济组织及其经营者从事生产经营活动，应当遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督。
主语或事项与履行记录
-/
def check_faf73ea8e947_8 : Rule :=
  ⟨"民营经济组织及其经营者从事生产经营活动，", .subject, "应当遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督"⟩
theorem rule_faf73ea8e947_8 (e : Evidence) :
    review check_faf73ea8e947_8 e = .supports ↔ e.scope check_faf73ea8e947_8.lead = .yes ∧
      e.subject check_faf73ea8e947_8.lead = .yes ∧ frameMatches check_faf73ea8e947_8 e = .yes ∧ e.excepted = .no ∧
      found check_faf73ea8e947_8 e true = true ∧ found check_faf73ea8e947_8 e false = false :=
  support_iff check_faf73ea8e947_8 e
example : tests check_faf73ea8e947_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第二十一条（节选）　城市规划和建设应当综合考虑城市气候影响，科学优化空间布局，合理设置通风廊道，保障城市空间的大气流通，避免或者减轻大气污染物的滞留以及城市热岛效应、狭管效应、光污染等，提高城市人居环境气候舒适度。
主语或事项与履行记录
-/
def check_b1d0296d60e2_21 : Rule :=
  ⟨"城市规划和建设", .subject, "应当综合考虑城市气候影响，科学优化空间布局，合理设置通风廊道，保障城市空间的大气流通，避免或者减轻大气污染物的滞留以及城市热岛效应、狭管效应、光污染等，提高城市人居环境气候舒适度"⟩
theorem rule_b1d0296d60e2_21 (e : Evidence) :
    review check_b1d0296d60e2_21 e = .supports ↔ e.scope check_b1d0296d60e2_21.lead = .yes ∧
      e.subject check_b1d0296d60e2_21.lead = .yes ∧ frameMatches check_b1d0296d60e2_21 e = .yes ∧ e.excepted = .no ∧
      found check_b1d0296d60e2_21 e true = true ∧ found check_b1d0296d60e2_21 e false = false :=
  support_iff check_b1d0296d60e2_21 e
example : tests check_b1d0296d60e2_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十条（节选）　经营者提供少数民族使用的特殊商品或者服务，应当符合国家有关规定，尊重少数民族的风俗习惯。
主语或事项与履行记录
-/
def check_25aa9dd86caf_10 : Rule :=
  ⟨"经营者提供少数民族使用的特殊商品或者服务，", .subject, "应当符合国家有关规定，尊重少数民族的风俗习惯"⟩
theorem rule_25aa9dd86caf_10 (e : Evidence) :
    review check_25aa9dd86caf_10 e = .supports ↔ e.scope check_25aa9dd86caf_10.lead = .yes ∧
      e.subject check_25aa9dd86caf_10.lead = .yes ∧ frameMatches check_25aa9dd86caf_10 e = .yes ∧ e.excepted = .no ∧
      found check_25aa9dd86caf_10 e true = true ∧ found check_25aa9dd86caf_10 e false = false :=
  support_iff check_25aa9dd86caf_10 e
example : tests check_25aa9dd86caf_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第三十五条（节选）　本市各级人民法院对消费者权益争议案件，应当方便消费者诉讼，提高审判效率，依法及时审结。
主语或事项与履行记录
-/
def check_25aa9dd86caf_35 : Rule :=
  ⟨"本市各级人民法院对消费者权益争议案件，", .subject, "应当方便消费者诉讼，提高审判效率，依法及时审结"⟩
theorem rule_25aa9dd86caf_35 (e : Evidence) :
    review check_25aa9dd86caf_35 e = .supports ↔ e.scope check_25aa9dd86caf_35.lead = .yes ∧
      e.subject check_25aa9dd86caf_35.lead = .yes ∧ frameMatches check_25aa9dd86caf_35 e = .yes ∧ e.excepted = .no ∧
      found check_25aa9dd86caf_35 e true = true ∧ found check_25aa9dd86caf_35 e false = false :=
  support_iff check_25aa9dd86caf_35 e
example : tests check_25aa9dd86caf_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第十三条（节选）　在燃气发展规划范围内与新建、改建、扩建工程配套建设的燃气设施，应当与主体工程同时设计、同时施工、同时竣工验收。
主语或事项与履行记录
-/
def check_df29656f29ec_13 : Rule :=
  ⟨"在燃气发展规划范围内与新建、改建、扩建工程配套建设的燃气设施，", .subject, "应当与主体工程同时设计、同时施工、同时竣工验收"⟩
theorem rule_df29656f29ec_13 (e : Evidence) :
    review check_df29656f29ec_13 e = .supports ↔ e.scope check_df29656f29ec_13.lead = .yes ∧
      e.subject check_df29656f29ec_13.lead = .yes ∧ frameMatches check_df29656f29ec_13 e = .yes ∧ e.excepted = .no ∧
      found check_df29656f29ec_13 e true = true ∧ found check_df29656f29ec_13 e false = false :=
  support_iff check_df29656f29ec_13 e
example : tests check_df29656f29ec_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第二十一条（节选）　业主大会议事规则应当就业主大会的议事方式、表决程序、业主大会定期会议的时间和形式、业主投票权确定办法、业主委员会的组成和任期等事项作出规定。
主语或事项与履行记录
-/
def check_d020bc3e5b24_21 : Rule :=
  ⟨"业主大会议事规则", .subject, "应当就业主大会的议事方式、表决程序、业主大会定期会议的时间和形式、业主投票权确定办法、业主委员会的组成和任期等事项作出规定"⟩
theorem rule_d020bc3e5b24_21 (e : Evidence) :
    review check_d020bc3e5b24_21 e = .supports ↔ e.scope check_d020bc3e5b24_21.lead = .yes ∧
      e.subject check_d020bc3e5b24_21.lead = .yes ∧ frameMatches check_d020bc3e5b24_21 e = .yes ∧ e.excepted = .no ∧
      found check_d020bc3e5b24_21 e true = true ∧ found check_d020bc3e5b24_21 e false = false :=
  support_iff check_d020bc3e5b24_21 e
example : tests check_d020bc3e5b24_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第四条（节选）　生态文明教育应当深入宣传贯彻坚持党对生态文明建设的全面领导、坚持生态兴则文明兴、坚持人与自然和谐共生、坚持绿水青山就是金山银山、坚持良好生态环境是最普惠的民生福祉、坚持绿色发展是发展观的深刻革命、坚持统筹山水林田湖草沙系统治理、坚持用最严格制度最严密法治保护生态环境、坚持把建设美丽中国转化为全体人民自觉行动、坚持共谋全球生态文明建设之路。
主语或事项与履行记录
-/
def check_23eba352c589_4 : Rule :=
  ⟨"生态文明教育", .subject, "应当深入宣传贯彻坚持党对生态文明建设的全面领导、坚持生态兴则文明兴、坚持人与自然和谐共生、坚持绿水青山就是金山银山、坚持良好生态环境是最普惠的民生福祉、坚持绿色发展是发展观的深刻革命、坚持统筹山水林田湖草沙系统治理、坚持用最严格制度最严密法治保护生态环境、坚持把建设美丽中国转化为全体人民自觉行动、坚持共谋全球生态文明建设之路"⟩
theorem rule_23eba352c589_4 (e : Evidence) :
    review check_23eba352c589_4 e = .supports ↔ e.scope check_23eba352c589_4.lead = .yes ∧
      e.subject check_23eba352c589_4.lead = .yes ∧ frameMatches check_23eba352c589_4 e = .yes ∧ e.excepted = .no ∧
      found check_23eba352c589_4 e true = true ∧ found check_23eba352c589_4 e false = false :=
  support_iff check_23eba352c589_4 e
set_option maxRecDepth 4096 in
example : tests check_23eba352c589_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第十四条（节选）　突发公共卫生事件涉及的病例、病情、人员活动轨迹以及流行病学调查等信息，一经确定应当即时向社会发布。
主语或事项与履行记录
-/
def check_65f63c8970f6_14 : Rule :=
  ⟨"突发公共卫生事件涉及的病例、病情、人员活动轨迹以及流行病学调查等信息，一经确定", .subject, "应当即时向社会发布"⟩
theorem rule_65f63c8970f6_14 (e : Evidence) :
    review check_65f63c8970f6_14 e = .supports ↔ e.scope check_65f63c8970f6_14.lead = .yes ∧
      e.subject check_65f63c8970f6_14.lead = .yes ∧ frameMatches check_65f63c8970f6_14 e = .yes ∧ e.excepted = .no ∧
      found check_65f63c8970f6_14 e true = true ∧ found check_65f63c8970f6_14 e false = false :=
  support_iff check_65f63c8970f6_14 e
example : tests check_65f63c8970f6_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第三条（节选）　保障粮食安全应当树立大食物观，发挥农业科技创新优势，加快发展现代都市型农业，拓展粮食生产空间，构建多元化食物供给体系，全方位、多途径开发食物资源，满足人民群众对食物品种丰富多样、品质营养健康的消费需求。
主语或事项与履行记录
-/
def check_23a30bbbffe6_3 : Rule :=
  ⟨"保障粮食安全", .subject, "应当树立大食物观，发挥农业科技创新优势，加快发展现代都市型农业，拓展粮食生产空间，构建多元化食物供给体系，全方位、多途径开发食物资源，满足人民群众对食物品种丰富多样、品质营养健康的消费需求"⟩
theorem rule_23a30bbbffe6_3 (e : Evidence) :
    review check_23a30bbbffe6_3 e = .supports ↔ e.scope check_23a30bbbffe6_3.lead = .yes ∧
      e.subject check_23a30bbbffe6_3.lead = .yes ∧ frameMatches check_23a30bbbffe6_3 e = .yes ∧ e.excepted = .no ∧
      found check_23a30bbbffe6_3 e true = true ∧ found check_23a30bbbffe6_3 e false = false :=
  support_iff check_23a30bbbffe6_3 e
example : tests check_23a30bbbffe6_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二十条（节选）　国家机关、社会团体和企业事业组织公布统计资料，必须经本单位统计机构或者统计负责人核定。
主语或事项与履行记录
-/
def check_4f213ae6c14b_20 : Rule :=
  ⟨"国家机关、社会团体和企业事业组织公布统计资料，", .subject, "必须经本单位统计机构或者统计负责人核定"⟩
theorem rule_4f213ae6c14b_20 (e : Evidence) :
    review check_4f213ae6c14b_20 e = .supports ↔ e.scope check_4f213ae6c14b_20.lead = .yes ∧
      e.subject check_4f213ae6c14b_20.lead = .yes ∧ frameMatches check_4f213ae6c14b_20 e = .yes ∧ e.excepted = .no ∧
      found check_4f213ae6c14b_20 e true = true ∧ found check_4f213ae6c14b_20 e false = false :=
  support_iff check_4f213ae6c14b_20 e
example : tests check_4f213ae6c14b_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第二十三条（节选）　建设工程项目附属绿化工程应当与主体工程同时规划设计、同时建设施工、同时竣工验收。
主语或事项与履行记录
-/
def check_99faa2112e8c_23 : Rule :=
  ⟨"建设工程项目附属绿化工程", .subject, "应当与主体工程同时规划设计、同时建设施工、同时竣工验收"⟩
theorem rule_99faa2112e8c_23 (e : Evidence) :
    review check_99faa2112e8c_23 e = .supports ↔ e.scope check_99faa2112e8c_23.lead = .yes ∧
      e.subject check_99faa2112e8c_23.lead = .yes ∧ frameMatches check_99faa2112e8c_23 e = .yes ∧ e.excepted = .no ∧
      found check_99faa2112e8c_23 e true = true ∧ found check_99faa2112e8c_23 e false = false :=
  support_iff check_99faa2112e8c_23 e
example : tests check_99faa2112e8c_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第三条（节选）　绿色生态屏障管控地区的管理应当坚持生态优先、绿色发展，统筹山水林田湖草系统治理，正确处理生态环境保护与经济社会发展、群众生产生活的关系，因地制宜，注重质量，促进人与自然和谐共生。
主语或事项与履行记录
-/
def check_61ba3e15cbbf_3 : Rule :=
  ⟨"绿色生态屏障管控地区的管理", .subject, "应当坚持生态优先、绿色发展，统筹山水林田湖草系统治理，正确处理生态环境保护与经济社会发展、群众生产生活的关系，因地制宜，注重质量，促进人与自然和谐共生"⟩
theorem rule_61ba3e15cbbf_3 (e : Evidence) :
    review check_61ba3e15cbbf_3 e = .supports ↔ e.scope check_61ba3e15cbbf_3.lead = .yes ∧
      e.subject check_61ba3e15cbbf_3.lead = .yes ∧ frameMatches check_61ba3e15cbbf_3 e = .yes ∧ e.excepted = .no ∧
      found check_61ba3e15cbbf_3 e true = true ∧ found check_61ba3e15cbbf_3 e false = false :=
  support_iff check_61ba3e15cbbf_3 e
example : tests check_61ba3e15cbbf_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第二十六条（节选）　登记的肥料产品，其广告内容应当与肥料登记证载明的内容相符。
主语或事项与履行记录
-/
def check_f226822ee1b4_26 : Rule :=
  ⟨"登记的肥料产品，其广告内容", .subject, "应当与肥料登记证载明的内容相符"⟩
theorem rule_f226822ee1b4_26 (e : Evidence) :
    review check_f226822ee1b4_26 e = .supports ↔ e.scope check_f226822ee1b4_26.lead = .yes ∧
      e.subject check_f226822ee1b4_26.lead = .yes ∧ frameMatches check_f226822ee1b4_26 e = .yes ∧ e.excepted = .no ∧
      found check_f226822ee1b4_26 e true = true ∧ found check_f226822ee1b4_26 e false = false :=
  support_iff check_f226822ee1b4_26 e
example : tests check_f226822ee1b4_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第三十八条（节选）　公共自来水管网使用地表水供水的地区，地下水资源费标准应当高于自来水的收费标准。
主语或事项与履行记录
-/
def check_4d01c3ceb63c_38 : Rule :=
  ⟨"公共自来水管网使用地表水供水的地区，地下水资源费标准", .subject, "应当高于自来水的收费标准"⟩
theorem rule_4d01c3ceb63c_38 (e : Evidence) :
    review check_4d01c3ceb63c_38 e = .supports ↔ e.scope check_4d01c3ceb63c_38.lead = .yes ∧
      e.subject check_4d01c3ceb63c_38.lead = .yes ∧ frameMatches check_4d01c3ceb63c_38 e = .yes ∧ e.excepted = .no ∧
      found check_4d01c3ceb63c_38 e true = true ∧ found check_4d01c3ceb63c_38 e false = false :=
  support_iff check_4d01c3ceb63c_38 e
example : tests check_4d01c3ceb63c_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第三十条（节选）　见义勇为人员奖励和保护经费应当专款专用，接受财政、审计和社会监督。
主语或事项与履行记录
-/
def check_43572fc1f7f1_30 : Rule :=
  ⟨"见义勇为人员奖励和保护经费", .subject, "应当专款专用，接受财政、审计和社会监督"⟩
theorem rule_43572fc1f7f1_30 (e : Evidence) :
    review check_43572fc1f7f1_30 e = .supports ↔ e.scope check_43572fc1f7f1_30.lead = .yes ∧
      e.subject check_43572fc1f7f1_30.lead = .yes ∧ frameMatches check_43572fc1f7f1_30 e = .yes ∧ e.excepted = .no ∧
      found check_43572fc1f7f1_30 e true = true ∧ found check_43572fc1f7f1_30 e false = false :=
  support_iff check_43572fc1f7f1_30 e
example : tests check_43572fc1f7f1_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第二十五条（节选）　新建、扩建生产项目的设计方案中，应当有计量保证措施。
主语或事项与履行记录
-/
def check_7a93d9ae69e7_25 : Rule :=
  ⟨"新建、扩建生产项目的设计方案中，", .subject, "应当有计量保证措施"⟩
theorem rule_7a93d9ae69e7_25 (e : Evidence) :
    review check_7a93d9ae69e7_25 e = .supports ↔ e.scope check_7a93d9ae69e7_25.lead = .yes ∧
      e.subject check_7a93d9ae69e7_25.lead = .yes ∧ frameMatches check_7a93d9ae69e7_25 e = .yes ∧ e.excepted = .no ∧
      found check_7a93d9ae69e7_25 e true = true ∧ found check_7a93d9ae69e7_25 e false = false :=
  support_iff check_7a93d9ae69e7_25 e
example : tests check_7a93d9ae69e7_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第三条（节选）　保护非物质文化遗产，应当坚持以人民为中心，以社会主义核心价值观为引领，坚持政府主导、社会参与，多元投入、充分保护，合理利用、传承发展，增强传承实践能力，推动创造性转化、创新性发展。
主语或事项与履行记录
-/
def check_15cc1f10c5cf_3 : Rule :=
  ⟨"保护非物质文化遗产，", .subject, "应当坚持以人民为中心，以社会主义核心价值观为引领，坚持政府主导、社会参与，多元投入、充分保护，合理利用、传承发展，增强传承实践能力，推动创造性转化、创新性发展"⟩
theorem rule_15cc1f10c5cf_3 (e : Evidence) :
    review check_15cc1f10c5cf_3 e = .supports ↔ e.scope check_15cc1f10c5cf_3.lead = .yes ∧
      e.subject check_15cc1f10c5cf_3.lead = .yes ∧ frameMatches check_15cc1f10c5cf_3 e = .yes ∧ e.excepted = .no ∧
      found check_15cc1f10c5cf_3 e true = true ∧ found check_15cc1f10c5cf_3 e false = false :=
  support_iff check_15cc1f10c5cf_3 e
example : tests check_15cc1f10c5cf_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四条（节选）　滨海新区应当进一步全面深化改革，加强改革系统集成，聚焦重点领域和关键环节，探索创新相关管理措施，发挥改革先行先试作用，创造可复制、可推广的经验。
主语或事项与履行记录
-/
def check_3cc4e70e5bb8_4 : Rule :=
  ⟨"滨海新区", .subject, "应当进一步全面深化改革，加强改革系统集成，聚焦重点领域和关键环节，探索创新相关管理措施，发挥改革先行先试作用，创造可复制、可推广的经验"⟩
theorem rule_3cc4e70e5bb8_4 (e : Evidence) :
    review check_3cc4e70e5bb8_4 e = .supports ↔ e.scope check_3cc4e70e5bb8_4.lead = .yes ∧
      e.subject check_3cc4e70e5bb8_4.lead = .yes ∧ frameMatches check_3cc4e70e5bb8_4 e = .yes ∧ e.excepted = .no ∧
      found check_3cc4e70e5bb8_4 e true = true ∧ found check_3cc4e70e5bb8_4 e false = false :=
  support_iff check_3cc4e70e5bb8_4 e
example : tests check_3cc4e70e5bb8_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第六条（节选）　滨海新区应当服务北京非首都功能疏解，落实加强与北京城市副中心、河北雄安新区错位联动发展的要求，支撑京津冀更好发挥高质量发展动力源作用。
主语或事项与履行记录
-/
def check_3cc4e70e5bb8_6 : Rule :=
  ⟨"滨海新区", .subject, "应当服务北京非首都功能疏解，落实加强与北京城市副中心、河北雄安新区错位联动发展的要求，支撑京津冀更好发挥高质量发展动力源作用"⟩
theorem rule_3cc4e70e5bb8_6 (e : Evidence) :
    review check_3cc4e70e5bb8_6 e = .supports ↔ e.scope check_3cc4e70e5bb8_6.lead = .yes ∧
      e.subject check_3cc4e70e5bb8_6.lead = .yes ∧ frameMatches check_3cc4e70e5bb8_6 e = .yes ∧ e.excepted = .no ∧
      found check_3cc4e70e5bb8_6 e true = true ∧ found check_3cc4e70e5bb8_6 e false = false :=
  support_iff check_3cc4e70e5bb8_6 e
example : tests check_3cc4e70e5bb8_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十七条（节选）　滨海新区应当深化文化体制机制改革，坚持以文化人、以文惠民、以文润城、以文兴业，加强优秀历史文化保护传承，深入挖掘海洋文化，加大保护性建筑、革命文化遗址、工业遗产遗存、名人故居等保护力度，完善公共文化服务体系，促进文化和旅游深度融合发展。
主语或事项与履行记录
-/
def check_3cc4e70e5bb8_27 : Rule :=
  ⟨"滨海新区", .subject, "应当深化文化体制机制改革，坚持以文化人、以文惠民、以文润城、以文兴业，加强优秀历史文化保护传承，深入挖掘海洋文化，加大保护性建筑、革命文化遗址、工业遗产遗存、名人故居等保护力度，完善公共文化服务体系，促进文化和旅游深度融合发展"⟩
theorem rule_3cc4e70e5bb8_27 (e : Evidence) :
    review check_3cc4e70e5bb8_27 e = .supports ↔ e.scope check_3cc4e70e5bb8_27.lead = .yes ∧
      e.subject check_3cc4e70e5bb8_27.lead = .yes ∧ frameMatches check_3cc4e70e5bb8_27 e = .yes ∧ e.excepted = .no ∧
      found check_3cc4e70e5bb8_27 e true = true ∧ found check_3cc4e70e5bb8_27 e false = false :=
  support_iff check_3cc4e70e5bb8_27 e
set_option maxRecDepth 4096 in
example : tests check_3cc4e70e5bb8_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十一条（节选）　滨海新区应当深化对外开放合作，发挥自贸试验区制度创新、服务业扩大开放综合试点等政策作用，积极探索扩大开放的领域、试点内容及相应的制度措施，建设更高能级的开放合作平台，构建高水平开放型经济体制，全面提升开放合作综合服务能力。
主语或事项与履行记录
-/
def check_3cc4e70e5bb8_31 : Rule :=
  ⟨"滨海新区", .subject, "应当深化对外开放合作，发挥自贸试验区制度创新、服务业扩大开放综合试点等政策作用，积极探索扩大开放的领域、试点内容及相应的制度措施，建设更高能级的开放合作平台，构建高水平开放型经济体制，全面提升开放合作综合服务能力"⟩
theorem rule_3cc4e70e5bb8_31 (e : Evidence) :
    review check_3cc4e70e5bb8_31 e = .supports ↔ e.scope check_3cc4e70e5bb8_31.lead = .yes ∧
      e.subject check_3cc4e70e5bb8_31.lead = .yes ∧ frameMatches check_3cc4e70e5bb8_31 e = .yes ∧ e.excepted = .no ∧
      found check_3cc4e70e5bb8_31 e true = true ∧ found check_3cc4e70e5bb8_31 e false = false :=
  support_iff check_3cc4e70e5bb8_31 e
example : tests check_3cc4e70e5bb8_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四十八条（节选）　滨海新区应当深入推进便捷高效的智慧城市建设，探索以数据为关键要素的新型智慧城市建设运营路径，深化数据资源开发和多场景应用，推动城市治理智慧化、精细化。
主语或事项与履行记录
-/
def check_3cc4e70e5bb8_48 : Rule :=
  ⟨"滨海新区", .subject, "应当深入推进便捷高效的智慧城市建设，探索以数据为关键要素的新型智慧城市建设运营路径，深化数据资源开发和多场景应用，推动城市治理智慧化、精细化"⟩
theorem rule_3cc4e70e5bb8_48 (e : Evidence) :
    review check_3cc4e70e5bb8_48 e = .supports ↔ e.scope check_3cc4e70e5bb8_48.lead = .yes ∧
      e.subject check_3cc4e70e5bb8_48.lead = .yes ∧ frameMatches check_3cc4e70e5bb8_48 e = .yes ∧ e.excepted = .no ∧
      found check_3cc4e70e5bb8_48 e true = true ∧ found check_3cc4e70e5bb8_48 e false = false :=
  support_iff check_3cc4e70e5bb8_48 e
example : tests check_3cc4e70e5bb8_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
