import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二条（节选）　常务委员会任免国家机关工作人员，应当坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、充分发扬民主、严格依法办事有机统一。
义务履行逐份记录核对
-/
def check_ed6cacded8fd_2 : Rule :=
  ⟨"常务委员会任免国家机关工作人员", .duty, "坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、充分发扬民主、严格依法办事有机统一"⟩
theorem rule_ed6cacded8fd_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_ed6cacded8fd_2 s allSeen xs = positive check_ed6cacded8fd_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ed6cacded8fd_2 x) ∧
    (review check_ed6cacded8fd_2 s allSeen xs = negative check_ed6cacded8fd_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ed6cacded8fd_2 xs = .no) :=
  ⟨positive_iff check_ed6cacded8fd_2 s allSeen xs, negative_iff check_ed6cacded8fd_2 s allSeen xs⟩
example : tests check_ed6cacded8fd_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第十二条（节选）　省总工会应当会同省人民政府有关部门组建由高技能人才、劳模工匠和高等学校、科研院所专家等构成的评委专家库，满足不同类型竞赛评审需要。
义务履行逐份记录核对
-/
def check_a2bb8f6914d8_12 : Rule :=
  ⟨"省总工会", .duty, "会同省人民政府有关部门组建由高技能人才、劳模工匠和高等学校、科研院所专家等构成的评委专家库，满足不同类型竞赛评审需要"⟩
theorem rule_a2bb8f6914d8_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_a2bb8f6914d8_12 s allSeen xs = positive check_a2bb8f6914d8_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a2bb8f6914d8_12 x) ∧
    (review check_a2bb8f6914d8_12 s allSeen xs = negative check_a2bb8f6914d8_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a2bb8f6914d8_12 xs = .no) :=
  ⟨positive_iff check_a2bb8f6914d8_12 s allSeen xs, negative_iff check_a2bb8f6914d8_12 s allSeen xs⟩
example : tests check_a2bb8f6914d8_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第八条（节选）　工商业联合会、企业家协会、企业联合会、行业协会、商会等企业代表组织，应当引导、支持和帮助企业建立健全集体协商和集体合同制度。
义务履行逐份记录核对
-/
def check_2e375e61cdda_8 : Rule :=
  ⟨"工商业联合会、企业家协会、企业联合会、行业协会、商会等企业代表组织", .duty, "引导、支持和帮助企业建立健全集体协商和集体合同制度"⟩
theorem rule_2e375e61cdda_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_2e375e61cdda_8 s allSeen xs = positive check_2e375e61cdda_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2e375e61cdda_8 x) ∧
    (review check_2e375e61cdda_8 s allSeen xs = negative check_2e375e61cdda_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2e375e61cdda_8 xs = .no) :=
  ⟨positive_iff check_2e375e61cdda_8 s allSeen xs, negative_iff check_2e375e61cdda_8 s allSeen xs⟩
example : tests check_2e375e61cdda_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第四十二条（节选）　省人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_a3771ea957b4_42 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_a3771ea957b4_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_a3771ea957b4_42 s allSeen xs = positive check_a3771ea957b4_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a3771ea957b4_42 x) ∧
    (review check_a3771ea957b4_42 s allSeen xs = negative check_a3771ea957b4_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a3771ea957b4_42 xs = .no) :=
  ⟨positive_iff check_a3771ea957b4_42 s allSeen xs, negative_iff check_a3771ea957b4_42 s allSeen xs⟩
example : tests check_a3771ea957b4_42 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第十六条（节选）　公共体育设施管理单位应当考虑不同职业、不同年龄、不同体质公众的健身需求，完善相应全民健身设施，开展适合不同群体特点的健身活动。
义务履行逐份记录核对
-/
def check_0ddd2fef7141_16 : Rule :=
  ⟨"公共体育设施管理单位", .duty, "考虑不同职业、不同年龄、不同体质公众的健身需求，完善相应全民健身设施，开展适合不同群体特点的健身活动"⟩
