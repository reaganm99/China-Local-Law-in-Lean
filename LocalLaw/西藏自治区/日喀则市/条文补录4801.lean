import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第九条（节选）　市、县（区）人民政府对在河道采砂管理中做出突出贡献的单位和个人，按照国家和自治区有关规定予以表彰奖励。
表彰奖励适用对象核对
-/
def check_014df20eb905_9 : Rule :=
  ⟨"市、县（区）人民政府对", "在河道采砂管理中做出突出贡献的", true, true, "，按照国家和自治区有关规定予以", .combined⟩
theorem rule_014df20eb905_9 (e : Evidence) :
    review check_014df20eb905_9 e = .combined ↔ ready check_014df20eb905_9 e :=
  ready_iff check_014df20eb905_9 e
example : tests check_014df20eb905_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第十四条（节选）　市、县(区)人民政府对在犬只管理工作中取得显著成绩或者做出突出贡献的单位和个人予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_9595ac088bfd_14 : Rule :=
  ⟨"市、县(区)人民政府对", "在犬只管理工作中取得显著成绩或者做出突出贡献的", true, true, "予以", .listed⟩
theorem rule_9595ac088bfd_14 (e : Evidence) :
    review check_9595ac088bfd_14 e = .listed ↔ ready check_9595ac088bfd_14 e :=
  ready_iff check_9595ac088bfd_14 e
example : tests check_9595ac088bfd_14 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
