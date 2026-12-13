import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第七条（节选）　产品质量监督部门应按国家规定，加强对可能危及人体健康和人身、财产安全的产品，影响国计民生的重要工业产品以及消费者、有关组织反映有质量问题的产品的质量监督管理工作。
义务履行逐份记录核对
-/
def check_b58a1ca4ad30_7 : Rule :=
  ⟨"产品质量监督部门", .duty, "按国家规定，加强对可能危及人体健康和人身、财产安全的产品，影响国计民生的重要工业产品以及消费者、有关组织反映有质量问题的产品的质量监督管理工作"⟩
theorem rule_b58a1ca4ad30_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_b58a1ca4ad30_7 s allSeen xs = positive check_b58a1ca4ad30_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b58a1ca4ad30_7 x) ∧
    (review check_b58a1ca4ad30_7 s allSeen xs = negative check_b58a1ca4ad30_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b58a1ca4ad30_7 xs = .no) :=
  ⟨positive_iff check_b58a1ca4ad30_7 s allSeen xs, negative_iff check_b58a1ca4ad30_7 s allSeen xs⟩
example : tests check_b58a1ca4ad30_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第二十四条（节选）　专门委员会应当根据省人民代表大会及其常务委员会的工作安排，或者结合自身工作职责和工作需要确定议题，召开专门委员会会议。
义务履行逐份记录核对
-/
def check_5030e1fb82bc_24 : Rule :=
  ⟨"专门委员会", .duty, "根据省人民代表大会及其常务委员会的工作安排，或者结合自身工作职责和工作需要确定议题，召开专门委员会会议"⟩
theorem rule_5030e1fb82bc_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_5030e1fb82bc_24 s allSeen xs = positive check_5030e1fb82bc_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5030e1fb82bc_24 x) ∧
    (review check_5030e1fb82bc_24 s allSeen xs = negative check_5030e1fb82bc_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5030e1fb82bc_24 xs = .no) :=
  ⟨positive_iff check_5030e1fb82bc_24 s allSeen xs, negative_iff check_5030e1fb82bc_24 s allSeen xs⟩
example : tests check_5030e1fb82bc_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第四条（节选）　有关机关、组织应当把办理代表建议、批评和意见作为改进工作、自觉接受人民群众监督的重要措施，切实提高办理工作的质量和实效。
义务履行逐份记录核对
-/
def check_399f28a2a29b_4 : Rule :=
  ⟨"有关机关、组织", .duty, "把办理代表建议、批评和意见作为改进工作、自觉接受人民群众监督的重要措施，切实提高办理工作的质量和实效"⟩
theorem rule_399f28a2a29b_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_399f28a2a29b_4 s allSeen xs = positive check_399f28a2a29b_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_399f28a2a29b_4 x) ∧
    (review check_399f28a2a29b_4 s allSeen xs = negative check_399f28a2a29b_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_399f28a2a29b_4 xs = .no) :=
  ⟨positive_iff check_399f28a2a29b_4 s allSeen xs, negative_iff check_399f28a2a29b_4 s allSeen xs⟩
example : tests check_399f28a2a29b_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第十条（节选）　省人民政府、省高级人民法院和省人民检察院应将当年办理代表建议、批评和意见的情况，向省人大常委会报告，接受审议。
义务履行逐份记录核对
-/
def check_a88871655d06_10 : Rule :=
  ⟨"省人民政府、省高级人民法院和省人民检察院", .duty, "将当年办理代表建议、批评和意见的情况，向省人大常委会报告，接受审议"⟩
theorem rule_a88871655d06_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_a88871655d06_10 s allSeen xs = positive check_a88871655d06_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a88871655d06_10 x) ∧
    (review check_a88871655d06_10 s allSeen xs = negative check_a88871655d06_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a88871655d06_10 xs = .no) :=
  ⟨positive_iff check_a88871655d06_10 s allSeen xs, negative_iff check_a88871655d06_10 s allSeen xs⟩
example : tests check_a88871655d06_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第十三条（节选）　农业机械销售者应当建立并执行进货检查验收制度和销售档案备查制度，验明产品合格证明和其他标识。
义务履行逐份记录核对
-/
def check_479d8f8e07ee_13 : Rule :=
  ⟨"农业机械销售者", .duty, "建立并执行进货检查验收制度和销售档案备查制度，验明产品合格证明和其他标识"⟩
