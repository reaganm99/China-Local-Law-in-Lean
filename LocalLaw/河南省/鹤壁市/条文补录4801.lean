import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第十条（节选）　市、卫河流域县级人民政府应当对在卫河保护工作中做出突出贡献的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_856b8d6d6417_10 : Rule :=
  ⟨"市、卫河流域县级人民政府应当对", "在卫河保护工作中做出突出贡献的", true, true, "给予", .combined⟩
theorem rule_856b8d6d6417_10 (e : Evidence) :
    review check_856b8d6d6417_10 e = .combined ↔ ready check_856b8d6d6417_10 e :=
  ready_iff check_856b8d6d6417_10 e
example : tests check_856b8d6d6417_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第四十三条（节选）　市、县（区）人民政府对在循环经济生态城市建设管理、技术研究、产品开发、示范和推广工作中做出突出贡献的单位和个人，应当予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_815670e9a2aa_43 : Rule :=
  ⟨"市、县（区）人民政府对", "在循环经济生态城市建设管理、技术研究、产品开发、示范和推广工作中做出突出贡献的", true, true, "，应当予以", .both⟩
theorem rule_815670e9a2aa_43 (e : Evidence) :
    review check_815670e9a2aa_43 e = .both ↔ ready check_815670e9a2aa_43 e :=
  ready_iff check_815670e9a2aa_43 e
example : tests check_815670e9a2aa_43 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