theorem rule_0ddd2fef7141_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_0ddd2fef7141_16 s allSeen xs = positive check_0ddd2fef7141_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0ddd2fef7141_16 x) ∧
    (review check_0ddd2fef7141_16 s allSeen xs = negative check_0ddd2fef7141_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0ddd2fef7141_16 xs = .no) :=
  ⟨positive_iff check_0ddd2fef7141_16 s allSeen xs, negative_iff check_0ddd2fef7141_16 s allSeen xs⟩
example : tests check_0ddd2fef7141_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第三十七条（节选）　省人民政府农业行政主管部门可以根据本条例制定实施办法，报省人民政府批准后施行。
可选行为逐份记录核对
-/
def check_42084d06dd79_37 : Rule :=
  ⟨"省人民政府农业行政主管部门", .permission, "根据本条例制定实施办法，报省人民政府批准后施行"⟩
theorem rule_42084d06dd79_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_42084d06dd79_37 s allSeen xs = positive check_42084d06dd79_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_42084d06dd79_37 x) ∧
    (review check_42084d06dd79_37 s allSeen xs = negative check_42084d06dd79_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_42084d06dd79_37 xs = .no) :=
  ⟨positive_iff check_42084d06dd79_37 s allSeen xs, negative_iff check_42084d06dd79_37 s allSeen xs⟩
example : tests check_42084d06dd79_37 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第三十九条（节选）　税务机关应当公布并落实国家对农民合作社的相关税收优惠政策，为农民合作社办理税务手续提供服务。
义务履行逐份记录核对
-/
def check_93c79d4d222c_39 : Rule :=
  ⟨"税务机关", .duty, "公布并落实国家对农民合作社的相关税收优惠政策，为农民合作社办理税务手续提供服务"⟩
theorem rule_93c79d4d222c_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_93c79d4d222c_39 s allSeen xs = positive check_93c79d4d222c_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_93c79d4d222c_39 x) ∧
    (review check_93c79d4d222c_39 s allSeen xs = negative check_93c79d4d222c_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_93c79d4d222c_39 xs = .no) :=
  ⟨positive_iff check_93c79d4d222c_39 s allSeen xs, negative_iff check_93c79d4d222c_39 s allSeen xs⟩
example : tests check_93c79d4d222c_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第十六条（节选）　影视、广播、报刊等大众传播媒介以及行业组织和消费者协会等非广告性组织不得以任何名义、方式对经营者或者商品质量、商品价格、服务质量、服务价格等作虚假或者误导性宣传。
禁止行为逐份记录核对
-/
def check_6cd6b81ec9d7_16 : Rule :=
  ⟨"影视、广播、报刊等大众传播媒介以及行业组织和消费者协会等非广告性组织", .ban, "以任何名义、方式对经营者或者商品质量、商品价格、服务质量、服务价格等作虚假或者误导性宣传"⟩
theorem rule_6cd6b81ec9d7_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_6cd6b81ec9d7_16 s allSeen xs = positive check_6cd6b81ec9d7_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6cd6b81ec9d7_16 x) ∧
    (review check_6cd6b81ec9d7_16 s allSeen xs = negative check_6cd6b81ec9d7_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6cd6b81ec9d7_16 xs = .no) :=
  ⟨positive_iff check_6cd6b81ec9d7_16 s allSeen xs, negative_iff check_6cd6b81ec9d7_16 s allSeen xs⟩
example : tests check_6cd6b81ec9d7_16 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第四十六条（节选）　工会、共青团、妇联等和社会公益组织应当发挥各自优势，通过组织宣传、引导、示范以及志愿服务活动等方式，动员全社会共同参与生活垃圾分类活动。
义务履行逐份记录核对
-/
def check_8b9a2175b1ed_46 : Rule :=
  ⟨"工会、共青团、妇联等和社会公益组织", .duty, "发挥各自优势，通过组织宣传、引导、示范以及志愿服务活动等方式，动员全社会共同参与生活垃圾分类活动"⟩
theorem rule_8b9a2175b1ed_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_8b9a2175b1ed_46 s allSeen xs = positive check_8b9a2175b1ed_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8b9a2175b1ed_46 x) ∧
    (review check_8b9a2175b1ed_46 s allSeen xs = negative check_8b9a2175b1ed_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8b9a2175b1ed_46 xs = .no) :=
  ⟨positive_iff check_8b9a2175b1ed_46 s allSeen xs, negative_iff check_8b9a2175b1ed_46 s allSeen xs⟩