theorem rule_479d8f8e07ee_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_479d8f8e07ee_13 s allSeen xs = positive check_479d8f8e07ee_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_479d8f8e07ee_13 x) ∧
    (review check_479d8f8e07ee_13 s allSeen xs = negative check_479d8f8e07ee_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_479d8f8e07ee_13 xs = .no) :=
  ⟨positive_iff check_479d8f8e07ee_13 s allSeen xs, negative_iff check_479d8f8e07ee_13 s allSeen xs⟩
example : tests check_479d8f8e07ee_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第五条（节选）　民营科技企业应当合法拥有科技成果、新技术产品、专有技术、专利等，或者具备与其经营活动相应的技术能力；
义务履行逐份记录核对
-/
def check_dbcb42a5546b_5 : Rule :=
  ⟨"民营科技企业", .duty, "合法拥有科技成果、新技术产品、专有技术、专利等，或者具备与其经营活动相应的技术能力"⟩
theorem rule_dbcb42a5546b_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_dbcb42a5546b_5 s allSeen xs = positive check_dbcb42a5546b_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dbcb42a5546b_5 x) ∧
    (review check_dbcb42a5546b_5 s allSeen xs = negative check_dbcb42a5546b_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dbcb42a5546b_5 xs = .no) :=
  ⟨positive_iff check_dbcb42a5546b_5 s allSeen xs, negative_iff check_dbcb42a5546b_5 s allSeen xs⟩
example : tests check_dbcb42a5546b_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二条（节选）　本省各级国家机关和有关单位应当为代表视察活动创造条件，提供方便。
义务履行逐份记录核对
-/
def check_79487aff9e8d_2 : Rule :=
  ⟨"本省各级国家机关和有关单位", .duty, "为代表视察活动创造条件，提供方便"⟩
theorem rule_79487aff9e8d_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_79487aff9e8d_2 s allSeen xs = positive check_79487aff9e8d_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_79487aff9e8d_2 x) ∧
    (review check_79487aff9e8d_2 s allSeen xs = negative check_79487aff9e8d_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_79487aff9e8d_2 xs = .no) :=
  ⟨positive_iff check_79487aff9e8d_2 s allSeen xs, negative_iff check_79487aff9e8d_2 s allSeen xs⟩
example : tests check_79487aff9e8d_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九十四条（节选）　省人民代表大会及其常务委员会可以根据需要，决定在规定期限和范围内暂时调整或者暂时停止适用省人民代表大会及其常务委员会制定的地方性法规的部分规定。
可选行为逐份记录核对
-/
def check_8f72b9c1c125_94 : Rule :=
  ⟨"省人民代表大会及其常务委员会", .permission, "根据需要，决定在规定期限和范围内暂时调整或者暂时停止适用省人民代表大会及其常务委员会制定的地方性法规的部分规定"⟩
theorem rule_8f72b9c1c125_94 (s allSeen : Fact) (xs : List Entry) :
    (review check_8f72b9c1c125_94 s allSeen xs = positive check_8f72b9c1c125_94.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8f72b9c1c125_94 x) ∧
    (review check_8f72b9c1c125_94 s allSeen xs = negative check_8f72b9c1c125_94.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8f72b9c1c125_94 xs = .no) :=
  ⟨positive_iff check_8f72b9c1c125_94 s allSeen xs, negative_iff check_8f72b9c1c125_94 s allSeen xs⟩
example : tests check_8f72b9c1c125_94 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第十九条（节选）　地方铁路运输企业应与发货单位及其他有关单位密切配合，加强货源、货流组织工作。
义务履行逐份记录核对
-/
def check_0a94fb1f6351_19 : Rule :=
  ⟨"地方铁路运输企业", .duty, "与发货单位及其他有关单位密切配合，加强货源、货流组织工作"⟩
theorem rule_0a94fb1f6351_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_0a94fb1f6351_19 s allSeen xs = positive check_0a94fb1f6351_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0a94fb1f6351_19 x) ∧
    (review check_0a94fb1f6351_19 s allSeen xs = negative check_0a94fb1f6351_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0a94fb1f6351_19 xs = .no) :=
  ⟨positive_iff check_0a94fb1f6351_19 s allSeen xs, negative_iff check_0a94fb1f6351_19 s allSeen xs⟩
