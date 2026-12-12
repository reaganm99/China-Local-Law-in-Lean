import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第七条（节选）　对在保护管理古树、名木和古树后续资源工作中成绩显著的单位和个人，由古树名木行政主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c600f3dcce7b_7 : Rule :=
  ⟨"对", "在保护管理古树、名木和古树后续资源工作中成绩显著的", true, true, "，由古树名木行政主管部门给予", .listed⟩
theorem rule_c600f3dcce7b_7 (e : Evidence) :
    review check_c600f3dcce7b_7 e = .listed ↔ ready check_c600f3dcce7b_7 e :=
  ready_iff check_c600f3dcce7b_7 e
example : tests check_c600f3dcce7b_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第五十条（节选）　市、区人民政府对在循环经济发展工作中作出突出贡献的单位和个人应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f13be06f7fe1_50 : Rule :=
  ⟨"市、区人民政府对", "在循环经济发展工作中作出突出贡献的", true, true, "应当给予", .both⟩
theorem rule_f13be06f7fe1_50 (e : Evidence) :
    review check_f13be06f7fe1_50 e = .both ↔ ready check_f13be06f7fe1_50 e :=
  ready_iff check_f13be06f7fe1_50 e
example : tests check_f13be06f7fe1_50 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第二十二条（节选）　对在红十字事业中作出突出贡献的单位和个人，由市、区人民政府或者红十字会按照国家、省有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_40b5b63a820c_22 : Rule :=
  ⟨"对", "在红十字事业中作出突出贡献的", true, true, "，由市、区人民政府或者红十字会按照国家、省有关规定予以", .both⟩
theorem rule_40b5b63a820c_22 (e : Evidence) :
    review check_40b5b63a820c_22 e = .both ↔ ready check_40b5b63a820c_22 e :=
  ready_iff check_40b5b63a820c_22 e
example : tests check_40b5b63a820c_22 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第十二条（节选）　对在市容环境卫生工作中成绩显著的单位和个人，由市、区人民政府或者城市管理主管部门给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_9ac0f760eb03_12 : Rule :=
  ⟨"对", "在市容环境卫生工作中成绩显著的", true, true, "，由市、区人民政府或者城市管理主管部门给予", .either⟩
theorem rule_9ac0f760eb03_12 (e : Evidence) :
    review check_9ac0f760eb03_12 e = .either ↔ ready check_9ac0f760eb03_12 e :=
  ready_iff check_9ac0f760eb03_12 e
example : tests check_9ac0f760eb03_12 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第六条（节选）　市、区人民政府对在控制吸烟工作中做出显著成绩的单位和个人给予奖励。
奖励适用对象核对
-/
def check_a55396d5dbd2_6 : Rule :=
  ⟨"市、区人民政府对", "在控制吸烟工作中做出显著成绩的", true, true, "给予", .reward⟩
theorem rule_a55396d5dbd2_6 (e : Evidence) :
    review check_a55396d5dbd2_6 e = .reward ↔ ready check_a55396d5dbd2_6 e :=
  ready_iff check_a55396d5dbd2_6 e
example : tests check_a55396d5dbd2_6 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第十三条（节选）　市、区人民政府对促进本地旅游发展做出显著成绩的单位和个人给予奖励。
奖励适用对象核对
-/
def check_8ae7d6606ffe_13 : Rule :=
  ⟨"市、区人民政府对", "促进本地旅游发展做出显著成绩的", true, true, "给予", .reward⟩
theorem rule_8ae7d6606ffe_13 (e : Evidence) :
    review check_8ae7d6606ffe_13 e = .reward ↔ ready check_8ae7d6606ffe_13 e :=
  ready_iff check_8ae7d6606ffe_13 e
example : tests check_8ae7d6606ffe_13 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第七条（节选）　对在水土保持工作中成绩显著的单位和个人，由市、区人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e86d94a9dbed_7 : Rule :=
  ⟨"对", "在水土保持工作中成绩显著的", true, true, "，由市、区人民政府给予", .both⟩
theorem rule_e86d94a9dbed_7 (e : Evidence) :
    review check_e86d94a9dbed_7 e = .both ↔ ready check_e86d94a9dbed_7 e :=
  ready_iff check_e86d94a9dbed_7 e
example : tests check_e86d94a9dbed_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第五条（节选）　对在水资源保护方面做出显著成绩的单位和个人，由市、区人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_41e768e84e07_5 : Rule :=
  ⟨"对", "在水资源保护方面做出显著成绩的", true, true, "，由市、区人民政府给予", .both⟩
theorem rule_41e768e84e07_5 (e : Evidence) :
    review check_41e768e84e07_5 e = .both ↔ ready check_41e768e84e07_5 e :=
  ready_iff check_41e768e84e07_5 e
example : tests check_41e768e84e07_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第六条（节选）　市、区人民政府或者司法行政部门对在法律援助工作中作出突出贡献的单位和个人给予奖励。
奖励适用对象核对
-/
def check_f08b8d734dc0_6 : Rule :=
  ⟨"市、区人民政府或者司法行政部门对", "在法律援助工作中作出突出贡献的", true, true, "给予", .reward⟩
theorem rule_f08b8d734dc0_6 (e : Evidence) :
    review check_f08b8d734dc0_6 e = .reward ↔ ready check_f08b8d734dc0_6 e :=
  ready_iff check_f08b8d734dc0_6 e
example : tests check_f08b8d734dc0_6 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第六条（节选）　对在测绘科技进步中做出重要贡献的单位和个人，按照国家和本省、市的有关规定给予奖励。
奖励适用对象核对
-/
def check_b34aa2023799_6 : Rule :=
  ⟨"对", "在测绘科技进步中做出重要贡献的", true, true, "，按照国家和本省、市的有关规定给予", .reward⟩
theorem rule_b34aa2023799_6 (e : Evidence) :
    review check_b34aa2023799_6 e = .reward ↔ ready check_b34aa2023799_6 e :=
  ready_iff check_b34aa2023799_6 e
example : tests check_b34aa2023799_6 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第十条（节选）　对在终身学习促进工作、学习型社会和学习型城市建设中作出突出贡献的单位和个人，按照国家、省、市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f4d256f462ea_10 : Rule :=
  ⟨"对", "在终身学习促进工作、学习型社会和学习型城市建设中作出突出贡献的", true, true, "，按照国家、省、市有关规定给予", .listed⟩
theorem rule_f4d256f462ea_10 (e : Evidence) :
    review check_f4d256f462ea_10 e = .listed ↔ ready check_f4d256f462ea_10 e :=
  ready_iff check_f4d256f462ea_10 e
example : tests check_f4d256f462ea_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第九条（节选）　对在非物质文化遗产保护工作中作出显著成绩的单位和个人，按照国家、省、市相关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_4d444733aee1_9 : Rule :=
  ⟨"对", "在非物质文化遗产保护工作中作出显著成绩的", true, true, "，按照国家、省、市相关规定予以", .both⟩
theorem rule_4d444733aee1_9 (e : Evidence) :
    review check_4d444733aee1_9 e = .both ↔ ready check_4d444733aee1_9 e :=
  ready_iff check_4d444733aee1_9 e
example : tests check_4d444733aee1_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
