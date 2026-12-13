import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四十四条（节选）　赔偿请求人或者赔偿义务机关对赔偿委员会作出的决定不服，向上一级人民法院赔偿委员会提出申诉，上一级人民法院赔偿委员会经审查发现确有错误的，可以直接作出决定，
条件与行为同案核对
-/
def check_c9128369c006_44 : Rule :=
  ⟨"赔偿请求人或者赔偿义务机关对赔偿委员会作出的决定不服，向上一级人民法院赔偿委员会提出申诉，上一级人民法院赔偿委员会经审查发现确有错误", .condition, .option, "直接作出决定"⟩
theorem rule_c9128369c006_44 (e : Evidence) :
    review check_c9128369c006_44 e = present check_c9128369c006_44.mode ↔ matched check_c9128369c006_44 e :=
  present_iff check_c9128369c006_44 e
example : tests check_c9128369c006_44 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