example : tests check_0a94fb1f6351_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第二十四条（节选）　失业人员可以凭个人身份证明或者社会保障卡，通过政府网站、移动终端、自助终端等服务渠道或者到社会保险经办机构现场申领失业保险金。
可选行为逐份记录核对
-/
def check_7cb307de9bd4_24 : Rule :=
  ⟨"失业人员", .permission, "凭个人身份证明或者社会保障卡，通过政府网站、移动终端、自助终端等服务渠道或者到社会保险经办机构现场申领失业保险金"⟩
theorem rule_7cb307de9bd4_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_7cb307de9bd4_24 s allSeen xs = positive check_7cb307de9bd4_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7cb307de9bd4_24 x) ∧
    (review check_7cb307de9bd4_24 s allSeen xs = negative check_7cb307de9bd4_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7cb307de9bd4_24 xs = .no) :=
  ⟨positive_iff check_7cb307de9bd4_24 s allSeen xs, negative_iff check_7cb307de9bd4_24 s allSeen xs⟩
example : tests check_7cb307de9bd4_24 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第五十九条（节选）　有关机关应当对检举或者投诉事项进行调查核实。
义务履行逐份记录核对
-/
def check_4f5560a58513_59 : Rule :=
  ⟨"有关机关", .duty, "对检举或者投诉事项进行调查核实"⟩
theorem rule_4f5560a58513_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_4f5560a58513_59 s allSeen xs = positive check_4f5560a58513_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4f5560a58513_59 x) ∧
    (review check_4f5560a58513_59 s allSeen xs = negative check_4f5560a58513_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4f5560a58513_59 xs = .no) :=
  ⟨positive_iff check_4f5560a58513_59 s allSeen xs, negative_iff check_4f5560a58513_59 s allSeen xs⟩
example : tests check_4f5560a58513_59 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二十条（节选）　各级土地部门应优先安排用地；
义务履行逐份记录核对
-/
def check_40d2b33f9872_20 : Rule :=
  ⟨"各级土地部门", .duty, "优先安排用地"⟩
theorem rule_40d2b33f9872_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_40d2b33f9872_20 s allSeen xs = positive check_40d2b33f9872_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_40d2b33f9872_20 x) ∧
    (review check_40d2b33f9872_20 s allSeen xs = negative check_40d2b33f9872_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_40d2b33f9872_20 xs = .no) :=
  ⟨positive_iff check_40d2b33f9872_20 s allSeen xs, negative_iff check_40d2b33f9872_20 s allSeen xs⟩
example : tests check_40d2b33f9872_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第三十条（节选）　各级人民政府应把乡镇企业的人才培养列入教育发展规划，采取多种形式，培养乡镇企业急需人才；
义务履行逐份记录核对
-/
def check_40d2b33f9872_30 : Rule :=
  ⟨"各级人民政府", .duty, "把乡镇企业的人才培养列入教育发展规划，采取多种形式，培养乡镇企业急需人才"⟩
theorem rule_40d2b33f9872_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_40d2b33f9872_30 s allSeen xs = positive check_40d2b33f9872_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_40d2b33f9872_30 x) ∧
    (review check_40d2b33f9872_30 s allSeen xs = negative check_40d2b33f9872_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_40d2b33f9872_30 xs = .no) :=
  ⟨positive_iff check_40d2b33f9872_30 s allSeen xs, negative_iff check_40d2b33f9872_30 s allSeen xs⟩
example : tests check_40d2b33f9872_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第四条（节选）　代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为本省地方各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_f1c7849e8b92_4 : Rule :=
  ⟨"代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为本省地方各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_f1c7849e8b92_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1c7849e8b92_4 s allSeen xs = positive check_f1c7849e8b92_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1c7849e8b92_4 x) ∧
    (review check_f1c7849e8b92_4 s allSeen xs = negative check_f1c7849e8b92_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1c7849e8b92_4 xs = .no) :=
  ⟨positive_iff check_f1c7849e8b92_4 s allSeen xs, negative_iff check_f1c7849e8b92_4 s allSeen xs⟩
