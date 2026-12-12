import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第二十条（节选）　市人民政府对在保护工作中表现突出的单位和个人按规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8065ca860bdc_20 : Rule :=
  ⟨"市人民政府对", "在保护工作中表现突出的", true, true, "按规定予以", .listed⟩
theorem rule_8065ca860bdc_20 (e : Evidence) :
    review check_8065ca860bdc_20 e = .listed ↔ ready check_8065ca860bdc_20 e :=
  ready_iff check_8065ca860bdc_20 e
example : tests check_8065ca860bdc_20 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
