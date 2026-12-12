import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四十条（节选）　代表资格审查委员会组成人员出缺时，应当及时补充，
履行时间限定核对
-/
def check_adb3eff7335a_40 : Rule :=
  ⟨"代表资格审查委员会组成人员出缺时，应当", "补充", .timely, none⟩
theorem rule_adb3eff7335a_40 (e : Evidence) :
    review check_adb3eff7335a_40 e = .met ↔ fulfilled check_adb3eff7335a_40 e :=
  met_iff check_adb3eff7335a_40 e
example : tests check_adb3eff7335a_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第三十四条（节选）　按照本条例规定应当公开后方可实施的事项，
履行方式限定核对
-/
def check_eae9ad3893a9_34 : Rule :=
  ⟨"按照本条例规定应当", "后方可实施的事项", .publicly, none⟩
theorem rule_eae9ad3893a9_34 (e : Evidence) :
    review check_eae9ad3893a9_34 e = .met ↔ fulfilled check_eae9ad3893a9_34 e :=
  met_iff check_eae9ad3893a9_34 e
example : tests check_eae9ad3893a9_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第四十五条（节选）　公路管理机构应当定期对收费公路及其附属设施进行检查，
履行时间限定核对
-/
def check_42190a381f1e_45 : Rule :=
  ⟨"公路管理机构应当", "对收费公路及其附属设施进行检查", .periodic, none⟩
theorem rule_42190a381f1e_45 (e : Evidence) :
    review check_42190a381f1e_45 e = .met ↔ fulfilled check_42190a381f1e_45 e :=
  met_iff check_42190a381f1e_45 e
example : tests check_42190a381f1e_45 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三十四条（节选）　鼓励房屋所有权人、使用人按照保护规划修缮历史建筑、治理不协调建筑，城市、县人民政府应当无偿提供设计方案和施工技术指导。
履行方式限定核对
-/
def check_19d203796cb7_34 : Rule :=
  ⟨"鼓励房屋所有权人、使用人按照保护规划修缮历史建筑、治理不协调建筑，城市、县人民政府应当", "提供设计方案和施工技术指导", .free, none⟩
theorem rule_19d203796cb7_34 (e : Evidence) :
    review check_19d203796cb7_34 e = .met ↔ fulfilled check_19d203796cb7_34 e :=
  met_iff check_19d203796cb7_34 e
example : tests check_19d203796cb7_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第四十四条（节选）　建筑垃圾应当及时清运，
履行时间限定核对
-/
def check_87fdbc05e6f0_44 : Rule :=
  ⟨"建筑垃圾应当", "清运", .timely, none⟩
theorem rule_87fdbc05e6f0_44 (e : Evidence) :
    review check_87fdbc05e6f0_44 e = .met ↔ fulfilled check_87fdbc05e6f0_44 e :=
  met_iff check_87fdbc05e6f0_44 e
example : tests check_87fdbc05e6f0_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第三十五条（节选）　城镇园林绿地应当定期维护，
履行时间限定核对
-/
def check_6a364033d690_35 : Rule :=
  ⟨"城镇园林绿地应当", "维护", .periodic, none⟩
theorem rule_6a364033d690_35 (e : Evidence) :
    review check_6a364033d690_35 e = .met ↔ fulfilled check_6a364033d690_35 e :=
  met_iff check_6a364033d690_35 e
example : tests check_6a364033d690_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第八条（节选）　县级以上人民政府教育督导机构负责对义务教育法律、法规执行情况，义务教育均衡发展状况，教育教学质量，素质教育实施情况等进行督导，督导报告应当及时向社会公布，
履行时间限定核对
-/
def check_2a9cad52974b_8 : Rule :=
  ⟨"县级以上人民政府教育督导机构负责对义务教育法律、法规执行情况，义务教育均衡发展状况，教育教学质量，素质教育实施情况等进行督导，督导报告应当", "向社会公布", .timely, none⟩
theorem rule_2a9cad52974b_8 (e : Evidence) :
    review check_2a9cad52974b_8 e = .met ↔ fulfilled check_2a9cad52974b_8 e :=
  met_iff check_2a9cad52974b_8 e
example : tests check_2a9cad52974b_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二十三条（节选）　代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，开展专题调研，被调研的单位应当如实介绍情况。
履行方式限定核对
-/
def check_7c3410b654ad_23 : Rule :=
  ⟨"代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，开展专题调研，被调研的单位应当", "介绍情况", .truthful, none⟩
theorem rule_7c3410b654ad_23 (e : Evidence) :
    review check_7c3410b654ad_23 e = .met ↔ fulfilled check_7c3410b654ad_23 e :=
  met_iff check_7c3410b654ad_23 e
example : tests check_7c3410b654ad_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第二十五条（节选）　从事交通运输的组织和个人，接到运送被征召预备役人员任务的通知或者被征召预备役人员提出运送请求，应当优先运送被征召的预备役人员。
履行方式限定核对
-/
def check_c3ed34ecc74f_25 : Rule :=
  ⟨"从事交通运输的组织和个人，接到运送被征召预备役人员任务的通知或者被征召预备役人员提出运送请求，应当", "运送被征召的预备役人员", .priority, none⟩
