import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文节选
第八条（节选）　自治州、县（市）人民政府对建设和管理自然保护区以及在自然保护区开展资源保护、科学研究、宣传教育和社区发展等工作中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_345e838f8ecd_8 : Rule :=
  ⟨"自治州、县（市）人民政府对", "建设和管理自然保护区以及在自然保护区开展资源保护、科学研究、宣传教育和社区发展等工作中作出显著成绩的", true, true, "，按照国家和省有关规定给予", .combined⟩
theorem rule_345e838f8ecd_8 (e : Evidence) :
    review check_345e838f8ecd_8 e = .combined ↔ ready check_345e838f8ecd_8 e :=
  ready_iff check_345e838f8ecd_8 e
example : tests check_345e838f8ecd_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
