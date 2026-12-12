import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六条（节选）　对在自贸试验区改革创新工作中作出突出贡献的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_fa197034e485_6 : Rule :=
  ⟨"对", "在自贸试验区改革创新工作中作出突出贡献的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_fa197034e485_6 (e : Evidence) :
    review check_fa197034e485_6 e = .listed ↔ ready check_fa197034e485_6 e :=
  ready_iff check_fa197034e485_6 e
example : tests check_fa197034e485_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第七条（节选）　市人民政府、市卫生行政管理部门、市红十字会对在人体器官捐献工作中做出突出成绩的单位和个人给予奖励。
奖励适用对象核对
-/
def check_d49b3a6daff5_7 : Rule :=
  ⟨"市人民政府、市卫生行政管理部门、市红十字会对", "在人体器官捐献工作中做出突出成绩的", true, true, "给予", .reward⟩
theorem rule_d49b3a6daff5_7 (e : Evidence) :
    review check_d49b3a6daff5_7 e = .reward ↔ ready check_d49b3a6daff5_7 e :=
  ready_iff check_d49b3a6daff5_7 e
example : tests check_d49b3a6daff5_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第八条（节选）　本市对在优化营商环境工作中作出显著成绩的单位和个人，按照有关规定给予奖励。
奖励适用对象核对
-/
def check_f1fa9058ea0b_8 : Rule :=
  ⟨"本市对", "在优化营商环境工作中作出显著成绩的", true, true, "，按照有关规定给予", .reward⟩
theorem rule_f1fa9058ea0b_8 (e : Evidence) :
    review check_f1fa9058ea0b_8 e = .reward ↔ ready check_f1fa9058ea0b_8 e :=
  ready_iff check_f1fa9058ea0b_8 e
example : tests check_f1fa9058ea0b_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第六条（节选）　各级人民政府及其主管部门鼓励建设低能耗、低污染的供热项目，严格控制新建高能耗、高污染的供热项目，对在供热节能减排工作中做出显著成绩的单位和个人，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_0ce0f903c0b2_6 : Rule :=
  ⟨"各级人民政府及其主管部门鼓励建设低能耗、低污染的供热项目，严格控制新建高能耗、高污染的供热项目，对", "在供热节能减排工作中做出显著成绩的", true, true, "，给予", .combined⟩
theorem rule_0ce0f903c0b2_6 (e : Evidence) :
    review check_0ce0f903c0b2_6 e = .combined ↔ ready check_0ce0f903c0b2_6 e :=
  ready_iff check_0ce0f903c0b2_6 e
example : tests check_0ce0f903c0b2_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第八条（节选）　对农业机械化促进和农业机械管理工作做出显著成绩的单位和个人，由市和有农业的区人民政府或者市农业机械化主管部门按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_140d55b85f46_8 : Rule :=
  ⟨"对", "农业机械化促进和农业机械管理工作做出显著成绩的", true, true, "，由市和有农业的区人民政府或者市农业机械化主管部门按照有关规定给予", .both⟩
theorem rule_140d55b85f46_8 (e : Evidence) :
    review check_140d55b85f46_8 e = .both ↔ ready check_140d55b85f46_8 e :=
  ready_iff check_140d55b85f46_8 e
example : tests check_140d55b85f46_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十条（节选）　市和区人民政府及其有关部门对在本市历史文化名城保护工作中做出突出贡献的单位和个人，按照国家和本市有关规定给予奖励。
奖励适用对象核对
-/
def check_cb0a147a2168_10 : Rule :=
  ⟨"市和区人民政府及其有关部门对", "在本市历史文化名城保护工作中做出突出贡献的", true, true, "，按照国家和本市有关规定给予", .reward⟩
theorem rule_cb0a147a2168_10 (e : Evidence) :
    review check_cb0a147a2168_10 e = .reward ↔ ready check_cb0a147a2168_10 e :=
  ready_iff check_cb0a147a2168_10 e
