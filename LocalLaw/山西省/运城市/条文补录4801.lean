import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第十条（节选）　对伍姓湖的保护和利用做出重大贡献的单位和个人，由市人民政府给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_20af533136c1_10 : Rule :=
  ⟨"对", "伍姓湖的保护和利用做出重大贡献的", true, true, "，由市人民政府给予", .listed⟩
theorem rule_20af533136c1_10 (e : Evidence) :
    review check_20af533136c1_10 e = .listed ↔ ready check_20af533136c1_10 e :=
  ready_iff check_20af533136c1_10 e
example : tests check_20af533136c1_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第九条（节选）　对盐湖的保护和利用做出重大贡献的单位和个人，由市人民政府给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4e761cd0c6ec_9 : Rule :=
  ⟨"对", "盐湖的保护和利用做出重大贡献的", true, true, "，由市人民政府给予", .listed⟩
theorem rule_4e761cd0c6ec_9 (e : Evidence) :
    review check_4e761cd0c6ec_9 e = .listed ↔ ready check_4e761cd0c6ec_9 e :=
  ready_iff check_4e761cd0c6ec_9 e
example : tests check_4e761cd0c6ec_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
