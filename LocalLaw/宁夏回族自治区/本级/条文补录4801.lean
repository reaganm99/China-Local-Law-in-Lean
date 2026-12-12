import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第八条（节选）　对在先行区建设中做出突出贡献的单位和个人，县级以上人民政府及其有关部门按照国家有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_14ccc0c73646_8 : Rule :=
  ⟨"对", "在先行区建设中做出突出贡献的", true, true, "，县级以上人民政府及其有关部门按照国家有关规定予以", .both⟩
theorem rule_14ccc0c73646_8 (e : Evidence) :
    review check_14ccc0c73646_8 e = .both ↔ ready check_14ccc0c73646_8 e :=
  ready_iff check_14ccc0c73646_8 e
example : tests check_14ccc0c73646_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
