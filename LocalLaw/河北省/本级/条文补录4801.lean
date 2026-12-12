import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第八条（节选）　省、市人民政府及其文物行政部门、有关部门对在承德避暑山庄及周围寺庙保护工作中作出突出贡献的单位或者个人，给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_110a8015eabd_8 : Rule :=
  ⟨"省、市人民政府及其文物行政部门、有关部门对", "在承德避暑山庄及周围寺庙保护工作中作出突出贡献的", true, true, "，给予", .either⟩
theorem rule_110a8015eabd_8 (e : Evidence) :
    review check_110a8015eabd_8 e = .either ↔ ready check_110a8015eabd_8 e :=
  ready_iff check_110a8015eabd_8 e
example : tests check_110a8015eabd_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第十一条（节选）　县级以上人民政府对在乡村振兴促进工作中作出显著成绩的单位和个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8d090338a9f8_11 : Rule :=
  ⟨"县级以上人民政府对", "在乡村振兴促进工作中作出显著成绩的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_8d090338a9f8_11 (e : Evidence) :
    review check_8d090338a9f8_11 e = .both ↔ ready check_8d090338a9f8_11 e :=
  ready_iff check_8d090338a9f8_11 e
example : tests check_8d090338a9f8_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第七条（节选）　各级人民政府对在体育设施管理工作中作出突出贡献的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_d0ae82183e88_7 : Rule :=
  ⟨"各级人民政府对", "在体育设施管理工作中作出突出贡献的", true, true, "，应当给予", .either⟩
theorem rule_d0ae82183e88_7 (e : Evidence) :
    review check_d0ae82183e88_7 e = .either ↔ ready check_d0ae82183e88_7 e :=
  ready_iff check_d0ae82183e88_7 e
example : tests check_d0ae82183e88_7 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第十条（节选）　对在养老服务中做出突出贡献的单位和个人，由各级人民政府和有关部门按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_12d8829bab6e_10 : Rule :=
  ⟨"对", "在养老服务中做出突出贡献的", true, true, "，由各级人民政府和有关部门按照国家有关规定给予", .listed⟩
theorem rule_12d8829bab6e_10 (e : Evidence) :
    review check_12d8829bab6e_10 e = .listed ↔ ready check_12d8829bab6e_10 e :=
  ready_iff check_12d8829bab6e_10 e
example : tests check_12d8829bab6e_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第五十五条（节选）　地方人民政府对在发展循环经济中作出突出成绩和重大贡献的单位、个人，应当给予表彰和奖励；
表彰和奖励适用对象核对
-/
def check_7403c2f65118_55 : Rule :=
  ⟨"地方人民政府对", "在发展循环经济中作出突出成绩和重大贡献的", true, true, "，应当给予", .both⟩
theorem rule_7403c2f65118_55 (e : Evidence) :
    review check_7403c2f65118_55 e = .both ↔ ready check_7403c2f65118_55 e :=
  ready_iff check_7403c2f65118_55 e
example : tests check_7403c2f65118_55 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第十四条（节选）　各级人民政府或者有关部门应对在职工教育工作中作出显著成绩的单位和个人给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_5979f53dbc01_14 : Rule :=
  ⟨"各级人民政府或者有关部门应对", "在职工教育工作中作出显著成绩的", true, true, "给予", .either⟩
theorem rule_5979f53dbc01_14 (e : Evidence) :
    review check_5979f53dbc01_14 e = .either ↔ ready check_5979f53dbc01_14 e :=
  ready_iff check_5979f53dbc01_14 e
example : tests check_5979f53dbc01_14 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第六条（节选）　对在城市市容和环境卫生工作中做出显著成绩的单位和个人，由县级以上人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_204ded70c591_6 : Rule :=
  ⟨"对", "在城市市容和环境卫生工作中做出显著成绩的", true, true, "，由县级以上人民政府给予", .both⟩
theorem rule_204ded70c591_6 (e : Evidence) :
    review check_204ded70c591_6 e = .both ↔ ready check_204ded70c591_6 e :=
  ready_iff check_204ded70c591_6 e
example : tests check_204ded70c591_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第八条（节选）　县级以上人民政府、地方总工会对遵守劳动法律法规、保障职工合法权益和开展工会劳动法律监督成绩显著的单位和个人，按照有关规定给予奖励。
奖励适用对象核对
-/
def check_2d720dfe8d41_8 : Rule :=
  ⟨"县级以上人民政府、地方总工会对", "遵守劳动法律法规、保障职工合法权益和开展工会劳动法律监督成绩显著的", true, true, "，按照有关规定给予", .reward⟩
theorem rule_2d720dfe8d41_8 (e : Evidence) :
    review check_2d720dfe8d41_8 e = .reward ↔ ready check_2d720dfe8d41_8 e :=
  ready_iff check_2d720dfe8d41_8 e
