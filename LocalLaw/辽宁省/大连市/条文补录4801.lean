import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第八条（节选）　对城市市容管理和维护工作中做出显著成绩的单位和个人，由市人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9298c057eda6_8 : Rule :=
  ⟨"对", "城市市容管理和维护工作中做出显著成绩的", true, true, "，由市人民政府给予", .both⟩
theorem rule_9298c057eda6_8 (e : Evidence) :
    review check_9298c057eda6_8 e = .both ↔ ready check_9298c057eda6_8 e :=
  ready_iff check_9298c057eda6_8 e
example : tests check_9298c057eda6_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第九条（节选）　市及有关区（市）县人民政府对在畜禽养殖污染防治和废弃物综合利用工作中做出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_2ee7efad73e6_9 : Rule :=
  ⟨"市及有关区（市）县人民政府对", "在畜禽养殖污染防治和废弃物综合利用工作中做出显著成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_2ee7efad73e6_9 (e : Evidence) :
    review check_2ee7efad73e6_9 e = .both ↔ ready check_2ee7efad73e6_9 e :=
  ready_iff check_2ee7efad73e6_9 e
example : tests check_2ee7efad73e6_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二十八条（节选）　高新区管委会应当对在高新区创新创业和发展建设中做出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_6a15cea3ea74_28 : Rule :=
  ⟨"高新区管委会应当对", "在高新区创新创业和发展建设中做出突出贡献的", true, true, "给予", .both⟩
theorem rule_6a15cea3ea74_28 (e : Evidence) :
    review check_6a15cea3ea74_28 e = .both ↔ ready check_6a15cea3ea74_28 e :=
  ready_iff check_6a15cea3ea74_28 e
example : tests check_6a15cea3ea74_28 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