example : tests check_f1c7849e8b92_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第十一条（节选）　村民委员会和村集体经济组织，应当推动、帮助村农业技术推广服务组织和农民技术人员开展工作。
义务履行逐份记录核对
-/
def check_961dcc051eac_11 : Rule :=
  ⟨"村民委员会和村集体经济组织", .duty, "推动、帮助村农业技术推广服务组织和农民技术人员开展工作"⟩
theorem rule_961dcc051eac_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_961dcc051eac_11 s allSeen xs = positive check_961dcc051eac_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_961dcc051eac_11 x) ∧
    (review check_961dcc051eac_11 s allSeen xs = negative check_961dcc051eac_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_961dcc051eac_11 xs = .no) :=
  ⟨positive_iff check_961dcc051eac_11 s allSeen xs, negative_iff check_961dcc051eac_11 s allSeen xs⟩
example : tests check_961dcc051eac_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第十二条（节选）　居民代表应当向所在居民小组负责，接受居民监督。
义务履行逐份记录核对
-/
def check_d2dd28b37cc8_12 : Rule :=
  ⟨"居民代表", .duty, "向所在居民小组负责，接受居民监督"⟩
theorem rule_d2dd28b37cc8_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_d2dd28b37cc8_12 s allSeen xs = positive check_d2dd28b37cc8_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d2dd28b37cc8_12 x) ∧
    (review check_d2dd28b37cc8_12 s allSeen xs = negative check_d2dd28b37cc8_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d2dd28b37cc8_12 xs = .no) :=
  ⟨positive_iff check_d2dd28b37cc8_12 s allSeen xs, negative_iff check_d2dd28b37cc8_12 s allSeen xs⟩
example : tests check_d2dd28b37cc8_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第十条（节选）　学校和其他教育机构不得聘任未取得教师资格的人员担任专任教师。
禁止行为逐份记录核对
-/
def check_4b1068a9293d_10 : Rule :=
  ⟨"学校和其他教育机构", .ban, "聘任未取得教师资格的人员担任专任教师"⟩
theorem rule_4b1068a9293d_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_4b1068a9293d_10 s allSeen xs = positive check_4b1068a9293d_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4b1068a9293d_10 x) ∧
    (review check_4b1068a9293d_10 s allSeen xs = negative check_4b1068a9293d_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4b1068a9293d_10 xs = .no) :=
  ⟨positive_iff check_4b1068a9293d_10 s allSeen xs, negative_iff check_4b1068a9293d_10 s allSeen xs⟩
example : tests check_4b1068a9293d_10 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第四条（节选）　县级以上人民政府应加强对水土保持工作的统一领导，建立健全水土保持工作协调机制，将水土保持工作纳入本级国民经济和社会发展规划并组织实施。
义务履行逐份记录核对
-/
def check_2b68b592b27e_4 : Rule :=
  ⟨"县级以上人民政府", .duty, "加强对水土保持工作的统一领导，建立健全水土保持工作协调机制，将水土保持工作纳入本级国民经济和社会发展规划并组织实施"⟩
theorem rule_2b68b592b27e_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b68b592b27e_4 s allSeen xs = positive check_2b68b592b27e_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b68b592b27e_4 x) ∧
    (review check_2b68b592b27e_4 s allSeen xs = negative check_2b68b592b27e_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b68b592b27e_4 xs = .no) :=
  ⟨positive_iff check_2b68b592b27e_4 s allSeen xs, negative_iff check_2b68b592b27e_4 s allSeen xs⟩
example : tests check_2b68b592b27e_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第三条（节选）　有关行政管理部门，应当在各自的职责范围内为红十字会开展活动创造条件。
义务履行逐份记录核对
-/
def check_43d84fba478b_3 : Rule :=
  ⟨"有关行政管理部门", .duty, "在各自的职责范围内为红十字会开展活动创造条件"⟩
theorem rule_43d84fba478b_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_43d84fba478b_3 s allSeen xs = positive check_43d84fba478b_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_43d84fba478b_3 x) ∧
    (review check_43d84fba478b_3 s allSeen xs = negative check_43d84fba478b_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_43d84fba478b_3 xs = .no) :=
  ⟨positive_iff check_43d84fba478b_3 s allSeen xs, negative_iff check_43d84fba478b_3 s allSeen xs⟩
