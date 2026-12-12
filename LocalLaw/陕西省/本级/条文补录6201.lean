import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十九条（节选）　〔查询记录〕对需经授权或者批准方可查询的公共信用信息，公共信用信息工作机构应当如实记录查询情况，
履行方式限定核对
-/
def check_dc5012fa6e24_29 : Rule :=
  ⟨"〔查询记录〕对需经授权或者批准方可查询的公共信用信息，公共信用信息工作机构应当", "记录查询情况", .truthful, none⟩
theorem rule_dc5012fa6e24_29 (e : Evidence) :
    review check_dc5012fa6e24_29 e = .met ↔ fulfilled check_dc5012fa6e24_29 e :=
  met_iff check_dc5012fa6e24_29 e
example : tests check_dc5012fa6e24_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第二十条（节选）　对公路造成较大损害的车辆，必须立即停车，
履行时间限定核对
-/
def check_ac112346eb59_20 : Rule :=
  ⟨"对公路造成较大损害的车辆，必须", "停车", .immediate, none⟩
theorem rule_ac112346eb59_20 (e : Evidence) :
    review check_ac112346eb59_20 e = .met ↔ fulfilled check_ac112346eb59_20 e :=
  met_iff check_ac112346eb59_20 e
example : tests check_ac112346eb59_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第四十三条（节选）　在道路两侧栽培、修剪树木、花卉等产生的枝叶、泥土，作业单位应当及时清除。
履行时间限定核对
-/
def check_2e08932e9c88_43 : Rule :=
  ⟨"在道路两侧栽培、修剪树木、花卉等产生的枝叶、泥土，作业单位应当", "清除", .timely, none⟩
theorem rule_2e08932e9c88_43 (e : Evidence) :
    review check_2e08932e9c88_43 e = .met ↔ fulfilled check_2e08932e9c88_43 e :=
  met_iff check_2e08932e9c88_43 e
example : tests check_2e08932e9c88_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第二十一条（节选）　竣工后，应当及时清理现场，
履行时间限定核对
-/
def check_791e915abcf8_21 : Rule :=
  ⟨"竣工后，应当", "清理现场", .timely, none⟩
theorem rule_791e915abcf8_21 (e : Evidence) :
    review check_791e915abcf8_21 e = .met ↔ fulfilled check_791e915abcf8_21 e :=
  met_iff check_791e915abcf8_21 e
example : tests check_791e915abcf8_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第二十条（节选）　对符合公共租赁住房、廉租房和经济适用住房保障条件的城市见义勇为人员家庭，应当优先纳入住房保障范围，
履行方式限定核对
-/
def check_4ca281ff9f8d_20 : Rule :=
  ⟨"对符合公共租赁住房、廉租房和经济适用住房保障条件的城市见义勇为人员家庭，应当", "纳入住房保障范围", .priority, none⟩
theorem rule_4ca281ff9f8d_20 (e : Evidence) :
    review check_4ca281ff9f8d_20 e = .met ↔ fulfilled check_4ca281ff9f8d_20 e :=
  met_iff check_4ca281ff9f8d_20 e
example : tests check_4ca281ff9f8d_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第二十一条（节选）　收支账目应当及时公布，
履行时间限定核对
-/
def check_2d59d7ef1b29_21 : Rule :=
  ⟨"收支账目应当", "公布", .timely, none⟩
theorem rule_2d59d7ef1b29_21 (e : Evidence) :
    review check_2d59d7ef1b29_21 e = .met ↔ fulfilled check_2d59d7ef1b29_21 e :=
  met_iff check_2d59d7ef1b29_21 e
example : tests check_2d59d7ef1b29_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二十八条（节选）　个人为慈善事业做出突出贡献，或者受到县级以上人民政府及其有关部门慈善事业相关表彰奖励的，所在地民政部门或者慈善组织对其救助申请，应当优先给予救助。
履行方式限定核对
-/
def check_ede803ddb212_28 : Rule :=
  ⟨"个人为慈善事业做出突出贡献，或者受到县级以上人民政府及其有关部门慈善事业相关表彰奖励的，所在地民政部门或者慈善组织对其救助申请，应当", "给予救助", .priority, none⟩