example : tests check_8b9a2175b1ed_46 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位、村民委员会、居民委员会和其他组织，应当依照本条例和有关法律的规定，制定和落实妇女权益的各项保障制度和措施，保障妇女享有与男子平等的权利和依法享有的特殊权益。
义务履行逐份记录核对
-/
def check_efb3addc320f_6 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、村民委员会、居民委员会和其他组织", .duty, "依照本条例和有关法律的规定，制定和落实妇女权益的各项保障制度和措施，保障妇女享有与男子平等的权利和依法享有的特殊权益"⟩
theorem rule_efb3addc320f_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_efb3addc320f_6 s allSeen xs = positive check_efb3addc320f_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_efb3addc320f_6 x) ∧
    (review check_efb3addc320f_6 s allSeen xs = negative check_efb3addc320f_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_efb3addc320f_6 xs = .no) :=
  ⟨positive_iff check_efb3addc320f_6 s allSeen xs, negative_iff check_efb3addc320f_6 s allSeen xs⟩
example : tests check_efb3addc320f_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第二十七条（节选）　各级人民政府及其教育行政部门、学校应当创造条件，保障贫困、残疾和流动人口中女性未成年人完成义务教育。
义务履行逐份记录核对
-/
def check_efb3addc320f_27 : Rule :=
  ⟨"各级人民政府及其教育行政部门、学校", .duty, "创造条件，保障贫困、残疾和流动人口中女性未成年人完成义务教育"⟩
theorem rule_efb3addc320f_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_efb3addc320f_27 s allSeen xs = positive check_efb3addc320f_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_efb3addc320f_27 x) ∧
    (review check_efb3addc320f_27 s allSeen xs = negative check_efb3addc320f_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_efb3addc320f_27 xs = .no) :=
  ⟨positive_iff check_efb3addc320f_27 s allSeen xs, negative_iff check_efb3addc320f_27 s allSeen xs⟩
example : tests check_efb3addc320f_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第四条（节选）　代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_ba99343dfed8_4 : Rule :=
  ⟨"代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_ba99343dfed8_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_ba99343dfed8_4 s allSeen xs = positive check_ba99343dfed8_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ba99343dfed8_4 x) ∧
    (review check_ba99343dfed8_4 s allSeen xs = negative check_ba99343dfed8_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ba99343dfed8_4 xs = .no) :=
  ⟨positive_iff check_ba99343dfed8_4 s allSeen xs, negative_iff check_ba99343dfed8_4 s allSeen xs⟩
example : tests check_ba99343dfed8_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第二十二条（节选）　人民政府应当在规定的期限内，向常务委员会报告上一年度本级预算执行和其他财政收支审计有关问题整改及相关决议执行情况。
义务履行逐份记录核对
-/
def check_8d5e0ad5b425_22 : Rule :=
  ⟨"人民政府", .duty, "在规定的期限内，向常务委员会报告上一年度本级预算执行和其他财政收支审计有关问题整改及相关决议执行情况"⟩
theorem rule_8d5e0ad5b425_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_8d5e0ad5b425_22 s allSeen xs = positive check_8d5e0ad5b425_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8d5e0ad5b425_22 x) ∧
    (review check_8d5e0ad5b425_22 s allSeen xs = negative check_8d5e0ad5b425_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8d5e0ad5b425_22 xs = .no) :=
  ⟨positive_iff check_8d5e0ad5b425_22 s allSeen xs, negative_iff check_8d5e0ad5b425_22 s allSeen xs⟩
example : tests check_8d5e0ad5b425_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第十五条（节选）　工会有权对企业、事业单位、社会组织实行民主管理制度的情况进行监督。
权利行使逐份记录核对
-/
def check_a3679e52960b_15 : Rule :=
  ⟨"工会", .right, "对企业、事业单位、社会组织实行民主管理制度的情况进行监督"⟩