example : tests check_2d720dfe8d41_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三十八条（节选）　认真执行本条例，对民族团结进步事业做出显著成绩的单位和个人，给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_3a2385d78f22_38 : Rule :=
  ⟨"认真执行本条例，对", "民族团结进步事业做出显著成绩的", true, true, "，给予", .either⟩
theorem rule_3a2385d78f22_38 (e : Evidence) :
    review check_3a2385d78f22_38 e = .either ↔ ready check_3a2385d78f22_38 e :=
  ready_iff check_3a2385d78f22_38 e
example : tests check_3a2385d78f22_38 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第七条（节选）　各级人民政府对在新闻工作中做出突出贡献的单位和个人，给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_8a75f6250797_7 : Rule :=
  ⟨"各级人民政府对", "在新闻工作中做出突出贡献的", true, true, "，给予", .either⟩
theorem rule_8a75f6250797_7 (e : Evidence) :
    review check_8a75f6250797_7 e = .either ↔ ready check_8a75f6250797_7 e :=
  ready_iff check_8a75f6250797_7 e
example : tests check_8a75f6250797_7 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第九条（节选）　对在档案收集、整理、保护、利用等方面做出突出贡献的单位和个人，按照国家和本省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_eba6ccc7c2d7_9 : Rule :=
  ⟨"对", "在档案收集、整理、保护、利用等方面做出突出贡献的", true, true, "，按照国家和本省有关规定给予", .listed⟩
theorem rule_eba6ccc7c2d7_9 (e : Evidence) :
    review check_eba6ccc7c2d7_9 e = .listed ↔ ready check_eba6ccc7c2d7_9 e :=
  ready_iff check_eba6ccc7c2d7_9 e
example : tests check_eba6ccc7c2d7_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第六条（节选）　对在民用建筑节能工作中做出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b8f215997880_6 : Rule :=
  ⟨"对", "在民用建筑节能工作中做出显著成绩的", true, true, "给予", .both⟩
theorem rule_b8f215997880_6 (e : Evidence) :
    review check_b8f215997880_6 e = .both ↔ ready check_b8f215997880_6 e :=
  ready_iff check_b8f215997880_6 e
example : tests check_b8f215997880_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第九条（节选）　对在河湖保护和治理中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_35e914854612_9 : Rule :=
  ⟨"对", "在河湖保护和治理中做出显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_35e914854612_9 (e : Evidence) :
    review check_35e914854612_9 e = .both ↔ ready check_35e914854612_9 e :=
  ready_iff check_35e914854612_9 e
example : tests check_35e914854612_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第四十二条（节选）　对在法治宣传教育工作中做出突出贡献或者成绩显著的单位和个人，按照国家和本省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_413d8c4abd9b_42 : Rule :=
  ⟨"对", "在法治宣传教育工作中做出突出贡献或者成绩显著的", true, true, "，按照国家和本省有关规定给予", .listed⟩
theorem rule_413d8c4abd9b_42 (e : Evidence) :
    review check_413d8c4abd9b_42 e = .listed ↔ ready check_413d8c4abd9b_42 e :=
  ready_iff check_413d8c4abd9b_42 e
example : tests check_413d8c4abd9b_42 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第二十七条（节选）　各级人民政府或者爱卫会对在爱国卫生工作中取得显著成绩的单位和个人，给予表彰或者奖励；
表彰或者奖励适用对象核对
-/
def check_b40629d06a8d_27 : Rule :=
  ⟨"各级人民政府或者爱卫会对", "在爱国卫生工作中取得显著成绩的", true, true, "，给予", .either⟩
theorem rule_b40629d06a8d_27 (e : Evidence) :
    review check_b40629d06a8d_27 e = .either ↔ ready check_b40629d06a8d_27 e :=
  ready_iff check_b40629d06a8d_27 e
example : tests check_b40629d06a8d_27 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第三十三条（节选）　对参加献血的个人以及在献血工作中做出显著成绩的个人和单位，按照国家和本省有关规定，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_f605177db084_33 : Rule :=
  ⟨"对", "参加献血的个人以及在献血工作中做出显著成绩的", true, true, "，按照国家和本省有关规定，给予", .combined⟩
theorem rule_f605177db084_33 (e : Evidence) :
    review check_f605177db084_33 e = .combined ↔ ready check_f605177db084_33 e :=
  ready_iff check_f605177db084_33 e
example : tests check_f605177db084_33 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第六条（节选）　各级人民政府或者卫生行政部门、盐业行政部门、供销合作社，对在食盐加碘消除碘缺乏危害工作中作出显著成绩的单位和个人予以表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_47ccbc2a936c_6 : Rule :=
  ⟨"各级人民政府或者卫生行政部门、盐业行政部门、供销合作社，对", "在食盐加碘消除碘缺乏危害工作中作出显著成绩的", true, true, "予以", .either⟩
theorem rule_47ccbc2a936c_6 (e : Evidence) :
    review check_47ccbc2a936c_6 e = .either ↔ ready check_47ccbc2a936c_6 e :=
  ready_iff check_47ccbc2a936c_6 e
example : tests check_47ccbc2a936c_6 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