theorem rule_ede803ddb212_28 (e : Evidence) :
    review check_ede803ddb212_28 e = .met ↔ fulfilled check_ede803ddb212_28 e :=
  met_iff check_ede803ddb212_28 e
example : tests check_ede803ddb212_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十九条（节选）　子女或者其他亲属经老年人同意借用老年人房屋的，到约定期限应当及时归还。
履行时间限定核对
-/
def check_d8db80da7842_19 : Rule :=
  ⟨"子女或者其他亲属经老年人同意借用老年人房屋的，到约定期限应当", "归还", .timely, none⟩
theorem rule_d8db80da7842_19 (e : Evidence) :
    review check_d8db80da7842_19 e = .met ↔ fulfilled check_d8db80da7842_19 e :=
  met_iff check_d8db80da7842_19 e
example : tests check_d8db80da7842_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第二十七条（节选）　县级以上人民政府在实施廉租住房、公共租赁住房等住房保障制度或者进行危旧房屋改造时，对符合条件的老年人或者老年人与子女共同居住的家庭，应当优先安排。
履行方式限定核对
-/
def check_d8db80da7842_27 : Rule :=
  ⟨"县级以上人民政府在实施廉租住房、公共租赁住房等住房保障制度或者进行危旧房屋改造时，对符合条件的老年人或者老年人与子女共同居住的家庭，应当", "安排", .priority, none⟩
theorem rule_d8db80da7842_27 (e : Evidence) :
    review check_d8db80da7842_27 e = .met ↔ fulfilled check_d8db80da7842_27 e :=
  met_iff check_d8db80da7842_27 e
example : tests check_d8db80da7842_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第五十四条（节选）　已建成的高速公路，未建有交通安全管理所需的场所、设施的，建设单位或者经营单位应当及时完善。
履行时间限定核对
-/
def check_d4eb0b0ee6bd_54 : Rule :=
  ⟨"已建成的高速公路，未建有交通安全管理所需的场所、设施的，建设单位或者经营单位应当", "完善", .timely, none⟩
theorem rule_d4eb0b0ee6bd_54 (e : Evidence) :
    review check_d4eb0b0ee6bd_54 e = .met ↔ fulfilled check_d4eb0b0ee6bd_54 e :=
  met_iff check_d4eb0b0ee6bd_54 e
example : tests check_d4eb0b0ee6bd_54 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第二条（节选）　本省各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_53526cf54b87_2 : Rule :=
  ⟨"本省各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_53526cf54b87_2 (e : Evidence) :
    review check_53526cf54b87_2 e = .met ↔ fulfilled check_53526cf54b87_2 e :=
  met_iff check_53526cf54b87_2 e
example : tests check_53526cf54b87_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十八条（节选）　在实施民生实事项目过程中，因不可抗力、政策变化等原因，需要对有关民生实事项目作重大调整或者暂缓、终止实施的，县（市、区）、乡（镇）人民政府应当及时报县（市、区）人民代表大会常务委员会、乡（镇）人民代表大会审议决定，
履行时间限定核对
-/
def check_5eb254539494_18 : Rule :=
  ⟨"在实施民生实事项目过程中，因不可抗力、政策变化等原因，需要对有关民生实事项目作重大调整或者暂缓、终止实施的，县（市、区）、乡（镇）人民政府应当", "报县（市、区）人民代表大会常务委员会、乡（镇）人民代表大会审议决定", .timely, none⟩
theorem rule_5eb254539494_18 (e : Evidence) :
    review check_5eb254539494_18 e = .met ↔ fulfilled check_5eb254539494_18 e :=
  met_iff check_5eb254539494_18 e
example : tests check_5eb254539494_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