example : tests check_cb0a147a2168_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十一条（节选）　对在历史风貌建筑保护中做出显著成绩的单位和个人，由市或者区人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_69180cb24895_11 : Rule :=
  ⟨"对", "在历史风貌建筑保护中做出显著成绩的", true, true, "，由市或者区人民政府给予", .both⟩
theorem rule_69180cb24895_11 (e : Evidence) :
    review check_69180cb24895_11 e = .both ↔ ready check_69180cb24895_11 e :=
  ready_iff check_69180cb24895_11 e
example : tests check_69180cb24895_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第九条（节选）　市和区人民政府对在农业技术推广工作中作出突出成绩的单位和个人，应当给予奖励。
奖励适用对象核对
-/
def check_dbe5e9489fa4_9 : Rule :=
  ⟨"市和区人民政府对", "在农业技术推广工作中作出突出成绩的", true, true, "，应当给予", .reward⟩
theorem rule_dbe5e9489fa4_9 (e : Evidence) :
    review check_dbe5e9489fa4_9 e = .reward ↔ ready check_dbe5e9489fa4_9 e :=
  ready_iff check_dbe5e9489fa4_9 e
example : tests check_dbe5e9489fa4_9 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第七条（节选）　各级人民政府对造林绿化、保护森林资源和林业科学研究及推广做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_2e2c415bb730_7 : Rule :=
  ⟨"各级人民政府对", "造林绿化、保护森林资源和林业科学研究及推广做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_2e2c415bb730_7 (e : Evidence) :
    review check_2e2c415bb730_7 e = .both ↔ ready check_2e2c415bb730_7 e :=
  ready_iff check_2e2c415bb730_7 e
example : tests check_2e2c415bb730_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第三十条（节选）　市和区人民政府对在促进就业工作中做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_afe5a4bb5fd6_30 : Rule :=
  ⟨"市和区人民政府对", "在促进就业工作中做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_afe5a4bb5fd6_30 (e : Evidence) :
    review check_afe5a4bb5fd6_30 e = .both ↔ ready check_afe5a4bb5fd6_30 e :=
  ready_iff check_afe5a4bb5fd6_30 e
example : tests check_afe5a4bb5fd6_30 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第二十八条（节选）　市和区人民政府及有关部门、市和区总工会对在工会劳动法律监督工作中取得显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_6583d99f1c45_28 : Rule :=
  ⟨"市和区人民政府及有关部门、市和区总工会对", "在工会劳动法律监督工作中取得显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_6583d99f1c45_28 (e : Evidence) :
    review check_6583d99f1c45_28 e = .both ↔ ready check_6583d99f1c45_28 e :=
  ready_iff check_6583d99f1c45_28 e
example : tests check_6583d99f1c45_28 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第十一条（节选）　对在市容和环境卫生工作中成绩显著的单位和个人，由市和区人民政府按照有关规定给予奖励。
奖励适用对象核对
-/
def check_d33e5e249ba3_11 : Rule :=
  ⟨"对", "在市容和环境卫生工作中成绩显著的", true, true, "，由市和区人民政府按照有关规定给予", .reward⟩
theorem rule_d33e5e249ba3_11 (e : Evidence) :
    review check_d33e5e249ba3_11 e = .reward ↔ ready check_d33e5e249ba3_11 e :=
  ready_iff check_d33e5e249ba3_11 e
example : tests check_d33e5e249ba3_11 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第七条（节选）　本市对在建筑节能工作中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_733c1a1fa6bb_7 : Rule :=
  ⟨"本市对", "在建筑节能工作中做出显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_733c1a1fa6bb_7 (e : Evidence) :
    review check_733c1a1fa6bb_7 e = .both ↔ ready check_733c1a1fa6bb_7 e :=
  ready_iff check_733c1a1fa6bb_7 e
example : tests check_733c1a1fa6bb_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第九条（节选）　本市对在拥军优属工作中做出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_aa359b6e4a3e_9 : Rule :=
  ⟨"本市对", "在拥军优属工作中做出显著成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_aa359b6e4a3e_9 (e : Evidence) :
    review check_aa359b6e4a3e_9 e = .both ↔ ready check_aa359b6e4a3e_9 e :=
  ready_iff check_aa359b6e4a3e_9 e
