import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第七条（节选）　对在城市供热工作中作出显著成绩的单位和个人，由市、区、县人民政府给予表彰奖励。
表彰奖励适用对象核对
-/
def check_b5316fb27c78_7 : Rule :=
  ⟨"对", "在城市供热工作中作出显著成绩的", true, true, "，由市、区、县人民政府给予", .combined⟩
theorem rule_b5316fb27c78_7 (e : Evidence) :
    review check_b5316fb27c78_7 e = .combined ↔ ready check_b5316fb27c78_7 e :=
  ready_iff check_b5316fb27c78_7 e
example : tests check_b5316fb27c78_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第七条（节选）　市、区（县）人民政府对在节约用水工作中做出显著成绩的单位和个人应当给予表彰。
表彰适用对象核对
-/
def check_6ecc7719b904_7 : Rule :=
  ⟨"市、区（县）人民政府对", "在节约用水工作中做出显著成绩的", true, true, "应当给予", .praise⟩
theorem rule_6ecc7719b904_7 (e : Evidence) :
    review check_6ecc7719b904_7 e = .praise ↔ ready check_6ecc7719b904_7 e :=
  ready_iff check_6ecc7719b904_7 e
example : tests check_6ecc7719b904_7 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
