import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第七条（节选）　对在人防工程设施建设、管理和使用工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_905357760079_7 : Rule :=
  ⟨"对", "在人防工程设施建设、管理和使用工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_905357760079_7 (e : Evidence) :
    review check_905357760079_7 e = .listed ↔ ready check_905357760079_7 e :=
  ready_iff check_905357760079_7 e
example : tests check_905357760079_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第七条（节选）　对保护和管理市政设施做出显著成绩的单位和个人，应当给予表彰或奖励。
表彰或奖励适用对象核对
-/
def check_0ecadfda04d0_7 : Rule :=
  ⟨"对", "保护和管理市政设施做出显著成绩的", true, true, "，应当给予", .either⟩
theorem rule_0ecadfda04d0_7 (e : Evidence) :
    review check_0ecadfda04d0_7 e = .either ↔ ready check_0ecadfda04d0_7 e :=
  ready_iff check_0ecadfda04d0_7 e
example : tests check_0ecadfda04d0_7 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第七条（节选）　对在档案收集、整理、保护、利用等方面作出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_b19f1ba95a1e_7 : Rule :=
  ⟨"对", "在档案收集、整理、保护、利用等方面作出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_b19f1ba95a1e_7 (e : Evidence) :
    review check_b19f1ba95a1e_7 e = .listed ↔ ready check_b19f1ba95a1e_7 e :=
  ready_iff check_b19f1ba95a1e_7 e
example : tests check_b19f1ba95a1e_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第二十六条（节选）　对模范遵守本条例，在水土保持工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_68580fe61262_26 : Rule :=
  ⟨"对", "模范遵守本条例，在水土保持工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_68580fe61262_26 (e : Evidence) :
    review check_68580fe61262_26 e = .listed ↔ ready check_68580fe61262_26 e :=
  ready_iff check_68580fe61262_26 e
example : tests check_68580fe61262_26 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