example : tests check_43d84fba478b_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第十八条（节选）　开发区管理机构可以自行组建或者公开选聘运营公司，提升开发区管理的专业化、市场化、国际化水平。
可选行为逐份记录核对
-/
def check_1674a4dea68b_18 : Rule :=
  ⟨"开发区管理机构", .permission, "自行组建或者公开选聘运营公司，提升开发区管理的专业化、市场化、国际化水平"⟩
theorem rule_1674a4dea68b_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_1674a4dea68b_18 s allSeen xs = positive check_1674a4dea68b_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1674a4dea68b_18 x) ∧
    (review check_1674a4dea68b_18 s allSeen xs = negative check_1674a4dea68b_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1674a4dea68b_18 xs = .no) :=
  ⟨positive_iff check_1674a4dea68b_18 s allSeen xs, negative_iff check_1674a4dea68b_18 s allSeen xs⟩
example : tests check_1674a4dea68b_18 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二十八条（节选）　县级以上人民政府征兵办公室应当在审定新兵前，集中组织体格检查、政治考核合格的人员进行役前教育。
义务履行逐份记录核对
-/
def check_84b20201eed3_28 : Rule :=
  ⟨"县级以上人民政府征兵办公室", .duty, "在审定新兵前，集中组织体格检查、政治考核合格的人员进行役前教育"⟩
theorem rule_84b20201eed3_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_84b20201eed3_28 s allSeen xs = positive check_84b20201eed3_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84b20201eed3_28 x) ∧
    (review check_84b20201eed3_28 s allSeen xs = negative check_84b20201eed3_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84b20201eed3_28 xs = .no) :=
  ⟨positive_iff check_84b20201eed3_28 s allSeen xs, negative_iff check_84b20201eed3_28 s allSeen xs⟩
example : tests check_84b20201eed3_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第六条（节选）　各级财政、税务、物价、技术监督、统计等部门和司法机关应按照各自的职责，协同做好技术市场的管理工作。
义务履行逐份记录核对
-/
def check_d08c58887238_6 : Rule :=
  ⟨"各级财政、税务、物价、技术监督、统计等部门和司法机关", .duty, "按照各自的职责，协同做好技术市场的管理工作"⟩
theorem rule_d08c58887238_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_d08c58887238_6 s allSeen xs = positive check_d08c58887238_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d08c58887238_6 x) ∧
    (review check_d08c58887238_6 s allSeen xs = negative check_d08c58887238_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d08c58887238_6 xs = .no) :=
  ⟨positive_iff check_d08c58887238_6 s allSeen xs, negative_iff check_d08c58887238_6 s allSeen xs⟩
example : tests check_d08c58887238_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第三十四条（节选）　县级以上发展改革、财政、审计等部门应当根据职责分工，依照有关法律、法规的规定，加强对机关运行经费、资产和服务管理工作的监督检查。
义务履行逐份记录核对
-/
def check_adac27b83a11_34 : Rule :=
  ⟨"县级以上发展改革、财政、审计等部门", .duty, "根据职责分工，依照有关法律、法规的规定，加强对机关运行经费、资产和服务管理工作的监督检查"⟩
theorem rule_adac27b83a11_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_adac27b83a11_34 s allSeen xs = positive check_adac27b83a11_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_adac27b83a11_34 x) ∧
    (review check_adac27b83a11_34 s allSeen xs = negative check_adac27b83a11_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_adac27b83a11_34 xs = .no) :=
  ⟨positive_iff check_adac27b83a11_34 s allSeen xs, negative_iff check_adac27b83a11_34 s allSeen xs⟩
example : tests check_adac27b83a11_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第六条（节选）　文化、新闻出版和广播电视等部门，应当采取各种形式，与民政部门共同做好殡葬改革、移风易俗的宣传教育工作。
义务履行逐份记录核对
-/
def check_64bafba1d763_6 : Rule :=
  ⟨"文化、新闻出版和广播电视等部门", .duty, "采取各种形式，与民政部门共同做好殡葬改革、移风易俗的宣传教育工作"⟩
theorem rule_64bafba1d763_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_64bafba1d763_6 s allSeen xs = positive check_64bafba1d763_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_64bafba1d763_6 x) ∧
    (review check_64bafba1d763_6 s allSeen xs = negative check_64bafba1d763_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_64bafba1d763_6 xs = .no) :=
  ⟨positive_iff check_64bafba1d763_6 s allSeen xs, negative_iff check_64bafba1d763_6 s allSeen xs⟩
