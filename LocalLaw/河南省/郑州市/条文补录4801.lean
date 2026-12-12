import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第十一条（节选）　郑州市、巩义市人民政府对在双槐树遗址保护工作中做出突出贡献的单位和个人，依照有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_999762774db8_11 : Rule :=
  ⟨"郑州市、巩义市人民政府对", "在双槐树遗址保护工作中做出突出贡献的", true, true, "，依照有关规定给予", .either⟩
theorem rule_999762774db8_11 (e : Evidence) :
    review check_999762774db8_11 e = .either ↔ ready check_999762774db8_11 e :=
  ready_iff check_999762774db8_11 e
example : tests check_999762774db8_11 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第九条（节选）　对古树名木及古树后备资源保护做出突出贡献的单位和个人，市、区县（市）人民政府或者古树名木主管部门应当按照规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c7ab1e3d7b23_9 : Rule :=
  ⟨"对", "古树名木及古树后备资源保护做出突出贡献的", true, true, "，市、区县（市）人民政府或者古树名木主管部门应当按照规定给予", .listed⟩
theorem rule_c7ab1e3d7b23_9 (e : Evidence) :
    review check_c7ab1e3d7b23_9 e = .listed ↔ ready check_c7ab1e3d7b23_9 e :=
  ready_iff check_c7ab1e3d7b23_9 e
example : tests check_c7ab1e3d7b23_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第九条（节选）　郑州市人民政府、新郑市人民政府或者有关部门对在郑韩故城遗址保护中做出突出贡献的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_bfe2488d6c84_9 : Rule :=
  ⟨"郑州市人民政府、新郑市人民政府或者有关部门对", "在郑韩故城遗址保护中做出突出贡献的", true, true, "，应当给予", .either⟩
theorem rule_bfe2488d6c84_9 (e : Evidence) :
    review check_bfe2488d6c84_9 e = .either ↔ ready check_bfe2488d6c84_9 e :=
  ready_iff check_bfe2488d6c84_9 e
example : tests check_bfe2488d6c84_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
