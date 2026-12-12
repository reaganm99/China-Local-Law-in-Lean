import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第七条（节选）　市、县（区）人民政府对在控烟工作中表现突出的单位和个人，应当予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0910a5af7287_7 : Rule :=
  ⟨"市、县（区）人民政府对", "在控烟工作中表现突出的", true, true, "，应当予以", .listed⟩
theorem rule_0910a5af7287_7 (e : Evidence) :
    review check_0910a5af7287_7 e = .listed ↔ ready check_0910a5af7287_7 e :=
  ready_iff check_0910a5af7287_7 e
example : tests check_0910a5af7287_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第八条（节选）　对南北两山绿化建设和管理中做出突出成绩的单位和个人，由市、县（区）人民政府或者南北两山绿化主管部门予以表彰奖励。
表彰奖励适用对象核对
-/
def check_c7b9dc5af577_8 : Rule :=
  ⟨"对", "南北两山绿化建设和管理中做出突出成绩的", true, true, "，由市、县（区）人民政府或者南北两山绿化主管部门予以", .combined⟩
theorem rule_c7b9dc5af577_8 (e : Evidence) :
    review check_c7b9dc5af577_8 e = .combined ↔ ready check_c7b9dc5af577_8 e :=
  ready_iff check_c7b9dc5af577_8 e
example : tests check_c7b9dc5af577_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第六条（节选）　对在城市市容和环境卫生工作中成绩显著的单位和个人，由市、县（区）人民政府依法给予表彰奖励。
表彰奖励适用对象核对
-/
def check_1fa8fa7fea79_6 : Rule :=
  ⟨"对", "在城市市容和环境卫生工作中成绩显著的", true, true, "，由市、县（区）人民政府依法给予", .combined⟩
theorem rule_1fa8fa7fea79_6 (e : Evidence) :
    review check_1fa8fa7fea79_6 e = .combined ↔ ready check_1fa8fa7fea79_6 e :=
  ready_iff check_1fa8fa7fea79_6 e
example : tests check_1fa8fa7fea79_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第八条（节选）　市、县(区)人民政府对无公害蔬菜管理工作做出突出贡献的单位和个人，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_903d833d992e_8 : Rule :=
  ⟨"市、县(区)人民政府对", "无公害蔬菜管理工作做出突出贡献的", true, true, "，给予", .combined⟩
theorem rule_903d833d992e_8 (e : Evidence) :
    review check_903d833d992e_8 e = .combined ↔ ready check_903d833d992e_8 e :=
  ready_iff check_903d833d992e_8 e
example : tests check_903d833d992e_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第九条（节选）　对建设、管理保护区以及在有关保护区的科学研究中做出显著成绩的单位和个人，由市人民政府给予表彰奖励。
表彰奖励适用对象核对
-/
def check_0f0b676b9184_9 : Rule :=
  ⟨"对", "建设、管理保护区以及在有关保护区的科学研究中做出显著成绩的", true, true, "，由市人民政府给予", .combined⟩
theorem rule_0f0b676b9184_9 (e : Evidence) :
    review check_0f0b676b9184_9 e = .combined ↔ ready check_0f0b676b9184_9 e :=
  ready_iff check_0f0b676b9184_9 e
example : tests check_0f0b676b9184_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
