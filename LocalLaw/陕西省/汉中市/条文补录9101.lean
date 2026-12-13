import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第八十一条（节选）　市人民代表大会常务委员会应当在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构和省人民代表大会常务委员会。
义务履行逐份记录核对
-/
def check_38e1a8e9af7a_81 : Rule :=
  ⟨"市人民代表大会常务委员会", .duty, "在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构和省人民代表大会常务委员会"⟩
theorem rule_38e1a8e9af7a_81 (s allSeen : Fact) (xs : List Entry) :
    (review check_38e1a8e9af7a_81 s allSeen xs = positive check_38e1a8e9af7a_81.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_38e1a8e9af7a_81 x) ∧
    (review check_38e1a8e9af7a_81 s allSeen xs = negative check_38e1a8e9af7a_81.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_38e1a8e9af7a_81 xs = .no) :=
  ⟨positive_iff check_38e1a8e9af7a_81 s allSeen xs, negative_iff check_38e1a8e9af7a_81 s allSeen xs⟩
example : tests check_38e1a8e9af7a_81 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第二十二条（节选）　国家机关、企业事业单位、社会团体和其他组织应当通过新时代文明实践场所、市民学校、道德讲堂、媒体等，开展社会主义核心价值观、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德、文明行为规范以及法律法规等宣传教育工作，传播文明行为先进事迹。
义务履行逐份记录核对
-/
def check_a28afd057b94_22 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他组织", .duty, "通过新时代文明实践场所、市民学校、道德讲堂、媒体等，开展社会主义核心价值观、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德、文明行为规范以及法律法规等宣传教育工作，传播文明行为先进事迹"⟩
theorem rule_a28afd057b94_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_a28afd057b94_22 s allSeen xs = positive check_a28afd057b94_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a28afd057b94_22 x) ∧
    (review check_a28afd057b94_22 s allSeen xs = negative check_a28afd057b94_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a28afd057b94_22 xs = .no) :=
  ⟨positive_iff check_a28afd057b94_22 s allSeen xs, negative_iff check_a28afd057b94_22 s allSeen xs⟩
example : tests check_a28afd057b94_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第二十七条（节选）　市、县（区）人民政府应当结合实际情况，根据本条例制定实施办法。
义务履行逐份记录核对
-/
def check_9d6f774e93e3_27 : Rule :=
  ⟨"市、县（区）人民政府", .duty, "结合实际情况，根据本条例制定实施办法"⟩
theorem rule_9d6f774e93e3_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d6f774e93e3_27 s allSeen xs = positive check_9d6f774e93e3_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d6f774e93e3_27 x) ∧
    (review check_9d6f774e93e3_27 s allSeen xs = negative check_9d6f774e93e3_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d6f774e93e3_27 xs = .no) :=
  ⟨positive_iff check_9d6f774e93e3_27 s allSeen xs, negative_iff check_9d6f774e93e3_27 s allSeen xs⟩
example : tests check_9d6f774e93e3_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第二十一条（节选）　市、县（区）工信、林业、科技等主管部门应当在藤条资源富集的村、镇，建设藤条去皮、软化、剖分等初加工基地。
义务履行逐份记录核对
-/
def check_b990a0f55b61_21 : Rule :=
  ⟨"市、县（区）工信、林业、科技等主管部门", .duty, "在藤条资源富集的村、镇，建设藤条去皮、软化、剖分等初加工基地"⟩
theorem rule_b990a0f55b61_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_b990a0f55b61_21 s allSeen xs = positive check_b990a0f55b61_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b990a0f55b61_21 x) ∧
    (review check_b990a0f55b61_21 s allSeen xs = negative check_b990a0f55b61_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b990a0f55b61_21 xs = .no) :=
  ⟨positive_iff check_b990a0f55b61_21 s allSeen xs, negative_iff check_b990a0f55b61_21 s allSeen xs⟩
example : tests check_b990a0f55b61_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