theorem rule_a3679e52960b_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_a3679e52960b_15 s allSeen xs = positive check_a3679e52960b_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a3679e52960b_15 x) ∧
    (review check_a3679e52960b_15 s allSeen xs = negative check_a3679e52960b_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a3679e52960b_15 xs = .no) :=
  ⟨positive_iff check_a3679e52960b_15 s allSeen xs, negative_iff check_a3679e52960b_15 s allSeen xs⟩
example : tests check_a3679e52960b_15 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第七条（节选）　教师有权要求学校或者其他教育机构提供符合国家安全标准的教育教学、科研设施、设备和完成教育教学任务必需的教育教学用品。
权利行使逐份记录核对
-/
def check_63b1c111e238_7 : Rule :=
  ⟨"教师", .right, "要求学校或者其他教育机构提供符合国家安全标准的教育教学、科研设施、设备和完成教育教学任务必需的教育教学用品"⟩
theorem rule_63b1c111e238_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_63b1c111e238_7 s allSeen xs = positive check_63b1c111e238_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_63b1c111e238_7 x) ∧
    (review check_63b1c111e238_7 s allSeen xs = negative check_63b1c111e238_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_63b1c111e238_7 xs = .no) :=
  ⟨positive_iff check_63b1c111e238_7 s allSeen xs, negative_iff check_63b1c111e238_7 s allSeen xs⟩
example : tests check_63b1c111e238_7 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二十八条（节选）　县、乡人民政府应当为农村中小学校配套建设适量住房，供教师居住。
义务履行逐份记录核对
-/
def check_63b1c111e238_28 : Rule :=
  ⟨"县、乡人民政府", .duty, "为农村中小学校配套建设适量住房，供教师居住"⟩
theorem rule_63b1c111e238_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_63b1c111e238_28 s allSeen xs = positive check_63b1c111e238_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_63b1c111e238_28 x) ∧
    (review check_63b1c111e238_28 s allSeen xs = negative check_63b1c111e238_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_63b1c111e238_28 xs = .no) :=
  ⟨positive_iff check_63b1c111e238_28 s allSeen xs, negative_iff check_63b1c111e238_28 s allSeen xs⟩
example : tests check_63b1c111e238_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第四十二条（节选）　受洪水威胁地区的企业、事业单位应当自筹资金，在人民政府水行政主管部门指导下修建必要的防洪自保工程；
义务履行逐份记录核对
-/
def check_b1dc87ef592f_42 : Rule :=
  ⟨"受洪水威胁地区的企业、事业单位", .duty, "自筹资金，在人民政府水行政主管部门指导下修建必要的防洪自保工程"⟩
theorem rule_b1dc87ef592f_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_b1dc87ef592f_42 s allSeen xs = positive check_b1dc87ef592f_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b1dc87ef592f_42 x) ∧
    (review check_b1dc87ef592f_42 s allSeen xs = negative check_b1dc87ef592f_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b1dc87ef592f_42 xs = .no) :=
  ⟨positive_iff check_b1dc87ef592f_42 s allSeen xs, negative_iff check_b1dc87ef592f_42 s allSeen xs⟩
example : tests check_b1dc87ef592f_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第二十九条（节选）　企业联合会、工商业联合会等企业代表组织应当支持、配合工会依法实施劳动法律监督。
义务履行逐份记录核对
-/
def check_2d720dfe8d41_29 : Rule :=
  ⟨"企业联合会、工商业联合会等企业代表组织", .duty, "支持、配合工会依法实施劳动法律监督"⟩
theorem rule_2d720dfe8d41_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_2d720dfe8d41_29 s allSeen xs = positive check_2d720dfe8d41_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2d720dfe8d41_29 x) ∧
    (review check_2d720dfe8d41_29 s allSeen xs = negative check_2d720dfe8d41_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2d720dfe8d41_29 xs = .no) :=
  ⟨positive_iff check_2d720dfe8d41_29 s allSeen xs, negative_iff check_2d720dfe8d41_29 s allSeen xs⟩
example : tests check_2d720dfe8d41_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第十八条（节选）　招标人应当同时向中标人提供工程款支付担保。
义务履行逐份记录核对
-/
def check_71241f330ea1_18 : Rule :=
  ⟨"招标人", .duty, "同时向中标人提供工程款支付担保"⟩
