import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第四条（节选）　（六）对在绿松石资源保护以及文化研究、品牌打造、人才培养、工艺升级等方面取得突出成绩的单位和个人给予表彰和奖励；
表彰和奖励适用对象核对
-/
def check_b0528f446874_4 : Rule :=
  ⟨"（六）对", "在绿松石资源保护以及文化研究、品牌打造、人才培养、工艺升级等方面取得突出成绩的", true, true, "给予", .both⟩
theorem rule_b0528f446874_4 (e : Evidence) :
    review check_b0528f446874_4 e = .both ↔ ready check_b0528f446874_4 e :=
  ready_iff check_b0528f446874_4 e
example : tests check_b0528f446874_4 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
