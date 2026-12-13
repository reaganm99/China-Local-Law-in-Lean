import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十七条（节选）　市人民政府及其有关部门在编制涉及黄河文化保护的相关规划时，应当加强与三市（州）人民政府及其有关部门的沟通，
参照事件与行动次序核对
-/
def check_4f6fbe856662_37 : Rule :=
  ⟨"市人民政府及其有关部门在编制涉及黄河文化保护的相关规划", .during, .duty, "加强与三市（州）人民政府及其有关部门的沟通"⟩
theorem rule_4f6fbe856662_37 (e : Evidence) :
    review check_4f6fbe856662_37 e = present check_4f6fbe856662_37.mode ↔ matched check_4f6fbe856662_37 e :=
  present_iff check_4f6fbe856662_37 e
example : tests check_4f6fbe856662_37 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