example : tests check_64bafba1d763_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第七条（节选）　律师协会、基层法律服务工作者协会应当指导和支持律师事务所、律师、基层法律服务所、基层法律服务工作者参与法律援助工作。
义务履行逐份记录核对
-/
def check_72ee10df47e5_7 : Rule :=
  ⟨"律师协会、基层法律服务工作者协会", .duty, "指导和支持律师事务所、律师、基层法律服务所、基层法律服务工作者参与法律援助工作"⟩
theorem rule_72ee10df47e5_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_72ee10df47e5_7 s allSeen xs = positive check_72ee10df47e5_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_72ee10df47e5_7 x) ∧
    (review check_72ee10df47e5_7 s allSeen xs = negative check_72ee10df47e5_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_72ee10df47e5_7 xs = .no) :=
  ⟨positive_iff check_72ee10df47e5_7 s allSeen xs, negative_iff check_72ee10df47e5_7 s allSeen xs⟩
example : tests check_72ee10df47e5_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第四十一条（节选）　监察机关、财政部门、审计部门应当在各自职责范围内对涉案财物的保管、移送、价格认定和处置等进行监督，发现问题及时处理。
义务履行逐份记录核对
-/
def check_7a7a9e3bc31f_41 : Rule :=
  ⟨"监察机关、财政部门、审计部门", .duty, "在各自职责范围内对涉案财物的保管、移送、价格认定和处置等进行监督，发现问题及时处理"⟩
theorem rule_7a7a9e3bc31f_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_7a7a9e3bc31f_41 s allSeen xs = positive check_7a7a9e3bc31f_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7a7a9e3bc31f_41 x) ∧
    (review check_7a7a9e3bc31f_41 s allSeen xs = negative check_7a7a9e3bc31f_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7a7a9e3bc31f_41 xs = .no) :=
  ⟨positive_iff check_7a7a9e3bc31f_41 s allSeen xs, negative_iff check_7a7a9e3bc31f_41 s allSeen xs⟩
example : tests check_7a7a9e3bc31f_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第十一条（节选）　各级人民政府的计划、财政等部门应当把城乡除害防病、健康教育、卫生基本建设（包括农村改水、改厕）等爱国卫生工作所需经费，按规定纳入当地国民经济和社会发展计划，分期实施。
义务履行逐份记录核对
-/
def check_7c426a115fcb_11 : Rule :=
  ⟨"各级人民政府的计划、财政等部门", .duty, "把城乡除害防病、健康教育、卫生基本建设（包括农村改水、改厕）等爱国卫生工作所需经费，按规定纳入当地国民经济和社会发展计划，分期实施"⟩
theorem rule_7c426a115fcb_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_7c426a115fcb_11 s allSeen xs = positive check_7c426a115fcb_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7c426a115fcb_11 x) ∧
    (review check_7c426a115fcb_11 s allSeen xs = negative check_7c426a115fcb_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7c426a115fcb_11 xs = .no) :=
  ⟨positive_iff check_7c426a115fcb_11 s allSeen xs, negative_iff check_7c426a115fcb_11 s allSeen xs⟩
example : tests check_7c426a115fcb_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第七条（节选）　工会、共青团、妇联、工商联、残联等群团组织应当结合各自职责和工作特点，通过多种方式做好社会治理相关工作。
义务履行逐份记录核对
-/
def check_414b8e932f98_7 : Rule :=
  ⟨"工会、共青团、妇联、工商联、残联等群团组织", .duty, "结合各自职责和工作特点，通过多种方式做好社会治理相关工作"⟩
theorem rule_414b8e932f98_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_414b8e932f98_7 s allSeen xs = positive check_414b8e932f98_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_414b8e932f98_7 x) ∧
    (review check_414b8e932f98_7 s allSeen xs = negative check_414b8e932f98_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_414b8e932f98_7 xs = .no) :=
  ⟨positive_iff check_414b8e932f98_7 s allSeen xs, negative_iff check_414b8e932f98_7 s allSeen xs⟩
example : tests check_414b8e932f98_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
