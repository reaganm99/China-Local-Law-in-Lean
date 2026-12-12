import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第十五条（节选）　市和区人民政府及其所属部门，企业、事业单位，应当对在继续教育中取得成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_fb856ee4d24c_15 : Rule :=
  ⟨"市和区人民政府及其所属部门，企业、事业单位，应当对", "在继续教育中取得成绩的", true, true, "给予", .both⟩
theorem rule_fb856ee4d24c_15 (e : Evidence) :
    review check_fb856ee4d24c_15 e = .both ↔ ready check_fb856ee4d24c_15 e :=
  ready_iff check_fb856ee4d24c_15 e
example : tests check_fb856ee4d24c_15 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第七条（节选）　本市对在公园建设、管理和保护工作中成绩显著的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ddf273c16e37_7 : Rule :=
  ⟨"本市对", "在公园建设、管理和保护工作中成绩显著的", true, true, "给予", .both⟩
theorem rule_ddf273c16e37_7 (e : Evidence) :
    review check_ddf273c16e37_7 e = .both ↔ ready check_ddf273c16e37_7 e :=
  ready_iff check_ddf273c16e37_7 e
example : tests check_ddf273c16e37_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第七条（节选）　市、区人民政府对在学前教育事业中做出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_6d5ae69b36cc_7 : Rule :=
  ⟨"市、区人民政府对", "在学前教育事业中做出突出贡献的", true, true, "，给予", .both⟩
theorem rule_6d5ae69b36cc_7 (e : Evidence) :
    review check_6d5ae69b36cc_7 e = .both ↔ ready check_6d5ae69b36cc_7 e :=
  ready_iff check_6d5ae69b36cc_7 e
example : tests check_6d5ae69b36cc_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第四条（节选）　市人民政府和郊区区县人民政府设立农业技术推广奖，对在农业技术推广工作中做出突出贡献的单位和个人给予奖励。
奖励适用对象核对
-/
def check_d0c79d6bb059_4 : Rule :=
  ⟨"市人民政府和郊区区县人民政府设立农业技术推广奖，对", "在农业技术推广工作中做出突出贡献的", true, true, "给予", .reward⟩
theorem rule_d0c79d6bb059_4 (e : Evidence) :
    review check_d0c79d6bb059_4 e = .reward ↔ ready check_d0c79d6bb059_4 e :=
  ready_iff check_d0c79d6bb059_4 e
example : tests check_d0c79d6bb059_4 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第七条（节选）　市和区人民政府对在促进农民专业合作社事业发展中做出显著成绩的单位和个人，予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_964a54902e2e_7 : Rule :=
  ⟨"市和区人民政府对", "在促进农民专业合作社事业发展中做出显著成绩的", true, true, "，予以", .listed⟩
theorem rule_964a54902e2e_7 (e : Evidence) :
    review check_964a54902e2e_7 e = .listed ↔ ready check_964a54902e2e_7 e :=
  ready_iff check_964a54902e2e_7 e
example : tests check_964a54902e2e_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第十二条（节选）　本市各级人民政府和有关部门对在社会主义建设中做出显著成绩的残疾人，以及在维护残疾人合法权益、发展残疾人事业、为残疾人服务等方面取得显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_d4c0b22ca88a_12 : Rule :=
  ⟨"本市各级人民政府和有关部门对", "在社会主义建设中做出显著成绩的残疾人，以及在维护残疾人合法权益、发展残疾人事业、为残疾人服务等方面取得显著成绩的", true, true, "，给予", .both⟩
theorem rule_d4c0b22ca88a_12 (e : Evidence) :
    review check_d4c0b22ca88a_12 e = .both ↔ ready check_d4c0b22ca88a_12 e :=
  ready_iff check_d4c0b22ca88a_12 e
example : tests check_d4c0b22ca88a_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第七条（节选）　对在气象工作中做出突出贡献的单位和个人，由市和区人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_de0bb4aa3ade_7 : Rule :=
  ⟨"对", "在气象工作中做出突出贡献的", true, true, "，由市和区人民政府给予", .both⟩
theorem rule_de0bb4aa3ade_7 (e : Evidence) :
    review check_de0bb4aa3ade_7 e = .both ↔ ready check_de0bb4aa3ade_7 e :=
  ready_iff check_de0bb4aa3ade_7 e
example : tests check_de0bb4aa3ade_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第二十条（节选）　对坚持矿山安全生产，防止矿山事故，参加矿山抢险救护，进行矿山安全科学技术研究等方面取得显著成绩的单位和个人，由各级人民政府及其有关主管部门或者矿山企业给予奖励。
奖励适用对象核对
-/
def check_290ebfbcc630_20 : Rule :=
  ⟨"对", "坚持矿山安全生产，防止矿山事故，参加矿山抢险救护，进行矿山安全科学技术研究等方面取得显著成绩的", true, true, "，由各级人民政府及其有关主管部门或者矿山企业给予", .reward⟩
theorem rule_290ebfbcc630_20 (e : Evidence) :
    review check_290ebfbcc630_20 e = .reward ↔ ready check_290ebfbcc630_20 e :=
  ready_iff check_290ebfbcc630_20 e
example : tests check_290ebfbcc630_20 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第六十三条（节选）　市和区人民政府对在节能工作中取得显著成绩或者作出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5f0023bddd78_63 : Rule :=
  ⟨"市和区人民政府对", "在节能工作中取得显著成绩或者作出突出贡献的", true, true, "，给予", .both⟩
theorem rule_5f0023bddd78_63 (e : Evidence) :
    review check_5f0023bddd78_63 e = .both ↔ ready check_5f0023bddd78_63 e :=
  ready_iff check_5f0023bddd78_63 e
