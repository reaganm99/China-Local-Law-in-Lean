import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五条（节选）　建立鼓励改革创新的激励机制，对自贸试验区建设作出重大成绩和突出贡献的单位和个人，按照规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_9698b9dfea35_5 : Rule :=
  ⟨"建立鼓励改革创新的激励机制，对", "自贸试验区建设作出重大成绩和突出贡献的", true, true, "，按照规定给予", .listed⟩
theorem rule_9698b9dfea35_5 (e : Evidence) :
    review check_9698b9dfea35_5 e = .listed ↔ ready check_9698b9dfea35_5 e :=
  ready_iff check_9698b9dfea35_5 e
example : tests check_9698b9dfea35_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第八条（节选）　对在发展散装水泥、预拌混凝土和预拌砂浆工作中做出显著成绩的单位和个人，由县级以上人民政府及其散装水泥行政主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ac211aa3058c_8 : Rule :=
  ⟨"对", "在发展散装水泥、预拌混凝土和预拌砂浆工作中做出显著成绩的", true, true, "，由县级以上人民政府及其散装水泥行政主管部门给予", .both⟩
theorem rule_ac211aa3058c_8 (e : Evidence) :
    review check_ac211aa3058c_8 e = .both ↔ ready check_ac211aa3058c_8 e :=
  ready_iff check_ac211aa3058c_8 e
example : tests check_ac211aa3058c_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第十条（节选）　对在促进茶产业发展中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0bfba7b0e29b_10 : Rule :=
  ⟨"对", "在促进茶产业发展中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_0bfba7b0e29b_10 (e : Evidence) :
    review check_0bfba7b0e29b_10 e = .listed ↔ ready check_0bfba7b0e29b_10 e :=
  ready_iff check_0bfba7b0e29b_10 e
example : tests check_0bfba7b0e29b_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第二十三条（节选）　（四）总结、推广内部审计工作先进经验，对内部审计工作成效显著的单位和个人给予表彰和奖励；
表彰和奖励适用对象核对
-/
def check_403083af73ea_23 : Rule :=
  ⟨"（四）总结、推广内部审计工作先进经验，对", "内部审计工作成效显著的", true, true, "给予", .both⟩
theorem rule_403083af73ea_23 (e : Evidence) :
    review check_403083af73ea_23 e = .both ↔ ready check_403083af73ea_23 e :=
  ready_iff check_403083af73ea_23 e
example : tests check_403083af73ea_23 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第九条（节选）　对在农村能源建设与管理中做出突出成绩的单位和个人，由县级以上人民政府或者农村能源主管部门给予表彰奖励。
表彰奖励适用对象核对
-/
def check_4d620c48defe_9 : Rule :=
  ⟨"对", "在农村能源建设与管理中做出突出成绩的", true, true, "，由县级以上人民政府或者农村能源主管部门给予", .combined⟩
theorem rule_4d620c48defe_9 (e : Evidence) :
    review check_4d620c48defe_9 e = .combined ↔ ready check_4d620c48defe_9 e :=
  ready_iff check_4d620c48defe_9 e
example : tests check_4d620c48defe_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第七条（节选）　对在发展新型墙体材料工作中做出显著成绩的单位和个人，县级以上人民政府及其墙体材料主管部门按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f331111242ed_7 : Rule :=
  ⟨"对", "在发展新型墙体材料工作中做出显著成绩的", true, true, "，县级以上人民政府及其墙体材料主管部门按照国家有关规定给予", .both⟩
theorem rule_f331111242ed_7 (e : Evidence) :
    review check_f331111242ed_7 e = .both ↔ ready check_f331111242ed_7 e :=
  ready_iff check_f331111242ed_7 e
example : tests check_f331111242ed_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第七条（节选）　地方各级人民政府对在基本农田保护管理工作中取得显著成绩的单位和个人，应当给予奖励。
奖励适用对象核对
-/
def check_65c0a827f5db_7 : Rule :=
  ⟨"地方各级人民政府对", "在基本农田保护管理工作中取得显著成绩的", true, true, "，应当给予", .reward⟩
theorem rule_65c0a827f5db_7 (e : Evidence) :
    review check_65c0a827f5db_7 e = .reward ↔ ready check_65c0a827f5db_7 e :=
  ready_iff check_65c0a827f5db_7 e
example : tests check_65c0a827f5db_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第九条（节选）　对在支持、促进农民专业合作社事业发展中做出显著成绩的单位和个人，以及示范带动作用显著的农民专业合作社，按照国家和省有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_df2309c455d7_9 : Rule :=
  ⟨"对", "在支持、促进农民专业合作社事业发展中做出显著成绩的", true, true, "，以及示范带动作用显著的农民专业合作社，按照国家和省有关规定予以", .listed⟩
theorem rule_df2309c455d7_9 (e : Evidence) :
    review check_df2309c455d7_9 e = .listed ↔ ready check_df2309c455d7_9 e :=
  ready_iff check_df2309c455d7_9 e
example : tests check_df2309c455d7_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第八条（节选）　对在文物工作中做出突出贡献的单位或者个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_13b2d9a92c3e_8 : Rule :=
  ⟨"对", "在文物工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_13b2d9a92c3e_8 (e : Evidence) :
    review check_13b2d9a92c3e_8 e = .listed ↔ ready check_13b2d9a92c3e_8 e :=
  ready_iff check_13b2d9a92c3e_8 e