theorem rule_71241f330ea1_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_71241f330ea1_18 s allSeen xs = positive check_71241f330ea1_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_71241f330ea1_18 x) ∧
    (review check_71241f330ea1_18 s allSeen xs = negative check_71241f330ea1_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_71241f330ea1_18 xs = .no) :=
  ⟨positive_iff check_71241f330ea1_18 s allSeen xs, negative_iff check_71241f330ea1_18 s allSeen xs⟩
example : tests check_71241f330ea1_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十六条（节选）　有清真饮食习惯的少数民族人口较多的城镇街道、企业、事业单位，应当根据实际情况兴办民族托儿所和幼儿园。
义务履行逐份记录核对
-/
def check_3a2385d78f22_26 : Rule :=
  ⟨"有清真饮食习惯的少数民族人口较多的城镇街道、企业、事业单位", .duty, "根据实际情况兴办民族托儿所和幼儿园"⟩
theorem rule_3a2385d78f22_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a2385d78f22_26 s allSeen xs = positive check_3a2385d78f22_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a2385d78f22_26 x) ∧
    (review check_3a2385d78f22_26 s allSeen xs = negative check_3a2385d78f22_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a2385d78f22_26 xs = .no) :=
  ⟨positive_iff check_3a2385d78f22_26 s allSeen xs, negative_iff check_3a2385d78f22_26 s allSeen xs⟩
example : tests check_3a2385d78f22_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第四十条（节选）　河北省人民政府可以根据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_3a2385d78f22_40 : Rule :=
  ⟨"河北省人民政府", .permission, "根据本条例制定实施办法"⟩
theorem rule_3a2385d78f22_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a2385d78f22_40 s allSeen xs = positive check_3a2385d78f22_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a2385d78f22_40 x) ∧
    (review check_3a2385d78f22_40 s allSeen xs = negative check_3a2385d78f22_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a2385d78f22_40 xs = .no) :=
  ⟨positive_iff check_3a2385d78f22_40 s allSeen xs, negative_iff check_3a2385d78f22_40 s allSeen xs⟩
example : tests check_3a2385d78f22_40 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第四十四条（节选）　省人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_8a75f6250797_44 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_8a75f6250797_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_8a75f6250797_44 s allSeen xs = positive check_8a75f6250797_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8a75f6250797_44 x) ∧
    (review check_8a75f6250797_44 s allSeen xs = negative check_8a75f6250797_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8a75f6250797_44 xs = .no) :=
  ⟨positive_iff check_8a75f6250797_44 s allSeen xs, negative_iff check_8a75f6250797_44 s allSeen xs⟩
example : tests check_8a75f6250797_44 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十二条（节选）　村集体经济组织或者村民委员会应当按照法律、法规的规定和本村实际情况组织收入。
义务履行逐份记录核对
-/
def check_59bcded3f42a_12 : Rule :=
  ⟨"村集体经济组织或者村民委员会", .duty, "按照法律、法规的规定和本村实际情况组织收入"⟩
theorem rule_59bcded3f42a_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_59bcded3f42a_12 s allSeen xs = positive check_59bcded3f42a_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_59bcded3f42a_12 x) ∧
    (review check_59bcded3f42a_12 s allSeen xs = negative check_59bcded3f42a_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_59bcded3f42a_12 xs = .no) :=
  ⟨positive_iff check_59bcded3f42a_12 s allSeen xs, negative_iff check_59bcded3f42a_12 s allSeen xs⟩
example : tests check_59bcded3f42a_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第四十七条（节选）　省农业行政主管部门可以根据本条例会同财政部门制定实施办法，报省人民政府批准后施行。
可选行为逐份记录核对
-/
def check_59bcded3f42a_47 : Rule :=
  ⟨"省农业行政主管部门", .permission, "根据本条例会同财政部门制定实施办法，报省人民政府批准后施行"⟩