theorem rule_c3ed34ecc74f_25 (e : Evidence) :
    review check_c3ed34ecc74f_25 e = .met ↔ fulfilled check_c3ed34ecc74f_25 e :=
  met_iff check_c3ed34ecc74f_25 e
example : tests check_c3ed34ecc74f_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第二十二条（节选）　县级以上人民政府在实施城镇保障性安居工程和农村危房改造时，对符合条件的老年人应当优先安排。
履行方式限定核对
-/
def check_d192356ce639_22 : Rule :=
  ⟨"县级以上人民政府在实施城镇保障性安居工程和农村危房改造时，对符合条件的老年人应当", "安排", .priority, none⟩
theorem rule_d192356ce639_22 (e : Evidence) :
    review check_d192356ce639_22 e = .met ↔ fulfilled check_d192356ce639_22 e :=
  met_iff check_d192356ce639_22 e
example : tests check_d192356ce639_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第七条（节选）　鼓励单位和个人对违法食用、交易、猎捕野生动物的行为进行举报，有关部门接到举报应当及时处理。
履行时间限定核对
-/
def check_d9f667b498b0_7 : Rule :=
  ⟨"鼓励单位和个人对违法食用、交易、猎捕野生动物的行为进行举报，有关部门接到举报应当", "处理", .timely, none⟩
theorem rule_d9f667b498b0_7 (e : Evidence) :
    review check_d9f667b498b0_7 e = .met ↔ fulfilled check_d9f667b498b0_7 e :=
  met_iff check_d9f667b498b0_7 e
example : tests check_d9f667b498b0_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第十四条（节选）　律师依法同在押的犯罪嫌疑人、被告人通信，羁押机关应当及时转送。
履行时间限定核对
-/
def check_772230c88c82_14 : Rule :=
  ⟨"律师依法同在押的犯罪嫌疑人、被告人通信，羁押机关应当", "转送", .timely, none⟩
theorem rule_772230c88c82_14 (e : Evidence) :
    review check_772230c88c82_14 e = .met ↔ fulfilled check_772230c88c82_14 e :=
  met_iff check_772230c88c82_14 e
example : tests check_772230c88c82_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第二十二条（节选）　县级以上人民政府防汛抗旱指挥机构在干旱灾害发生或者发展可能性增大时，应当及时发布相应级别的预警，
履行时间限定核对
-/
def check_8f1c61244536_22 : Rule :=
  ⟨"县级以上人民政府防汛抗旱指挥机构在干旱灾害发生或者发展可能性增大时，应当", "发布相应级别的预警", .timely, none⟩
theorem rule_8f1c61244536_22 (e : Evidence) :
    review check_8f1c61244536_22 e = .met ↔ fulfilled check_8f1c61244536_22 e :=
  met_iff check_8f1c61244536_22 e
example : tests check_8f1c61244536_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第四十七条（节选）　表决结果应当当场公布。
履行时间限定核对
-/
def check_f0dd1ae32a6b_47 : Rule :=
  ⟨"表决结果应当", "公布", .onSite, none⟩
theorem rule_f0dd1ae32a6b_47 (e : Evidence) :
    review check_f0dd1ae32a6b_47 e = .met ↔ fulfilled check_f0dd1ae32a6b_47 e :=
  met_iff check_f0dd1ae32a6b_47 e
example : tests check_f0dd1ae32a6b_47 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第十一条（节选）　肥煤、焦煤、瘦煤、无烟煤等特殊和稀缺煤种应当优先用于冶金、化工、材料等行业，
履行方式限定核对
-/
def check_0606e41092f9_11 : Rule :=
  ⟨"肥煤、焦煤、瘦煤、无烟煤等特殊和稀缺煤种应当", "用于冶金、化工、材料等行业", .priority, none⟩
theorem rule_0606e41092f9_11 (e : Evidence) :
    review check_0606e41092f9_11 e = .met ↔ fulfilled check_0606e41092f9_11 e :=
  met_iff check_0606e41092f9_11 e
example : tests check_0606e41092f9_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第四十三条（节选）　为红十字事业发展做出突出贡献，本人或者其家庭遇到生活困难时，红十字会应当优先给予人道救助。
履行方式限定核对
-/
def check_ff18f64d3188_43 : Rule :=
  ⟨"为红十字事业发展做出突出贡献，本人或者其家庭遇到生活困难时，红十字会应当", "给予人道救助", .priority, none⟩
theorem rule_ff18f64d3188_43 (e : Evidence) :
    review check_ff18f64d3188_43 e = .met ↔ fulfilled check_ff18f64d3188_43 e :=
  met_iff check_ff18f64d3188_43 e
example : tests check_ff18f64d3188_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第二十八条（节选）　通信设施所有权人或者其委托的管理人应当定期检查、检修和维护通信设施，
履行时间限定核对
-/
def check_c877cf91a0ca_28 : Rule :=
  ⟨"通信设施所有权人或者其委托的管理人应当", "检查、检修和维护通信设施", .periodic, none⟩
theorem rule_c877cf91a0ca_28 (e : Evidence) :
    review check_c877cf91a0ca_28 e = .met ↔ fulfilled check_c877cf91a0ca_28 e :=
  met_iff check_c877cf91a0ca_28 e
example : tests check_c877cf91a0ca_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