example : tests check_13b2d9a92c3e_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第六条（节选）　对在标准化工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bf4738d333a2_6 : Rule :=
  ⟨"对", "在标准化工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_bf4738d333a2_6 (e : Evidence) :
    review check_bf4738d333a2_6 e = .both ↔ ready check_bf4738d333a2_6 e :=
  ready_iff check_bf4738d333a2_6 e
example : tests check_bf4738d333a2_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第五条（节选）　对在红十字事业中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_91d7f8d04b25_5 : Rule :=
  ⟨"对", "在红十字事业中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_91d7f8d04b25_5 (e : Evidence) :
    review check_91d7f8d04b25_5 e = .listed ↔ ready check_91d7f8d04b25_5 e :=
  ready_iff check_91d7f8d04b25_5 e
example : tests check_91d7f8d04b25_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第七条（节选）　对在家庭教育工作中做出突出成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_129b2d25c469_7 : Rule :=
  ⟨"对", "在家庭教育工作中做出突出成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_129b2d25c469_7 (e : Evidence) :
    review check_129b2d25c469_7 e = .both ↔ ready check_129b2d25c469_7 e :=
  ready_iff check_129b2d25c469_7 e
example : tests check_129b2d25c469_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第六条（节选）　县级以上人民政府及其有关部门对在企业技术进步工作中作出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0eb8de38e23c_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在企业技术进步工作中作出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_0eb8de38e23c_6 (e : Evidence) :
    review check_0eb8de38e23c_6 e = .both ↔ ready check_0eb8de38e23c_6 e :=
  ready_iff check_0eb8de38e23c_6 e
example : tests check_0eb8de38e23c_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第九条（节选）　对在建筑市场管理中作出显著成绩的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7e4076edc1b0_9 : Rule :=
  ⟨"对", "在建筑市场管理中作出显著成绩的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_7e4076edc1b0_9 (e : Evidence) :
    review check_7e4076edc1b0_9 e = .listed ↔ ready check_7e4076edc1b0_9 e :=
  ready_iff check_7e4076edc1b0_9 e
example : tests check_7e4076edc1b0_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第八条（节选）　对拥军优属成绩显著的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_95cb8e645411_8 : Rule :=
  ⟨"对", "拥军优属成绩显著的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_95cb8e645411_8 (e : Evidence) :
    review check_95cb8e645411_8 e = .listed ↔ ready check_95cb8e645411_8 e :=
  ready_iff check_95cb8e645411_8 e
example : tests check_95cb8e645411_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第八条（节选）　对在知识产权保护和促进工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_ba9d82092c0d_8 : Rule :=
  ⟨"对", "在知识产权保护和促进工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_ba9d82092c0d_8 (e : Evidence) :
    review check_ba9d82092c0d_8 e = .listed ↔ ready check_ba9d82092c0d_8 e :=
  ready_iff check_ba9d82092c0d_8 e
example : tests check_ba9d82092c0d_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第七条（节选）　对在矿区生态保护修复工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_113bc7058f59_7 : Rule :=
  ⟨"对", "在矿区生态保护修复工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_113bc7058f59_7 (e : Evidence) :
    review check_113bc7058f59_7 e = .listed ↔ ready check_113bc7058f59_7 e :=
  ready_iff check_113bc7058f59_7 e
example : tests check_113bc7058f59_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第四十九条（节选）　对在红色资源保护和传承工作中作出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_e62c607305a7_49 : Rule :=
  ⟨"对", "在红色资源保护和传承工作中作出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_e62c607305a7_49 (e : Evidence) :
    review check_e62c607305a7_49 e = .listed ↔ ready check_e62c607305a7_49 e :=
  ready_iff check_e62c607305a7_49 e
example : tests check_e62c607305a7_49 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第三十五条（节选）　县级以上人民政府对质量管理水平高、成效显著，经济效益、社会效益、生态效益处于行业领先地位的单位和质量工作成绩突出的个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_9caecd392556_35 : Rule :=
  ⟨"县级以上人民政府对", "质量管理水平高、成效显著，经济效益、社会效益、生态效益处于行业领先地位的单位和质量工作成绩突出的", true, false, "，按照有关规定给予", .listed⟩
theorem rule_9caecd392556_35 (e : Evidence) :
    review check_9caecd392556_35 e = .listed ↔ ready check_9caecd392556_35 e :=
  ready_iff check_9caecd392556_35 e
example : tests check_9caecd392556_35 =
    [.listed, .otherRecipient, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第十一条（节选）　对维护铁路安全作出突出贡献的单位或者个人，按照国家及省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_312269b9ddcc_11 : Rule :=
  ⟨"对", "维护铁路安全作出突出贡献的", true, true, "，按照国家及省有关规定给予", .combined⟩
theorem rule_312269b9ddcc_11 (e : Evidence) :
    review check_312269b9ddcc_11 e = .combined ↔ ready check_312269b9ddcc_11 e :=
  ready_iff check_312269b9ddcc_11 e
example : tests check_312269b9ddcc_11 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第二十六条（节选）　对保护、利用和管理风景名胜资源作出重要贡献的单位和个人，由管委会或者黄山市人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f60178427837_26 : Rule :=
  ⟨"对", "保护、利用和管理风景名胜资源作出重要贡献的", true, true, "，由管委会或者黄山市人民政府给予", .both⟩
theorem rule_f60178427837_26 (e : Evidence) :
    review check_f60178427837_26 e = .both ↔ ready check_f60178427837_26 e :=
  ready_iff check_f60178427837_26 e
example : tests check_f60178427837_26 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