theorem rule_59bcded3f42a_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_59bcded3f42a_47 s allSeen xs = positive check_59bcded3f42a_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_59bcded3f42a_47 x) ∧
    (review check_59bcded3f42a_47 s allSeen xs = negative check_59bcded3f42a_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_59bcded3f42a_47 xs = .no) :=
  ⟨positive_iff check_59bcded3f42a_47 s allSeen xs, negative_iff check_59bcded3f42a_47 s allSeen xs⟩
example : tests check_59bcded3f42a_47 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第二十二条（节选）　各级人民政府水行政主管部门，应当引导、支持用水单位和个人兴建防渗漏水、喷灌、滴灌、微灌等节约用水工程，发挥水资源的最佳效益。
义务履行逐份记录核对
-/
def check_7c2b09fcee1e_22 : Rule :=
  ⟨"各级人民政府水行政主管部门", .duty, "引导、支持用水单位和个人兴建防渗漏水、喷灌、滴灌、微灌等节约用水工程，发挥水资源的最佳效益"⟩
theorem rule_7c2b09fcee1e_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_7c2b09fcee1e_22 s allSeen xs = positive check_7c2b09fcee1e_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7c2b09fcee1e_22 x) ∧
    (review check_7c2b09fcee1e_22 s allSeen xs = negative check_7c2b09fcee1e_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7c2b09fcee1e_22 xs = .no) :=
  ⟨positive_iff check_7c2b09fcee1e_22 s allSeen xs, negative_iff check_7c2b09fcee1e_22 s allSeen xs⟩
example : tests check_7c2b09fcee1e_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第三十四条（节选）　省人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_5fe9abf6c46b_34 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_5fe9abf6c46b_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_5fe9abf6c46b_34 s allSeen xs = positive check_5fe9abf6c46b_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5fe9abf6c46b_34 x) ∧
    (review check_5fe9abf6c46b_34 s allSeen xs = negative check_5fe9abf6c46b_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5fe9abf6c46b_34 xs = .no) :=
  ⟨positive_iff check_5fe9abf6c46b_34 s allSeen xs, negative_iff check_5fe9abf6c46b_34 s allSeen xs⟩
example : tests check_5fe9abf6c46b_34 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第二十一条（节选）　法律援助机构应当综合律师政治素质、业务能力、执业年限等选拔值班律师人选，建立值班律师名册或者值班律师库，值班律师从值班律师名册或者值班律师库中确定。
义务履行逐份记录核对
-/
def check_78fa0e06bc4f_21 : Rule :=
  ⟨"法律援助机构", .duty, "综合律师政治素质、业务能力、执业年限等选拔值班律师人选，建立值班律师名册或者值班律师库，值班律师从值班律师名册或者值班律师库中确定"⟩
theorem rule_78fa0e06bc4f_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_78fa0e06bc4f_21 s allSeen xs = positive check_78fa0e06bc4f_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_78fa0e06bc4f_21 x) ∧
    (review check_78fa0e06bc4f_21 s allSeen xs = negative check_78fa0e06bc4f_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_78fa0e06bc4f_21 xs = .no) :=
  ⟨positive_iff check_78fa0e06bc4f_21 s allSeen xs, negative_iff check_78fa0e06bc4f_21 s allSeen xs⟩
example : tests check_78fa0e06bc4f_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第十一条（节选）　县级以上人民政府有关部门、单位应当利用重大节日、纪念日和主题活动等，结合法律法规规章的公布施行，组织开展相应的法治宣传教育。
义务履行逐份记录核对
-/
def check_413d8c4abd9b_11 : Rule :=
  ⟨"县级以上人民政府有关部门、单位", .duty, "利用重大节日、纪念日和主题活动等，结合法律法规规章的公布施行，组织开展相应的法治宣传教育"⟩
theorem rule_413d8c4abd9b_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_413d8c4abd9b_11 s allSeen xs = positive check_413d8c4abd9b_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_413d8c4abd9b_11 x) ∧
    (review check_413d8c4abd9b_11 s allSeen xs = negative check_413d8c4abd9b_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_413d8c4abd9b_11 xs = .no) :=
  ⟨positive_iff check_413d8c4abd9b_11 s allSeen xs, negative_iff check_413d8c4abd9b_11 s allSeen xs⟩
