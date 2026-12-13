import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第四十九条（节选）　逾期不恢复原状或者不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，
条件与行为同案核对
-/
def check_23d23624f703_49 : Rule :=
  ⟨"逾期不恢复原状或者不采取其他补救措施", .condition, .option, "指定有能力的单位代为恢复原状或者采取其他补救措施"⟩
theorem rule_23d23624f703_49 (e : Evidence) :
    review check_23d23624f703_49 e = present check_23d23624f703_49.mode ↔ matched check_23d23624f703_49 e :=
  present_iff check_23d23624f703_49 e
example : tests check_23d23624f703_49 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