example : tests check_aa359b6e4a3e_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第八条（节选）　市和区人民政府及其文化和旅游部门应当对促进旅游业发展做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5945dc7423fb_8 : Rule :=
  ⟨"市和区人民政府及其文化和旅游部门应当对", "促进旅游业发展做出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_5945dc7423fb_8 (e : Evidence) :
    review check_5945dc7423fb_8 e = .both ↔ ready check_5945dc7423fb_8 e :=
  ready_iff check_5945dc7423fb_8 e
example : tests check_5945dc7423fb_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第九条（节选）　对在档案收集、整理、保护、利用等方面做出突出贡献的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_a01d2347a516_9 : Rule :=
  ⟨"对", "在档案收集、整理、保护、利用等方面做出突出贡献的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_a01d2347a516_9 (e : Evidence) :
    review check_a01d2347a516_9 e = .listed ↔ ready check_a01d2347a516_9 e :=
  ready_iff check_a01d2347a516_9 e
example : tests check_a01d2347a516_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三十八条（节选）　各级人民政府对在爱国卫生工作中做出显著成绩的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_cdf1fbc5e57d_38 : Rule :=
  ⟨"各级人民政府对", "在爱国卫生工作中做出显著成绩的", true, true, "，应当给予", .either⟩
theorem rule_cdf1fbc5e57d_38 (e : Evidence) :
    review check_cdf1fbc5e57d_38 e = .either ↔ ready check_cdf1fbc5e57d_38 e :=
  ready_iff check_cdf1fbc5e57d_38 e
example : tests check_cdf1fbc5e57d_38 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第五条（节选）　各级人民政府和红十字会对积极参加献血活动和在献血工作中做出显著成绩的单位和个人，应当予以表彰。
表彰适用对象核对
-/
def check_56e5d664e1ad_5 : Rule :=
  ⟨"各级人民政府和红十字会对", "积极参加献血活动和在献血工作中做出显著成绩的", true, true, "，应当予以", .praise⟩
theorem rule_56e5d664e1ad_5 (e : Evidence) :
    review check_56e5d664e1ad_5 e = .praise ↔ ready check_56e5d664e1ad_5 e :=
  ready_iff check_56e5d664e1ad_5 e
example : tests check_56e5d664e1ad_5 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第六条（节选）　（五）对在献血工作中做出突出贡献的单位和个人给予奖励。
奖励适用对象核对
-/
def check_56e5d664e1ad_6 : Rule :=
  ⟨"（五）对", "在献血工作中做出突出贡献的", true, true, "给予", .reward⟩
theorem rule_56e5d664e1ad_6 (e : Evidence) :
    review check_56e5d664e1ad_6 e = .reward ↔ ready check_56e5d664e1ad_6 e :=
  ready_iff check_56e5d664e1ad_6 e
example : tests check_56e5d664e1ad_6 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第九条（节选）　本市对在生活垃圾管理工作以及相关综合利用活动中取得显著成绩的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_97e8557f0368_9 : Rule :=
  ⟨"本市对", "在生活垃圾管理工作以及相关综合利用活动中取得显著成绩的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_97e8557f0368_9 (e : Evidence) :
    review check_97e8557f0368_9 e = .listed ↔ ready check_97e8557f0368_9 e :=
  ready_iff check_97e8557f0368_9 e
example : tests check_97e8557f0368_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第十二条（节选）　市、区人民政府对在禁毒工作中有突出贡献的单位和个人，按照国家和本市有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_059695ed251c_12 : Rule :=
  ⟨"市、区人民政府对", "在禁毒工作中有突出贡献的", true, true, "，按照国家和本市有关规定予以", .both⟩
theorem rule_059695ed251c_12 (e : Evidence) :
    review check_059695ed251c_12 e = .both ↔ ready check_059695ed251c_12 e :=
  ready_iff check_059695ed251c_12 e
