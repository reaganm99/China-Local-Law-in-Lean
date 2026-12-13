import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第十四条（节选）　市人大常委会应当对被提请任命的人员，在任命前进行法律、法规等知识的测试。
义务履行逐份记录核对
-/
def check_9fe493ce44e8_14 : Rule :=
  ⟨"市人大常委会", .duty, "对被提请任命的人员，在任命前进行法律、法规等知识的测试"⟩
theorem rule_9fe493ce44e8_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_9fe493ce44e8_14 s allSeen xs = positive check_9fe493ce44e8_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9fe493ce44e8_14 x) ∧
    (review check_9fe493ce44e8_14 s allSeen xs = negative check_9fe493ce44e8_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9fe493ce44e8_14 xs = .no) :=
  ⟨positive_iff check_9fe493ce44e8_14 s allSeen xs, negative_iff check_9fe493ce44e8_14 s allSeen xs⟩
example : tests check_9fe493ce44e8_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
原文节选
第九条（节选）　市人民代表大会代表应主动向市人民代表大会常务委员会反映情况，提出建议、批评和意见。
义务履行逐份记录核对
-/
def check_342ec474b78a_9 : Rule :=
  ⟨"市人民代表大会代表", .duty, "主动向市人民代表大会常务委员会反映情况，提出建议、批评和意见"⟩
theorem rule_342ec474b78a_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_342ec474b78a_9 s allSeen xs = positive check_342ec474b78a_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_342ec474b78a_9 x) ∧
    (review check_342ec474b78a_9 s allSeen xs = negative check_342ec474b78a_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_342ec474b78a_9 xs = .no) :=
  ⟨positive_iff check_342ec474b78a_9 s allSeen xs, negative_iff check_342ec474b78a_9 s allSeen xs⟩
example : tests check_342ec474b78a_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
原文节选
第十条（节选）　市人民代表大会代表应密切联系人民群众，主动听取和反映人民群众的意见和要求，协助市人民政府推行工作。
义务履行逐份记录核对
-/
def check_342ec474b78a_10 : Rule :=
  ⟨"市人民代表大会代表", .duty, "密切联系人民群众，主动听取和反映人民群众的意见和要求，协助市人民政府推行工作"⟩
theorem rule_342ec474b78a_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_342ec474b78a_10 s allSeen xs = positive check_342ec474b78a_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_342ec474b78a_10 x) ∧
    (review check_342ec474b78a_10 s allSeen xs = negative check_342ec474b78a_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_342ec474b78a_10 xs = .no) :=
  ⟨positive_iff check_342ec474b78a_10 s allSeen xs, negative_iff check_342ec474b78a_10 s allSeen xs⟩
example : tests check_342ec474b78a_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第十八条（节选）　市人民政府、市中级人民法院和市人民检察院应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
义务履行逐份记录核对
-/
def check_d204bd00ac2f_18 : Rule :=
  ⟨"市人民政府、市中级人民法院和市人民检察院", .duty, "在决议规定的期限内，将执行决议的情况向常务委员会报告"⟩
theorem rule_d204bd00ac2f_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_d204bd00ac2f_18 s allSeen xs = positive check_d204bd00ac2f_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d204bd00ac2f_18 x) ∧
    (review check_d204bd00ac2f_18 s allSeen xs = negative check_d204bd00ac2f_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d204bd00ac2f_18 xs = .no) :=
  ⟨positive_iff check_d204bd00ac2f_18 s allSeen xs, negative_iff check_d204bd00ac2f_18 s allSeen xs⟩
example : tests check_d204bd00ac2f_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第十九条（节选）　有关机关应当在常务委员会全体会议上作关于议案的说明，常务委员会全体会议听取议案说明后，召开分组会议对议案进行审议；
义务履行逐份记录核对
-/
def check_37b178b023ed_19 : Rule :=
  ⟨"有关机关", .duty, "在常务委员会全体会议上作关于议案的说明，常务委员会全体会议听取议案说明后，召开分组会议对议案进行审议"⟩
theorem rule_37b178b023ed_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_37b178b023ed_19 s allSeen xs = positive check_37b178b023ed_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_37b178b023ed_19 x) ∧
    (review check_37b178b023ed_19 s allSeen xs = negative check_37b178b023ed_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_37b178b023ed_19 xs = .no) :=
  ⟨positive_iff check_37b178b023ed_19 s allSeen xs, negative_iff check_37b178b023ed_19 s allSeen xs⟩
