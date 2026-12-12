import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第七条（节选）　市、县（市、区）人民政府对保护和开发旅游资源成绩突出的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_02a3183be6c9_7 : Rule :=
  ⟨"市、县（市、区）人民政府对", "保护和开发旅游资源成绩突出的", true, true, "，应当给予", .both⟩
theorem rule_02a3183be6c9_7 (e : Evidence) :
    review check_02a3183be6c9_7 e = .both ↔ ready check_02a3183be6c9_7 e :=
  ready_iff check_02a3183be6c9_7 e
example : tests check_02a3183be6c9_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第四十六条（节选）　鼓励支持单位和个人参与晋西太德塬生态环境保护工作，对做出突出贡献的单位和个人，按照国家和本省有关规定予以表彰奖励。
表彰奖励适用对象核对
-/
def check_0653bb47e2a6_46 : Rule :=
  ⟨"鼓励支持单位和个人参与晋西太德塬生态环境保护工作，对", "做出突出贡献的", true, true, "，按照国家和本省有关规定予以", .combined⟩
theorem rule_0653bb47e2a6_46 (e : Evidence) :
    review check_0653bb47e2a6_46 e = .combined ↔ ready check_0653bb47e2a6_46 e :=
  ready_iff check_0653bb47e2a6_46 e
example : tests check_0653bb47e2a6_46 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
