import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第七条（节选）　县级以上人民政府对促进信息化发展和维护信息安全做出突出贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1ac8ba9c4060_7 : Rule :=
  ⟨"县级以上人民政府对", "促进信息化发展和维护信息安全做出突出贡献的", true, true, "，应当给予", .both⟩
theorem rule_1ac8ba9c4060_7 (e : Evidence) :
    review check_1ac8ba9c4060_7 e = .both ↔ ready check_1ac8ba9c4060_7 e :=
  ready_iff check_1ac8ba9c4060_7 e
example : tests check_1ac8ba9c4060_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第八条（节选）　对在去极端化中做出显著成绩的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5d58f533b518_8 : Rule :=
  ⟨"对", "在去极端化中做出显著成绩的", true, true, "给予", .listed⟩
theorem rule_5d58f533b518_8 (e : Evidence) :
    review check_5d58f533b518_8 e = .listed ↔ ready check_5d58f533b518_8 e :=
  ready_iff check_5d58f533b518_8 e
example : tests check_5d58f533b518_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十条（节选）　对在档案工作中做出突出贡献的单位和个人，依法给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0a95932082e7_10 : Rule :=
  ⟨"对", "在档案工作中做出突出贡献的", true, true, "，依法给予", .listed⟩
theorem rule_0a95932082e7_10 (e : Evidence) :
    review check_0a95932082e7_10 e = .listed ↔ ready check_0a95932082e7_10 e :=
  ready_iff check_0a95932082e7_10 e
example : tests check_0a95932082e7_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第九条（节选）　对在河道管理和防汛抢险中作出显著成绩的单位和个人，各级人民政府给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4345d7e6c99b_9 : Rule :=
  ⟨"对", "在河道管理和防汛抢险中作出显著成绩的", true, true, "，各级人民政府给予", .listed⟩
theorem rule_4345d7e6c99b_9 (e : Evidence) :
    review check_4345d7e6c99b_9 e = .listed ↔ ready check_4345d7e6c99b_9 e :=
  ready_iff check_4345d7e6c99b_9 e
example : tests check_4345d7e6c99b_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第十二条（节选）　自治区对保护、节约、合理利用矿产资源等方面作出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_262cd64c1084_12 : Rule :=
  ⟨"自治区对", "保护、节约、合理利用矿产资源等方面作出贡献的", true, true, "给予", .both⟩
theorem rule_262cd64c1084_12 (e : Evidence) :
    review check_262cd64c1084_12 e = .both ↔ ready check_262cd64c1084_12 e :=
  ready_iff check_262cd64c1084_12 e
example : tests check_262cd64c1084_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第七条（节选）　县级以上人民政府及其有关部门对在科普工作中作出突出贡献的单位、个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_48693efb5448_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在科普工作中作出突出贡献的", true, true, "给予", .combined⟩
theorem rule_48693efb5448_7 (e : Evidence) :
    review check_48693efb5448_7 e = .combined ↔ ready check_48693efb5448_7 e :=
  ready_iff check_48693efb5448_7 e
example : tests check_48693efb5448_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十五条（节选）　县级以上人民政府或者野生植物行政主管部门，对在野生植物保护和管理工作中做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e2f21b789202_25 : Rule :=
  ⟨"县级以上人民政府或者野生植物行政主管部门，对", "在野生植物保护和管理工作中做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_e2f21b789202_25 (e : Evidence) :
    review check_e2f21b789202_25 e = .both ↔ ready check_e2f21b789202_25 e :=
  ready_iff check_e2f21b789202_25 e
example : tests check_e2f21b789202_25 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