example : tests check_5f0023bddd78_63 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第十七条（节选）　市和区、县人民政府及有关部门对在就业援助等促进就业工作中作出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_41920b4784ac_17 : Rule :=
  ⟨"市和区、县人民政府及有关部门对", "在就业援助等促进就业工作中作出显著成绩的", true, true, "，给予", .both⟩
theorem rule_41920b4784ac_17 (e : Evidence) :
    review check_41920b4784ac_17 e = .both ↔ ready check_41920b4784ac_17 e :=
  ready_iff check_41920b4784ac_17 e
example : tests check_41920b4784ac_17 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第九条（节选）　本市对在市容环境卫生工作中作出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_eece1816ecf7_9 : Rule :=
  ⟨"本市对", "在市容环境卫生工作中作出显著成绩的", true, true, "给予", .both⟩
theorem rule_eece1816ecf7_9 (e : Evidence) :
    review check_eece1816ecf7_9 e = .both ↔ ready check_eece1816ecf7_9 e :=
  ready_iff check_eece1816ecf7_9 e
example : tests check_eece1816ecf7_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第九条（节选）　对在征兵工作中做出显著成绩的单位和个人，由本市各级人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c8e0383d6045_9 : Rule :=
  ⟨"对", "在征兵工作中做出显著成绩的", true, true, "，由本市各级人民政府给予", .both⟩
theorem rule_c8e0383d6045_9 (e : Evidence) :
    review check_c8e0383d6045_9 e = .both ↔ ready check_c8e0383d6045_9 e :=
  ready_iff check_c8e0383d6045_9 e
example : tests check_c8e0383d6045_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第十条（节选）　本市对在文明行为促进工作中作出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f169fc7964b5_10 : Rule :=
  ⟨"本市对", "在文明行为促进工作中作出突出贡献的", true, true, "给予", .both⟩
theorem rule_f169fc7964b5_10 (e : Evidence) :
    review check_f169fc7964b5_10 e = .both ↔ ready check_f169fc7964b5_10 e :=
  ready_iff check_f169fc7964b5_10 e
example : tests check_f169fc7964b5_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第十四条（节选）　对参加献血的个人以及在献血工作中做出显著成绩的个人和单位，按照国家和本市有关规定，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_04091771d681_14 : Rule :=
  ⟨"对", "参加献血的个人以及在献血工作中做出显著成绩的", true, true, "，按照国家和本市有关规定，给予", .combined⟩
theorem rule_04091771d681_14 (e : Evidence) :
    review check_04091771d681_14 e = .combined ↔ ready check_04091771d681_14 e :=
  ready_iff check_04091771d681_14 e
example : tests check_04091771d681_14 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第十一条（节选）　本市对在生活垃圾管理工作中做出突出贡献和取得优异成绩的单位和个人给予奖励。
奖励适用对象核对
-/
def check_1cbc7a1b3f49_11 : Rule :=
  ⟨"本市对", "在生活垃圾管理工作中做出突出贡献和取得优异成绩的", true, true, "给予", .reward⟩
theorem rule_1cbc7a1b3f49_11 (e : Evidence) :
    review check_1cbc7a1b3f49_11 e = .reward ↔ ready check_1cbc7a1b3f49_11 e :=
  ready_iff check_1cbc7a1b3f49_11 e
example : tests check_1cbc7a1b3f49_11 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第十一条（节选）　对在知识产权保护及相关活动中作出突出贡献的个人和单位，按照国家和本市有关规定予以表彰奖励。
表彰奖励适用对象核对
-/
def check_37cf4ece56e5_11 : Rule :=
  ⟨"对", "在知识产权保护及相关活动中作出突出贡献的", true, true, "，按照国家和本市有关规定予以", .combined⟩
theorem rule_37cf4ece56e5_11 (e : Evidence) :
    review check_37cf4ece56e5_11 e = .combined ↔ ready check_37cf4ece56e5_11 e :=
  ready_iff check_37cf4ece56e5_11 e
example : tests check_37cf4ece56e5_11 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第七条（节选）　对在种质资源保护和良种选育、推广等工作中取得显著成绩的单位和个人，农业农村、园林绿化部门依照国家规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ea7d5f1b9db0_7 : Rule :=
  ⟨"对", "在种质资源保护和良种选育、推广等工作中取得显著成绩的", true, true, "，农业农村、园林绿化部门依照国家规定给予", .both⟩
theorem rule_ea7d5f1b9db0_7 (e : Evidence) :
    review check_ea7d5f1b9db0_7 e = .both ↔ ready check_ea7d5f1b9db0_7 e :=
  ready_iff check_ea7d5f1b9db0_7 e
example : tests check_ea7d5f1b9db0_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第十一条（节选）　本市对在绿化工作中做出显著成绩的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0073d439641f_11 : Rule :=
  ⟨"本市对", "在绿化工作中做出显著成绩的", true, true, "给予", .listed⟩
theorem rule_0073d439641f_11 (e : Evidence) :
    review check_0073d439641f_11 e = .listed ↔ ready check_0073d439641f_11 e :=
  ready_iff check_0073d439641f_11 e
example : tests check_0073d439641f_11 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第七条（节选）　本市对在节水工作中做出突出贡献的单位和个人，按照国家和本市有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_a06122e15e49_7 : Rule :=
  ⟨"本市对", "在节水工作中做出突出贡献的", true, true, "，按照国家和本市有关规定给予", .combined⟩
theorem rule_a06122e15e49_7 (e : Evidence) :
    review check_a06122e15e49_7 e = .combined ↔ ready check_a06122e15e49_7 e :=
  ready_iff check_a06122e15e49_7 e
example : tests check_a06122e15e49_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
