import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第八条（节选）　乡（镇）人民政府制定行政规范性文件，作出重大行政决策、重大行政执法决定，签订行政协议前，应当依法开展合法性审查，
参照事件与行动次序核对
-/
def check_cbceb2a9c5d9_8 : Rule :=
  ⟨"乡（镇）人民政府制定行政规范性文件，作出重大行政决策、重大行政执法决定，签订行政协议", .before, .duty, "依法开展合法性审查"⟩
theorem rule_cbceb2a9c5d9_8 (e : Evidence) :
    review check_cbceb2a9c5d9_8 e = present check_cbceb2a9c5d9_8.mode ↔ matched check_cbceb2a9c5d9_8 e :=
  present_iff check_cbceb2a9c5d9_8 e
example : tests check_cbceb2a9c5d9_8 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

end LocalLaw.Supplement
