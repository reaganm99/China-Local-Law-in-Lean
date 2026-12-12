import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第六条（节选）　旗县级以上人民政府绿化委员会对在义务植树中做出显著成绩的单位和个人，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8070c128766c_6 : Rule :=
  ⟨"旗县级以上人民政府绿化委员会对", "在义务植树中做出显著成绩的", true, true, "，给予", .listed⟩
theorem rule_8070c128766c_6 (e : Evidence) :
    review check_8070c128766c_6 e = .listed ↔ ready check_8070c128766c_6 e :=
  ready_iff check_8070c128766c_6 e
example : tests check_8070c128766c_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第十条（节选）　保护区所在地旗县级以上人民政府对在保护区建设、保护和管理以及科学研究中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_67ce7b90eb86_10 : Rule :=
  ⟨"保护区所在地旗县级以上人民政府对", "在保护区建设、保护和管理以及科学研究中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_67ce7b90eb86_10 (e : Evidence) :
    review check_67ce7b90eb86_10 e = .both ↔ ready check_67ce7b90eb86_10 e :=
  ready_iff check_67ce7b90eb86_10 e
example : tests check_67ce7b90eb86_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第十条（节选）　对在行政复议工作中做出显著成绩的单位和个人，按照国家和自治区有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_87f5d04844de_10 : Rule :=
  ⟨"对", "在行政复议工作中做出显著成绩的", true, true, "，按照国家和自治区有关规定给予", .both⟩
theorem rule_87f5d04844de_10 (e : Evidence) :
    review check_87f5d04844de_10 e = .both ↔ ready check_87f5d04844de_10 e :=
  ready_iff check_87f5d04844de_10 e
example : tests check_87f5d04844de_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第二十四条（节选）　对在法治宣传教育工作中成绩突出的单位和个人，旗县级以上人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b811b8fb2bad_24 : Rule :=
  ⟨"对", "在法治宣传教育工作中成绩突出的", true, true, "，旗县级以上人民政府应当给予", .both⟩
theorem rule_b811b8fb2bad_24 (e : Evidence) :
    review check_b811b8fb2bad_24 e = .both ↔ ready check_b811b8fb2bad_24 e :=
  ready_iff check_b811b8fb2bad_24 e
example : tests check_b811b8fb2bad_24 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第九条（节选）　旗县级以上人民政府对在湿地保护工作中做出显著成绩的单位和个人，按照国家和自治区有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_a1bf5b9fc344_9 : Rule :=
  ⟨"旗县级以上人民政府对", "在湿地保护工作中做出显著成绩的", true, true, "，按照国家和自治区有关规定给予", .listed⟩
theorem rule_a1bf5b9fc344_9 (e : Evidence) :
    review check_a1bf5b9fc344_9 e = .listed ↔ ready check_a1bf5b9fc344_9 e :=
  ready_iff check_a1bf5b9fc344_9 e
example : tests check_a1bf5b9fc344_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第六条（节选）　对在电力设施保护工作中做出显著成绩的单位和个人，由各级人民政府或者电力主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_cf1ce8b61574_6 : Rule :=
  ⟨"对", "在电力设施保护工作中做出显著成绩的", true, true, "，由各级人民政府或者电力主管部门给予", .both⟩
theorem rule_cf1ce8b61574_6 (e : Evidence) :
    review check_cf1ce8b61574_6 e = .both ↔ ready check_cf1ce8b61574_6 e :=
  ready_iff check_cf1ce8b61574_6 e
example : tests check_cf1ce8b61574_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第八条（节选）　旗县级以上人民政府和红十字会按照国家和自治区有关规定，对在红十字事业发展中做出突出贡献的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6d56e5c5938b_8 : Rule :=
  ⟨"旗县级以上人民政府和红十字会按照国家和自治区有关规定，对", "在红十字事业发展中做出突出贡献的", true, true, "给予", .listed⟩
theorem rule_6d56e5c5938b_8 (e : Evidence) :
    review check_6d56e5c5938b_8 e = .listed ↔ ready check_6d56e5c5938b_8 e :=
  ready_iff check_6d56e5c5938b_8 e
example : tests check_6d56e5c5938b_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第十一条（节选）　旗县级以上人民政府对在防震减灾工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_92768b507d8b_11 : Rule :=
  ⟨"旗县级以上人民政府对", "在防震减灾工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_92768b507d8b_11 (e : Evidence) :
    review check_92768b507d8b_11 e = .both ↔ ready check_92768b507d8b_11 e :=
  ready_iff check_92768b507d8b_11 e
example : tests check_92768b507d8b_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第十条（节选）　胡杨林所在地旗县级以上人民政府对在胡杨林保护工作中做出突出贡献的单位或者个人，按照国家和自治区有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8a02c131fe2b_10 : Rule :=
  ⟨"胡杨林所在地旗县级以上人民政府对", "在胡杨林保护工作中做出突出贡献的", true, true, "，按照国家和自治区有关规定给予", .listed⟩
theorem rule_8a02c131fe2b_10 (e : Evidence) :
    review check_8a02c131fe2b_10 e = .listed ↔ ready check_8a02c131fe2b_10 e :=
  ready_iff check_8a02c131fe2b_10 e
example : tests check_8a02c131fe2b_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
