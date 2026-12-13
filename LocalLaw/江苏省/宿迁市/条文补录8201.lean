import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第三十九条（节选）　暂时无法清除的，应当封填管道及其检查井，
条件与行为同案核对
-/
def check_2321b96cf4fd_39 : Rule :=
  ⟨"暂时无法清除", .condition, .duty, "封填管道及其检查井"⟩
theorem rule_2321b96cf4fd_39 (e : Evidence) :
    review check_2321b96cf4fd_39 e = present check_2321b96cf4fd_39.mode ↔ matched check_2321b96cf4fd_39 e :=
  present_iff check_2321b96cf4fd_39 e
example : tests check_2321b96cf4fd_39 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