example : tests check_059695ed251c_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第十二条（节选）　对在本市粮食安全保障工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_23a30bbbffe6_12 : Rule :=
  ⟨"对", "在本市粮食安全保障工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_23a30bbbffe6_12 (e : Evidence) :
    review check_23a30bbbffe6_12 e = .both ↔ ready check_23a30bbbffe6_12 e :=
  ready_iff check_23a30bbbffe6_12 e
example : tests check_23a30bbbffe6_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第十一条（节选）　各级人民政府对在老年人教育事业中做出突出贡献的投资者、办学者、教学人员和管理人员以及其他为老年人教育事业贡献突出的单位、个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_6c21e014ad3a_11 : Rule :=
  ⟨"各级人民政府对", "在老年人教育事业中做出突出贡献的投资者、办学者、教学人员和管理人员以及其他为老年人教育事业贡献突出的", true, true, "，应当给予", .both⟩
theorem rule_6c21e014ad3a_11 (e : Evidence) :
    review check_6c21e014ad3a_11 e = .both ↔ ready check_6c21e014ad3a_11 e :=
  ready_iff check_6c21e014ad3a_11 e
example : tests check_6c21e014ad3a_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第七条（节选）　本市对在职业教育产教融合促进工作中做出显著成绩的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d81165adba48_7 : Rule :=
  ⟨"本市对", "在职业教育产教融合促进工作中做出显著成绩的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_d81165adba48_7 (e : Evidence) :
    review check_d81165adba48_7 e = .listed ↔ ready check_d81165adba48_7 e :=
  ready_iff check_d81165adba48_7 e
example : tests check_d81165adba48_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第十条（节选）　本市对在职业教育工作中做出显著成绩的单位和个人按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8b2b9d4ca953_10 : Rule :=
  ⟨"本市对", "在职业教育工作中做出显著成绩的", true, true, "按照有关规定给予", .listed⟩
theorem rule_8b2b9d4ca953_10 (e : Evidence) :
    review check_8b2b9d4ca953_10 e = .listed ↔ ready check_8b2b9d4ca953_10 e :=
  ready_iff check_8b2b9d4ca953_10 e
example : tests check_8b2b9d4ca953_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五十八条（节选）　市和区、县人民政府对在节能工作中取得显著成绩或者做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bd5974a5473a_58 : Rule :=
  ⟨"市和区、县人民政府对", "在节能工作中取得显著成绩或者做出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_bd5974a5473a_58 (e : Evidence) :
    review check_bd5974a5473a_58 e = .both ↔ ready check_bd5974a5473a_58 e :=
  ready_iff check_bd5974a5473a_58 e
example : tests check_bd5974a5473a_58 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第六条（节选）　市和区人民政府或者市场监督管理部门，对在计量工作中做出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7a93d9ae69e7_6 : Rule :=
  ⟨"市和区人民政府或者市场监督管理部门，对", "在计量工作中做出显著成绩的", true, true, "给予", .both⟩
theorem rule_7a93d9ae69e7_6 (e : Evidence) :
    review check_7a93d9ae69e7_6 e = .both ↔ ready check_7a93d9ae69e7_6 e :=
  ready_iff check_7a93d9ae69e7_6 e
example : tests check_7a93d9ae69e7_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第十条（节选）　本市对在长城保护中做出突出贡献的单位或者个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_64f87b800f49_10 : Rule :=
  ⟨"本市对", "在长城保护中做出突出贡献的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_64f87b800f49_10 (e : Evidence) :
    review check_64f87b800f49_10 e = .listed ↔ ready check_64f87b800f49_10 e :=
  ready_iff check_64f87b800f49_10 e
example : tests check_64f87b800f49_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第十二条（节选）　对在食品安全工作中做出突出贡献的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_19272fb95564_12 : Rule :=
  ⟨"对", "在食品安全工作中做出突出贡献的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_19272fb95564_12 (e : Evidence) :
    review check_19272fb95564_12 e = .listed ↔ ready check_19272fb95564_12 e :=
  ready_iff check_19272fb95564_12 e
example : tests check_19272fb95564_12 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
