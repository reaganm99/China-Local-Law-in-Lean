import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第八条（节选）　对在工业遗产保护和利用工作中做出突出贡献的单位和个人，市人民政府应当予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4ce0517cf3b1_8 : Rule :=
  ⟨"对", "在工业遗产保护和利用工作中做出突出贡献的", true, true, "，市人民政府应当予以", .listed⟩
theorem rule_4ce0517cf3b1_8 (e : Evidence) :
    review check_4ce0517cf3b1_8 e = .listed ↔ ready check_4ce0517cf3b1_8 e :=
  ready_iff check_4ce0517cf3b1_8 e
example : tests check_4ce0517cf3b1_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
