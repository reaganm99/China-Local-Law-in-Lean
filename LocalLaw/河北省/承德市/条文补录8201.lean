import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第二十三条（节选）　无法实施原址保护，需要迁移异地保护的，应当报文物主管部门审查，
条件与行为同案核对
-/
def check_0e2179c0ff4c_23 : Rule :=
  ⟨"无法实施原址保护，需要迁移异地保护", .condition, .duty, "报文物主管部门审查"⟩
theorem rule_0e2179c0ff4c_23 (e : Evidence) :
    review check_0e2179c0ff4c_23 e = present check_0e2179c0ff4c_23.mode ↔ matched check_0e2179c0ff4c_23 e :=
  present_iff check_0e2179c0ff4c_23 e
example : tests check_0e2179c0ff4c_23 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
