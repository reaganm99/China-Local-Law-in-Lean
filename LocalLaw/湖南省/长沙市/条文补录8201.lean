import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第十三条（节选）　编制规划时，应当突出自然特性、文化内涵和地方特色，
参照事件与行动次序核对
-/
def check_23dc8af0ed94_13 : Rule :=
  ⟨"编制规划", .during, .duty, "突出自然特性、文化内涵和地方特色"⟩
theorem rule_23dc8af0ed94_13 (e : Evidence) :
    review check_23dc8af0ed94_13 e = present check_23dc8af0ed94_13.mode ↔ matched check_23dc8af0ed94_13 e :=
  present_iff check_23dc8af0ed94_13 e
example : tests check_23dc8af0ed94_13 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