example : tests check_37b178b023ed_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第四十五条（节选）　城乡规划主管部门不得在建设用地规划许可证中擅自改变作为国有土地使用权出让合同组成部分的规划条件。
禁止行为逐份记录核对
-/
def check_f61218c63b89_45 : Rule :=
  ⟨"城乡规划主管部门", .ban, "在建设用地规划许可证中擅自改变作为国有土地使用权出让合同组成部分的规划条件"⟩
theorem rule_f61218c63b89_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_f61218c63b89_45 s allSeen xs = positive check_f61218c63b89_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f61218c63b89_45 x) ∧
    (review check_f61218c63b89_45 s allSeen xs = negative check_f61218c63b89_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f61218c63b89_45 xs = .no) :=
  ⟨positive_iff check_f61218c63b89_45 s allSeen xs, negative_iff check_f61218c63b89_45 s allSeen xs⟩
example : tests check_f61218c63b89_45 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第三十条（节选）　供水、用水单位应做好节约用水统计工作，建立健全用水原始记录和统计台帐，定期向市城市节约用水行政主管部门填报供水、用水统计报表。
义务履行逐份记录核对
-/
def check_f0669015943f_30 : Rule :=
  ⟨"供水、用水单位", .duty, "做好节约用水统计工作，建立健全用水原始记录和统计台帐，定期向市城市节约用水行政主管部门填报供水、用水统计报表"⟩
theorem rule_f0669015943f_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_f0669015943f_30 s allSeen xs = positive check_f0669015943f_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f0669015943f_30 x) ∧
    (review check_f0669015943f_30 s allSeen xs = negative check_f0669015943f_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f0669015943f_30 xs = .no) :=
  ⟨positive_iff check_f0669015943f_30 s allSeen xs, negative_iff check_f0669015943f_30 s allSeen xs⟩
example : tests check_f0669015943f_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第十三条（节选）　村民会议有权撤销、变更村民委员会或者村民代表会议作出的不适当的决定、决议。
权利行使逐份记录核对
-/
def check_4fa1d4f2493f_13 : Rule :=
  ⟨"村民会议", .right, "撤销、变更村民委员会或者村民代表会议作出的不适当的决定、决议"⟩
theorem rule_4fa1d4f2493f_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_4fa1d4f2493f_13 s allSeen xs = positive check_4fa1d4f2493f_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4fa1d4f2493f_13 x) ∧
    (review check_4fa1d4f2493f_13 s allSeen xs = negative check_4fa1d4f2493f_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4fa1d4f2493f_13 xs = .no) :=
  ⟨positive_iff check_4fa1d4f2493f_13 s allSeen xs, negative_iff check_4fa1d4f2493f_13 s allSeen xs⟩
example : tests check_4fa1d4f2493f_13 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第十三条（节选）　殡葬管理机构和服务单位应加强管理，完善服务项目，提高服务质量。
义务履行逐份记录核对
-/
def check_4282971dfe6b_13 : Rule :=
  ⟨"殡葬管理机构和服务单位", .duty, "加强管理，完善服务项目，提高服务质量"⟩
theorem rule_4282971dfe6b_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_4282971dfe6b_13 s allSeen xs = positive check_4282971dfe6b_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4282971dfe6b_13 x) ∧
    (review check_4282971dfe6b_13 s allSeen xs = negative check_4282971dfe6b_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4282971dfe6b_13 xs = .no) :=
  ⟨positive_iff check_4282971dfe6b_13 s allSeen xs, negative_iff check_4282971dfe6b_13 s allSeen xs⟩
example : tests check_4282971dfe6b_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第二十九条（节选）　恒山风景名胜区管理机构，应当会同有关部门，加强对景区内的食品卫生、商品经营和服务质量等事项的监督和检查。
义务履行逐份记录核对
-/
def check_3c85cd6c83a1_29 : Rule :=
  ⟨"恒山风景名胜区管理机构", .duty, "会同有关部门，加强对景区内的食品卫生、商品经营和服务质量等事项的监督和检查"⟩
theorem rule_3c85cd6c83a1_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_3c85cd6c83a1_29 s allSeen xs = positive check_3c85cd6c83a1_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3c85cd6c83a1_29 x) ∧
    (review check_3c85cd6c83a1_29 s allSeen xs = negative check_3c85cd6c83a1_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3c85cd6c83a1_29 xs = .no) :=
  ⟨positive_iff check_3c85cd6c83a1_29 s allSeen xs, negative_iff check_3c85cd6c83a1_29 s allSeen xs⟩
example : tests check_3c85cd6c83a1_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