example : tests check_413d8c4abd9b_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第二十一条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、法学会、残疾人联合会等群团组织，应当在各自的职责范围内，面向相关群体开展法治宣传教育。
义务履行逐份记录核对
-/
def check_413d8c4abd9b_21 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、法学会、残疾人联合会等群团组织", .duty, "在各自的职责范围内，面向相关群体开展法治宣传教育"⟩
theorem rule_413d8c4abd9b_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_413d8c4abd9b_21 s allSeen xs = positive check_413d8c4abd9b_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_413d8c4abd9b_21 x) ∧
    (review check_413d8c4abd9b_21 s allSeen xs = negative check_413d8c4abd9b_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_413d8c4abd9b_21 xs = .no) :=
  ⟨positive_iff check_413d8c4abd9b_21 s allSeen xs, negative_iff check_413d8c4abd9b_21 s allSeen xs⟩
example : tests check_413d8c4abd9b_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第五十一条（节选）　消费者权益保护委员会可以就开展市场消费分析中查明的事实及相关结论意见，向县级以上人民政府及其有关行政部门或者行业协会反映。
可选行为逐份记录核对
-/
def check_e832468b6ebf_51 : Rule :=
  ⟨"消费者权益保护委员会", .permission, "就开展市场消费分析中查明的事实及相关结论意见，向县级以上人民政府及其有关行政部门或者行业协会反映"⟩
theorem rule_e832468b6ebf_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_e832468b6ebf_51 s allSeen xs = positive check_e832468b6ebf_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e832468b6ebf_51 x) ∧
    (review check_e832468b6ebf_51 s allSeen xs = negative check_e832468b6ebf_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e832468b6ebf_51 xs = .no) :=
  ⟨positive_iff check_e832468b6ebf_51 s allSeen xs, negative_iff check_e832468b6ebf_51 s allSeen xs⟩
example : tests check_e832468b6ebf_51 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第二十九条（节选）　渔业行政主管部门应当在上级下达的捕捞限额指标内，批准发放捕捞许可证。
义务履行逐份记录核对
-/
def check_02a90266dee8_29 : Rule :=
  ⟨"渔业行政主管部门", .duty, "在上级下达的捕捞限额指标内，批准发放捕捞许可证"⟩
theorem rule_02a90266dee8_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_02a90266dee8_29 s allSeen xs = positive check_02a90266dee8_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_02a90266dee8_29 x) ∧
    (review check_02a90266dee8_29 s allSeen xs = negative check_02a90266dee8_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_02a90266dee8_29 xs = .no) :=
  ⟨positive_iff check_02a90266dee8_29 s allSeen xs, negative_iff check_02a90266dee8_29 s allSeen xs⟩
example : tests check_02a90266dee8_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第九条（节选）　制造、修理计量器具的单位和个人，应当具备与所制造、修理的计量器具相适应的设施、人员和检定仪器设备。
义务履行逐份记录核对
-/
def check_e319d6a5d829_9 : Rule :=
  ⟨"制造、修理计量器具的单位和个人", .duty, "具备与所制造、修理的计量器具相适应的设施、人员和检定仪器设备"⟩
theorem rule_e319d6a5d829_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_e319d6a5d829_9 s allSeen xs = positive check_e319d6a5d829_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e319d6a5d829_9 x) ∧
    (review check_e319d6a5d829_9 s allSeen xs = negative check_e319d6a5d829_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e319d6a5d829_9 xs = .no) :=
  ⟨positive_iff check_e319d6a5d829_9 s allSeen xs, negative_iff check_e319d6a5d829_9 s allSeen xs⟩
example : tests check_e319d6a5d829_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第二十七条（节选）　省人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_a0af615bae36_27 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_a0af615bae36_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_a0af615bae36_27 s allSeen xs = positive check_a0af615bae36_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a0af615bae36_27 x) ∧
    (review check_a0af615bae36_27 s allSeen xs = negative check_a0af615bae36_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a0af615bae36_27 xs = .no) :=
  ⟨positive_iff check_a0af615bae36_27 s allSeen xs, negative_iff check_a0af615bae36_27 s allSeen xs⟩
example : tests check_a0af615bae36_27 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
